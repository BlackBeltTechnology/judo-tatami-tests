import { test, expect, Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { fillPrimitiveField, navigateToAccess } from '../helpers/utils';
import { ViewPlanet_with_FABPlanet_with_FAB_View_Edit, ViewCreatureTemplateForm, ViewCreatureView, ViewMagicWandMagicWand_Form } from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const FAB_V = ViewPlanet_with_FABPlanet_with_FAB_View_Edit.planet_with_FAB_View_Edit;
const FAB_V_ACTIONS = ViewPlanet_with_FABPlanet_with_FAB_View_Edit.actions;
const CREATURE_TEMPLATE_F = ViewCreatureTemplateForm.form;
const CREATURE_V = ViewCreatureView.view;
const MAGIC_WAND_F = ViewMagicWandMagicWand_Form.magicWand_Form;

// Tests for the FloatingActionButton variant of ui:ActionGroup.
//
// Driven by `Planet_with_FAB` (a TransferObject mapped onto the existing Planet
// entity) reached via the God actor's `FAB_test_planet` access (label "FAB Actions").
// The access targets a dedicated Planet seeded in the init script with name
// "FAB_test_planet" — separate from Earth so FAB tests can mutate it freely
// without colliding with existing Earth-bound specs.
// All operations the FAB invokes are reused, MAPPED to existing Planet entity
// operations — no new behavior on the entity itself, just a new view exposing
// them through a FAB ActionGroup with isFloatingActionButton="true",
// alignment="BOTTOM_RIGHT", featuredActions="2".
//
// Action coverage by I/O shape (matches what the FAB needs to demo):
//   featured #1  fabStartWar         no input/output/fault, enabledBy=peaceful
//   featured #2  fabEndWar           no input/output/fault, hiddenBy=peaceful (mutex pair with fabStartWar)
//   featured #3  fabBang             no input/output, fault only
//   dial         fabSendASign        optional input
//   dial         fabCreateCreature   required input
//   dial         fabChooseTheMessiah output only + MANDATORY confirmation
//   dial         fabCreateChaos      optional input + output + 2 faults
test.describe('ActionGroup FAB (isFloatingActionButton=true)', () => {
    const apiHelper: ApiHelper = new ApiHelper();
    // The FAB ActionGroup sits inside the `actionsGroup` ui:Group wrapper, which
    // is the layout shape that anchors the FAB correctly to the viewport corner.
    // The generated testid path therefore walks: view → actionsGroup → fabBottomRight.
    const fab = ViewPlanet_with_FABPlanet_with_FAB_View_Edit.planet_with_FAB_View_Edit.actionsGroup.fabBottomRight;

    // FAB_test_planet is a 0..1 derived access targeting Planet[name=="FAB_test_planet"],
    // so the menu click lands directly on the view (~get response) without a list step.
    const openFabView = async (page: Page): Promise<void> => {
        await apiHelper.gotoWithWait(page);
        await navigateToAccess(page, 'FAB Actions', /.*~get$/);
    };

    // The SpeedDial trigger button carries aria-label = ActionGroup label.
    // MUI 7 puts the aria-label on the inner <button>, not on .MuiSpeedDial-root.
    const fabTrigger = (page: Page) =>
        page.locator('[aria-label="FAB Bottom Right"]').first();

    // FAB_test_planet is seeded peaceful=true, but tests that fire startWar will flip
    // it to false; server state survives between tests in the same run. Read the
    // Peaceful checkbox (rendered from the loaded data, never racy) and call endWar
    // through the war pair if needed. We can't use fabEndWar.count() as the gate
    // because conditional render briefly mounts it before data arrives.
    const resetToPeaceful = async (page: Page): Promise<void> => {
        const peacefulCheckbox = page.getByTestId(FAB_V.dataGroup.peaceful.id).locator('input');
        await expect(peacefulCheckbox).toBeVisible();
        if (await peacefulCheckbox.isChecked()) return;

        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(fab.fabEndWar.id),
            /.*~get$/,
        );
        await expect(peacefulCheckbox).toBeChecked();
    };

    test('renders as MUI SpeedDial (not an inline DropdownButton)', async ({ page }) => {
        await openFabView(page);

        // Presence of a SpeedDial root div proves the FAB rendering path was taken;
        // an inline ActionGroup would not produce this MUI class.
        await expect(page.locator('.MuiSpeedDial-root')).toHaveCount(1);
        // The trigger button carries the ActionGroup label as its aria-label.
        await expect(page.locator('[aria-label="FAB Bottom Right"]')).toHaveCount(1);
    });

    test('featured actions render as extended Fab buttons outside the dial', async ({ page }) => {
        await openFabView(page);

        // featuredActions="2" -> first two children are visible from the start.
        await expect(page.getByTestId(fab.fabStartWar.id)).toBeVisible();
        await expect(page.getByTestId(fab.fabBang.id)).toBeVisible();
    });

    test('non-featured actions are hidden until the SpeedDial is expanded', async ({ page }) => {
        await openFabView(page);

        for (const tid of [
            fab.fabSendASign.id,
            fab.fabCreateCreature.id,
            fab.fabChooseTheMessiah.id,
            fab.fabCreateChaos.id,
        ]) {
            await expect(page.getByTestId(tid)).not.toBeVisible();
        }
    });

    test('SpeedDial expands on click and collapses on a second click', async ({ page }) => {
        await openFabView(page);

        const hidden = page.getByTestId(fab.fabSendASign.id);
        await expect(hidden).not.toBeVisible();

        await fabTrigger(page).click();
        await expect(hidden).toBeVisible();

        await fabTrigger(page).click();
        await expect(hidden).not.toBeVisible();
    });

    test('featured action with no I/O fires the operation immediately', async ({ page }) => {
        // startWar is MAPPED with no input/output/fault, so clicking it fires the
        // backend op and the view refreshes (~get). We only assert the round-trip;
        // semantics of startWar are covered by the existing Planet tests.
        await openFabView(page);
        await resetToPeaceful(page);

        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(fab.fabStartWar.id),
            /.*~get$/,
        );

        // View is still rendered post-fire.
        await expect(page.getByTestId(FAB_V.dataGroup.peaceful.id).locator('input')).toBeVisible();
    });

    test('war toggle: startWar reveals endWar and disables itself; endWar reverses (enabledBy/hiddenBy=peaceful)', async ({ page }) => {
        // The featured pair models a typical UI toggle:
        //   fabStartWar  enabledBy=peaceful   (greys out once peaceful=false)
        //   fabEndWar    hiddenBy=peaceful    (rendered only when peaceful=false)
        // Coverage proves both visibility-by-attribute mechanics work for FAB-featured Fabs.
        await openFabView(page);
        await resetToPeaceful(page);

        // Pre-state: peaceful=true → startWar visible+enabled, endWar absent.
        await expect(page.getByTestId(fab.fabStartWar.id)).toBeEnabled();
        await expect(page.getByTestId(fab.fabEndWar.id)).toHaveCount(0);

        // Fire startWar; view reload should flip peaceful to false.
        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(fab.fabStartWar.id),
            /.*~get$/,
        );

        // Post-state: endWar rendered, startWar disabled.
        await expect(page.getByTestId(fab.fabEndWar.id)).toBeVisible();
        await expect(page.getByTestId(fab.fabStartWar.id)).toBeDisabled();

        // Reverse: clicking endWar should restore peaceful=true, hide endWar and re-enable startWar.
        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(fab.fabEndWar.id),
            /.*~get$/,
        );
        await expect(page.getByTestId(fab.fabEndWar.id)).toHaveCount(0);
        await expect(page.getByTestId(fab.fabStartWar.id)).toBeEnabled();
    });

    test('hidden action with required input opens an input modal (Create Creature)', async ({ page }) => {
        await openFabView(page);
        await fabTrigger(page).click();

        await page.getByTestId(fab.fabCreateCreature.id).click();

        const dialog = page.getByRole('dialog');
        await expect(dialog).toBeVisible();
        // CreatureTemplate has Id (required, defaulted) + Name.
        await expect(dialog.getByTestId(CREATURE_TEMPLATE_F.name.id).locator('input')).toBeVisible();

        // Dismiss without firing. Input-form modals expose Back + Submit (no Cancel);
        // Back is the dismissal affordance. The createCreature flow is fully covered
        // by GalaxiesAccessCreateModal.spec.ts.
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(dialog).not.toBeVisible();
    });

    test('hidden action with output + confirmation shows the confirmation dialog (Choose the Messiah)', async ({ page }) => {
        await openFabView(page);
        await fabTrigger(page).click();

        await page.getByTestId(fab.fabChooseTheMessiah.id).click();

        const dialog = page.getByRole('dialog');
        await expect(dialog).toBeVisible();
        await expect(dialog).toContainText(/Lisan al-Gaib/);

        // Cancel — actually firing chooseTheMessiah picks a random creature; the
        // operation itself is exercised by PlanetOperations.spec.ts.
        await dialog.getByTestId(/-action-cancel$/).click();
        await expect(dialog).not.toBeVisible();
    });

    // Regression guard for the FAB containing-block bug.
    //
    // Background: judo-ui-react generates the FAB inside a Box with `position: fixed;
    // bottom: 16; right: 16; zIndex: 1050`. With the original direct-child-of-view
    // layout, an ancestor `transform` from PageContainerTransition's MUI <Slide>
    // became the containing block for `position: fixed`, anchoring the FAB to the
    // page content area instead of the viewport and stretching its Fab siblings
    // full-width through the parent Stack's `align-items: stretch`.
    //
    // Empirical workaround: wrapping the ActionGroup in a `<ui:Group>` (mirroring
    // the working `Planet` view's structure) changes the ancestor chain such that
    // the FAB Box anchors correctly to the viewport corner. The upstream issue
    // (tasks 6.2/6.3 of change archive 2026-03-05 never validated end-to-end) is
    // still open for the unwrapped case, but the wrapped layout works today.
    //
    // This test guards the wrapped layout from regressing.
    test('FAB Box is anchored near the viewport bottom-right corner', async ({ page }) => {
        await openFabView(page);

        // Find the outermost ancestor with `position: fixed` — that's the Box wrapper
        // generated from the ActionGroup with alignment=BOTTOM_RIGHT. The SpeedDial
        // and the featured Fabs all live inside it.
        const fabBoxHandle = await page
            .locator('[aria-label="FAB Bottom Right"]')
            .evaluateHandle((trigger) => {
                let el: HTMLElement | null = trigger as HTMLElement;
                while (el) {
                    if (window.getComputedStyle(el).position === 'fixed') return el;
                    el = el.parentElement;
                }
                return null;
            });

        // Confirm the Box is in fact position:fixed (anchored to the viewport, not
        // to an inner container). This is the load-bearing assertion of the test —
        // if a future generator change loses position:fixed, this fails first.
        const computed = await fabBoxHandle.evaluate((el: HTMLElement | null) =>
            el ? window.getComputedStyle(el).position : null,
        );
        expect(computed).toBe('fixed');

        // Sanity-check the cluster is in the bottom-right quadrant and content-sized,
        // NOT stretched full-width (the original bug symptom). We don't assert flush
        // alignment to the viewport edge because pixel offset depends on viewport
        // chrome, scrollbars, and label translations — brittle. The `position: fixed`
        // check above already proves "anchored to viewport, not page content flow".
        const rect = await fabBoxHandle.evaluate((el: HTMLElement | null) =>
            el ? el.getBoundingClientRect() : null,
        );
        const viewport = page.viewportSize()!;
        expect(rect).not.toBeNull();
        // Bottom-right quadrant.
        expect(rect!.right).toBeGreaterThan(viewport.width / 2);
        expect(rect!.bottom).toBeGreaterThan(viewport.height / 2);
        // Content-sized, not stretched. The original bug rendered Featured Fabs as
        // full-width siblings inside a Stack with align-items:stretch; the Box ended
        // up viewport-wide. Asserting width < half the viewport guards against that.
        expect(rect!.width).toBeLessThan(viewport.width / 2);
    });

    test('hidden action with optional input opens an input modal (Send a Sign)', async ({ page }) => {
        await openFabView(page);
        await fabTrigger(page).click();

        await page.getByTestId(fab.fabSendASign.id).click();

        const dialog = page.getByRole('dialog');
        await expect(dialog).toBeVisible();

        // Input-form modal — Back dismisses without firing the operation.
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(dialog).not.toBeVisible();
    });

    // -------------------------------------------------------------------------
    // Behavioural happy-paths: complete the modal/confirmation flows that the
    // earlier tests only opened. These also exercise the FAB action wiring end
    // to end — click → backend op fires → view reloads or navigates.
    // -------------------------------------------------------------------------

    test('featured action with fault: fabBang opens the platform fault dialog', async ({ page }) => {
        // bang is `customImplementation="true"` on the Planet entity; the Java
        // backend throws SimpleFault with field `kickBack="Hit it hard"`.
        // OperationFaultTest.spec.ts asserts the same dialog from the Play God
        // inline ActionGroup; here we prove it works from the FAB-featured Fab path.
        await openFabView(page);

        await page.getByTestId(fab.fabBang.id).click();

        const dialog = page.getByRole('dialog');
        await expect(dialog).toContainText('An error occurred while processing your request.');
        await expect(dialog.getByRole('listitem')).toContainText('kickBack: Hit it hard');

        await page.getByRole('button', { name: 'Close' }).click();
        await expect(dialog).not.toBeVisible();
    });

    test('disabled fabStartWar does not fire when peaceful=false (enabledBy guard)', async ({ page }) => {
        // Counterpart to test 6: this proves the disabled state is *enforced*,
        // not just visually applied. A regression where enabledBy stops gating
        // clicks would let users start a war that's already running.
        await openFabView(page);
        await resetToPeaceful(page);

        // Flip to war state.
        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(fab.fabStartWar.id),
            /.*~get$/,
        );
        await expect(page.getByTestId(fab.fabStartWar.id)).toBeDisabled();
        await expect(page.getByTestId(fab.fabEndWar.id)).toBeVisible();

        // Force-click the disabled Fab. Playwright's `force: true` bypasses its
        // own actionability waits so we exercise the DOM exactly as a determined
        // user would. MUI sets `pointer-events: none` and `disabled` on the button,
        // so even a forced click does nothing.
        await page.getByTestId(fab.fabStartWar.id).click({ force: true });
        await page.waitForTimeout(300); // give any rogue request a chance to flush

        // State must not have changed: still at war, endWar still rendered.
        await expect(page.getByTestId(FAB_V.dataGroup.peaceful.id).locator('input')).not.toBeChecked();
        await expect(page.getByTestId(fab.fabEndWar.id)).toBeVisible();
    });

    test('hidden action with required input: submit creates the creature', async ({ page }) => {
        // Happy path complement of test 7 (which cancels). CreatureTemplate has
        // both Id (required, defaultExpression=Creature!count()+1) and Name
        // (defaultExpression="Creature") so a submit with untouched defaults
        // produces a valid creature. The op body checks `this.habitable` —
        // FAB_test_planet is seeded habitable=true, so creation runs.
        await openFabView(page);
        await fabTrigger(page).click();
        await page.getByTestId(fab.fabCreateCreature.id).click();

        const dialog = page.getByRole('dialog');
        await expect(dialog).toBeVisible();
        await expect(dialog.getByTestId(CREATURE_TEMPLATE_F.name.id).locator('input')).toBeVisible();
        await expect(dialog.getByTestId(CREATURE_TEMPLATE_F.id.id).locator('input')).toBeVisible();

        // Submit. The platform attaches an icon glyph to the label, which varies
        // by template version, so match the trailing text only.
        await apiHelper.triggerAndWaitWithRegex(
            page,
            dialog.getByRole('button', { name: /Submit$/ }),
            /.*get$/,
        );

        // Modal dismisses; we land back on the FAB view (or one step deeper) —
        // assert the dialog is gone and the Peaceful checkbox of the FAB view
        // is still rendered as a sanity check that we didn't error out.
        await expect(dialog).not.toBeVisible();
        await expect(page.getByTestId(FAB_V.dataGroup.peaceful.id).locator('input')).toBeVisible();
    });

    test('hidden action with output: confirmation accepted fires chooseTheMessiah and navigates to creature view', async ({ page }) => {
        // Happy path complement of test 8 (which cancels). chooseTheMessiah body
        // is `return this.creatures!any()` — returns null if no creatures exist,
        // which would skip navigation. We pre-create one via the FAB itself as a
        // self-contained setup, then re-navigate to the FAB view to escape any
        // residual modal-close / focus-return state that otherwise leaves the
        // SpeedDial trigger unresponsive to its first reopen click.
        await openFabView(page);

        // Setup: ensure at least one creature on FAB_test_planet. Idempotent — each
        // submit takes auto-incremented id via Creature!count() + 1.
        await fabTrigger(page).click();
        await expect(page.getByTestId(fab.fabCreateCreature.id)).toBeVisible();
        await page.getByTestId(fab.fabCreateCreature.id).click();
        const setupDialog = page.getByRole('dialog');
        await expect(setupDialog).toBeVisible();
        await apiHelper.triggerAndWaitWithRegex(
            page,
            setupDialog.getByRole('button', { name: /Submit$/ }),
            /.*get$/,
        );
        await expect(setupDialog).not.toBeVisible();

        // Re-navigate for a clean DOM. After the modal close, the SpeedDial's
        // internal open-state was observed to ignore the first trigger click,
        // leaving the dial closed when we tried to click chooseTheMessiah (the
        // action button resolved with `MuiSpeedDialAction-fabClosed` class).
        // A fresh navigation sidesteps the issue.
        await openFabView(page);

        await fabTrigger(page).click();
        // Explicit visibility wait — confirms the dial is actually open before we
        // try to click the hidden action, instead of timing out on a closed dial.
        await expect(page.getByTestId(fab.fabChooseTheMessiah.id)).toBeVisible();
        await page.getByTestId(fab.fabChooseTheMessiah.id).click();

        const confirmDialog = page.getByRole('dialog');
        await expect(confirmDialog).toContainText(/Lisan al-Gaib/);

        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByRole('button', { name: 'Yes' }), // F2
            /chooseTheMessiah$|.*get$/,
        );

        // The op returns a Creature; the UI navigates to the Creature output view
        // (mirrors how PlanetOperations.spec.ts asserts on the same op from the
        // Play God group). The view exposes the Name textbox of the chosen creature.
        await expect(page.getByTestId(CREATURE_V.name.id).locator('input')).toBeVisible();
    });

    // -------------------------------------------------------------------------
    // fabCreateChaos: full I/O combo (required-input + output + 2 faults). The
    // backend Java implementation throws faults for both enum values of Perform,
    // so we exercise validation and both fault paths. Mirrors OperationFaultTest's
    // coverage of the same op from the Play God dropdown.
    // -------------------------------------------------------------------------

    test('hidden action with input+output+faults: fabCreateChaos validation error on empty Perform', async ({ page }) => {
        await openFabView(page);
        await fabTrigger(page).click();
        await expect(page.getByTestId(fab.fabCreateChaos.id)).toBeVisible();
        await page.getByTestId(fab.fabCreateChaos.id).click();

        const dialog = page.getByRole('dialog');
        await expect(dialog).toBeVisible();

        // MagicWand.perform is required="true" with no default. Submitting without
        // a selection must hit client-side validation rather than the backend.
        // Match Submit by trailing text only (icon glyph varies by template version).
        await dialog.getByRole('button', { name: /Submit$/ }).click();

        // The platform's missing-required hint appears as a paragraph inside the
        // form (OperationFaultTest.spec.ts uses the same locator pattern).
        await expect(page.getByRole('paragraph')).toContainText('Missing required attribute.');

        // Cleanup: dismiss without firing.
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(dialog).not.toBeVisible();
    });

    test('hidden action with fault: fabCreateChaos + StackOverflowInBigBang shows correct fault payload', async ({ page }) => {
        // First Perform option triggers a multi-field fault (gameOfLifeMessage + godExists).
        // The op response itself is the fault, so we wait on the op URL.
        await openFabView(page);
        await fabTrigger(page).click();
        await expect(page.getByTestId(fab.fabCreateChaos.id)).toBeVisible();
        await page.getByTestId(fab.fabCreateChaos.id).click();

        const inputDialog = page.getByRole('dialog');
        await expect(inputDialog).toBeVisible();

        await inputDialog.getByTestId(MAGIC_WAND_F.perform.id).locator('input').click();
        await page.getByRole('option', { name: 'StackOverflowInBingBang' }).click();

        await apiHelper.triggerAndWaitWithRegex(
            page,
            inputDialog.getByRole('button', { name: /Submit$/ }),
            /.*createChaosForInstance$/,
        );

        // Fault dialog — same shape as fabBang's, two fields in the list.
        const faultDialog = page.getByRole('dialog').filter({ hasText: 'An error occurred' });
        await expect(faultDialog).toContainText('An error occurred while processing your request.');
        await expect(faultDialog.getByRole('list')).toContainText('gameOfLifeMessage: Test');
        await expect(faultDialog.getByRole('list')).toContainText('godExists: false');

        await page.getByRole('button', { name: 'Close' }).click();
    });

    test('hidden action with fault: fabCreateChaos + DivisionByZeroByThorHammer routes to the other fault type', async ({ page }) => {
        // Second Perform option triggers a different fault (single field kickBack).
        // Proves the FAB-dispatched op correctly differentiates fault types like the
        // inline ActionGroup path does (OperationFaultTest.spec.ts).
        await openFabView(page);
        await fabTrigger(page).click();
        await expect(page.getByTestId(fab.fabCreateChaos.id)).toBeVisible();
        await page.getByTestId(fab.fabCreateChaos.id).click();

        const inputDialog = page.getByRole('dialog');
        await expect(inputDialog).toBeVisible();

        await inputDialog.getByTestId(MAGIC_WAND_F.perform.id).locator('input').click();
        await page.getByRole('option', { name: 'DivisionByZeroByThorHammer' }).click();

        await apiHelper.triggerAndWaitWithRegex(
            page,
            inputDialog.getByRole('button', { name: /Submit$/ }),
            /.*createChaosForInstance$/,
        );

        const faultDialog = page.getByRole('dialog').filter({ hasText: 'An error occurred' });
        await expect(faultDialog).toContainText('An error occurred while processing your request.');
        await expect(faultDialog.getByRole('listitem')).toContainText('kickBack: Test');

        await page.getByRole('button', { name: 'Close' }).click();
    });

    // -------------------------------------------------------------------------
    // Cross-cutting: keyboard + hover SpeedDial interaction. MUI's SpeedDial
    // implements both — hover-to-open and Escape-to-close are platform contracts
    // we want to preserve through generator changes.
    // -------------------------------------------------------------------------

    test('keyboard: pressing Escape closes the open SpeedDial', async ({ page }) => {
        await openFabView(page);

        // Open via click, then close via Escape.
        await fabTrigger(page).click();
        await expect(page.getByTestId(fab.fabSendASign.id)).toBeVisible();

        await page.keyboard.press('Escape');
        await expect(page.getByTestId(fab.fabSendASign.id)).not.toBeVisible();
    });

    test('hover: mousing over the SpeedDial trigger opens the dial', async ({ page }) => {
        // MUI SpeedDial's default openOnHover=true; we never explicitly set it, so
        // hover should open the dial just like clicking does. Guards against a
        // future template change that disables hover-open.
        await openFabView(page);

        await expect(page.getByTestId(fab.fabSendASign.id)).not.toBeVisible();

        await fabTrigger(page).hover();
        await expect(page.getByTestId(fab.fabSendASign.id)).toBeVisible();
    });
});
