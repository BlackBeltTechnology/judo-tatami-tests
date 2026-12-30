import { expect, test, type Page } from "@playwright/test";
import { FormHelper } from "../helpers/FormHelper";
import { preparePlanets } from "../helpers/GalaxyFlows";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 ViewCreatureTemplateForm,
 ViewMagicWandMagicWand_Form,
 ViewPlanetView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers modeled operation faults: a parameterless operation (`bang`) and two
 * operations taking a MagicWand input (`createChaosForInstance`,
 * `createStaticChaos`) each answer with a modeled fault, shown in the
 * operation-fault dialog with one entry per fault attribute. The input form
 * also reports its missing required attribute before any call.
 *
 * Migrated from the legacy spec, which opened the "Play God" group through an
 * icon glyph, picked operations and enum options by their text and read the
 * faults through `listitem` roles. The dialog, its per-fault entries
 * (`faults.<fault transfer>.<attribute>`, the agreed exception to the grammar)
 * and every control are addressed through their ids here.
 */

const forms = new FormHelper();

const playGod = ViewPlanetView.view.group.actionGroup;
const creatures = ViewPlanetView.view.group_2.right.creatures;
const wand = ViewMagicWandMagicWand_Form;
const perform = wand.magicWand_Form.perform.id;

const FAULT_DIALOG = "operation-fault";
const STACK_OVERFLOW = "ActionGroupTest.View.StackOverflowInBigBang";
const DIVISION_BY_ZERO = "ActionGroupTest.View.DivisionByZeroByThorHammer";

type ButtonInput = Parameters<typeof testIds.button>[0];

/** Invokes a member of the "Play God" button group. */
async function runPlayGod(page: Page, operation: ButtonInput): Promise<void> {
 await byTestId(page, testIds.buttonGroupDropdown(playGod._id)).click();
 await byTestId(page, testIds.button(operation)).click();
}

/**
 * Expects the operation-fault dialog to list exactly the given fault entries,
 * then closes it through its close control.
 */
async function expectFaults(
 page: Page,
 faults: Record<string, string | RegExp>,
): Promise<void> {
 await expect(byTestId(page, testIds.dialogContent(FAULT_DIALOG))).toContainText(
  "An error occurred while processing your request.",
 );
 await expect(page.locator('[data-testid^="faults."]')).toHaveCount(
  Object.keys(faults).length,
 );
 for (const [id, text] of Object.entries(faults)) {
  await expect(byTestId(page, `faults.${id}`)).toHaveText(text);
 }
 const close = byTestId(page, testIds.dialogClose(FAULT_DIALOG));
 await close.click();
 await expect(close).toHaveCount(0);
}

/**
 * Opens an input-form operation, submits it empty, then once per modeled fault
 * kind, and leaves the form through its Back control.
 */
async function expectInputFormFaults(
 page: Page,
 operation: ButtonInput,
 submit: ButtonInput,
): Promise<void> {
 await runPlayGod(page, operation);
 const submitButton = byTestId(page, testIds.button(submit));
 await submitButton.click();
 await expect(byTestId(page, testIds.field(perform))).toContainText(
  "Missing required attribute.",
 );

 await forms.selectEnum(page, perform, "StackOverflowInBingBang");
 await submitButton.click();
 await expectFaults(page, {
  [`${STACK_OVERFLOW}.gameOfLifeMessage`]: "gameOfLifeMessage: Test",
  [`${STACK_OVERFLOW}.godExists`]: "godExists: false",
  [`${STACK_OVERFLOW}.theDateOfGenesis`]: /^theDateOfGenesis: \d{4}-\d{2}-\d{2}$/,
 });

 await forms.selectEnum(page, perform, "DivisionByZeroByThorHammer");
 await submitButton.click();
 await expectFaults(page, {
  [`${DIVISION_BY_ZERO}.kickBack`]: "kickBack: Test",
 });

 await byTestId(page, testIds.button(wand.actions.back)).click();
 await expect(submitButton).toHaveCount(0);
}

test("shows modeled operation faults per fault attribute", async ({ page }) => {
 const name = `Faults-${Date.now()}`;
 await preparePlanets(page, name, [`${name}-planet`]);

 // The "Play God" operations are enabled once the planet has a creature.
 await byTestId(page, testIds.button(ViewPlanetView.actions.createLife)).click();
 await byTestId(
  page,
  testIds.button(creatures.toolbarActions.createCreature),
 ).click();
 const submitCreature = byTestId(
  page,
  testIds.button(ViewCreatureTemplateForm.actions.operationFormCallButton),
 );
 await submitCreature.click();
 await expect(submitCreature).toHaveCount(0);

 await runPlayGod(page, playGod.bang);
 await expectFaults(page, {
  [`${DIVISION_BY_ZERO}.kickBack`]: "kickBack: Hit it hard",
 });

 await expectInputFormFaults(
  page,
  playGod.createChaosForInstance,
  wand.actions
   .viewPlanetViewGroupActionGroupCreateChaosForInstanceOperationFormCallButton,
 );
 await expectInputFormFaults(
  page,
  playGod.createStaticChaos,
  wand.actions
   .viewPlanetViewGroupActionGroupCreateStaticChaosOperationFormCallButton,
 );
});
