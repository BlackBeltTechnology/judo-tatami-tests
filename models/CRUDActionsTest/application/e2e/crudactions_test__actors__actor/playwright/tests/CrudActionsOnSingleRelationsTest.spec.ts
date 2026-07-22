import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import {
    BoxSingleRelationsBoxSingleRelations,
    BoxSingleRelationsForm,
    BoxSingleRelationsView,
    LidInfoForm,
    LidInfoView,
    LidInfoLidInfo,
    LiningInfoForm,
    LiningInfoView,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';


test.describe('Test CRUD actions on single relations', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const boxTable        = BoxSingleRelationsBoxSingleRelations.boxSingleRelations.boxSingleRelations;
    const boxTableToolbar = boxTable.toolbarActions;
    const boxForm         = BoxSingleRelationsForm.form;
    const boxFormActions  = BoxSingleRelationsForm.actions;
    const boxView         = BoxSingleRelationsView.view;
    const boxViewActions  = BoxSingleRelationsView.actions;
    const lidForm         = LidInfoForm.form;
    const lidView         = LidInfoView.view;
    const lidViewActions  = LidInfoView.actions;
    const liningForm      = LiningInfoForm.form;
    const liningView      = LiningInfoView.view;
    const liningViewActions = LiningInfoView.actions;

    test('Check values', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        // F1 (Wave 1+2 catalogue)
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        // mui-menu-option exempt — enum value pick from open Combo.
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByTestId(boxFormActions.create.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        // mui-menu-option exempt — DataGrid row click by content.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/)

        await expect(page.getByTestId(boxView.attributes.colour.id).locator('input')).toHaveValue(color);
        await expect(page.getByTestId(boxView.attributes.size.id).locator('input')).toHaveValue('huge');
    });

    test('Test Update on Derived Derived/Aggregation (RedLid)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        // F1 (Wave 1+2 catalogue)
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByTestId(boxFormActions.create.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        await expect(page.getByTestId(boxView.attributes.colour.id).locator('input')).toHaveValue(color);
        await expect(page.getByTestId(boxView.attributes.size.id).locator('input')).toHaveValue('huge');

        const lidLocator = page.getByTestId(boxView.storedAssociationRelations.lid.id).first();
        // Inline-create on Lid TabularReferenceFieldRelationDefinedLink — missing-catalog-entry.
        await lidLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByTestId(lidForm.attributes.colour.id).locator('input').fill('Red');
        await page.waitForTimeout(800);
        // 'Open' button inside Size combo of Lid dialog — missing-catalog-entry.
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'big' }).click();
        // '󰄬 Ok' selector-dialog confirm — missing-catalog-entry (no catalogue path).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LidInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);

        const redLidLocator = page.getByTestId(boxView.derivedRelations.redLid.id).first();
        // Inline-view on RedLid — missing-catalog-entry.
        await redLidLocator.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByTestId(lidView.attributes.colour.id).locator('input')).toHaveValue('Red');
        await expect(page.getByTestId(lidView.attributes.size.id).locator('input')).toHaveValue('big');

        await page.getByTestId(lidView.attributes.colour.id).locator('input').click();

        await page.getByTestId(lidView.attributes.colour.id).locator('input').press('Alt+Shift+ArrowRight');
        await page.getByTestId(lidView.attributes.colour.id).locator('input').fill('Silver');
        await page.waitForTimeout(800);
        await page.getByTestId(lidView.attributes.size.id).locator('input').click();
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(lidViewActions.update.id), /.*get$/);

        // JNG-5625 ////////////////////////////////////////////////////
        await expect(page.getByTestId(lidView.attributes.colour.id).locator('input')).toHaveValue('Silver');
        await expect(page.getByTestId(lidView.attributes.size.id).locator('input')).toHaveValue('medium');
        ////////////////////////////////////////////////////////////////

        await page.getByTestId(lidView.attributes.colour.id).locator('input').press('Alt+Shift+ArrowRight');
        await page.getByTestId(lidView.attributes.colour.id).locator('input').fill('Red');
        await page.waitForTimeout(800);
        await page.getByTestId(lidView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'big' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(lidViewActions.update.id), /.*get$/);
    });
    

    test('Test Update on Derived Derived/Association (RedLining)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        // F1 (Wave 1+2 catalogue)
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByTestId(boxFormActions.create.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        const liningLocator = page.getByTestId(boxView.storedContainmentRelations.lining.id).first();
        // Inline-create on Lining — missing-catalog-entry.
        await liningLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByTestId(liningForm.attributes.colour.id).locator('input').fill('Red');
        await page.waitForTimeout(800);
        // 'Open' button on Lining dialog Size combo — missing-catalog-entry.
        await page.getByRole('button', { name: 'Open' }).click();
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: 'tiny' }).click();
        // '󰄬 Ok' — missing-catalog-entry.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LiningInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);

        // RedLining is a TabularReferenceFieldButton — clicking it navigates to its view.
        await page.getByTestId(boxView.derivedRelations.redLining.id).click();

        await expect(page.getByTestId(liningView.attributes.colour.id).locator('input')).toHaveValue('Red');
        await expect(page.getByTestId(liningView.attributes.size.id).locator('input')).toHaveValue('tiny');

        await page.getByTestId(liningView.attributes.colour.id).locator('input').click();
        await page.getByTestId(liningView.attributes.colour.id).locator('input').press('Alt+Shift+ArrowRight');
        await page.getByTestId(liningView.attributes.colour.id).locator('input').fill('Silver');
        await page.waitForTimeout(800);
        await page.getByTestId(liningView.attributes.size.id).locator('input').click();
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(liningViewActions.update.id), /.*get$/);

        // JNG-5625 ////////////////////////////////////////////////////
        await expect(page.getByTestId(liningView.attributes.colour.id).locator('input')).toHaveValue('Silver');
        await expect(page.getByTestId(liningView.attributes.size.id).locator('input')).toHaveValue('medium');
        ////////////////////////////////////////////////////////////////

        await page.getByTestId(liningView.attributes.colour.id).locator('input').press('Alt+Shift+ArrowRight');
        await page.getByTestId(liningView.attributes.colour.id).locator('input').fill('Red');
        await page.waitForTimeout(800);
        await page.getByTestId(liningView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(liningViewActions.update.id), /.*get$/);
    });

    test('Test Update on Derived Composition/Aggregation (Lining)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color1 = TEST_DATA_PREFIX + faker.string.alpha(10);

        const componentLocator = page.getByTestId(boxView.storedContainmentRelations.lining.id).first();

        await apiHelper.gotoWithWait(page);
        // F1 (Wave 1+2 catalogue)
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByTestId(boxFormActions.create.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        // Page-level '󱪝' on (likely first) inline relation — missing-catalogue-entry.
        await page.getByRole('button', { name: '󱪝' }).first().click();

        await page.getByTestId(liningForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        // 'Open' on Lining dialog Size combo — missing-catalog-entry.
        await page.getByRole('button', { name: 'Open' }).click();
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LiningInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);

        // Inline-view on Lining — missing-catalog-entry.
        await componentLocator.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByTestId(liningView.attributes.colour.id).locator('input')).toHaveValue(color);
        await expect(page.getByTestId(liningView.attributes.size.id).locator('input')).toHaveValue('medium');

        await page.getByTestId(liningView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'small' }).click();

        await expect(page.getByTestId(liningView.attributes.size.id).locator('input')).toHaveValue('small');

        await page.getByTestId(liningView.attributes.colour.id).locator('input').click();
        await page.getByTestId(liningView.attributes.colour.id).locator('input').press('Meta+Shift+ArrowRight');
        await page.getByTestId(liningView.attributes.colour.id).locator('input').fill(color1);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(liningViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(liningView.attributes.colour.id).locator('input')).toHaveValue(color1);
        await expect(page.getByTestId(liningView.attributes.size.id).locator('input')).toHaveValue('small');

    });

    test('Test Update on Derived Association/Aggregation (Lid)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color1_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color2 = TEST_DATA_PREFIX + faker.string.alpha(10);

        const componentLocator = page.getByTestId(boxView.storedAssociationRelations.lid.id).first();

        await apiHelper.gotoWithWait(page);
        // F1 (Wave 1+2 catalogue)
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByTestId(boxFormActions.create.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        // Open-selector '󰌷' on Lid inline relation — missing-catalog-entry.
        await componentLocator.getByRole('button', { name: '󰌷' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: 'Gray', type: 'text' },
        ]);

        // F3 — Wave 1+2 catalogue exposes selectRow.idPrefix but DOM never emits per-row testids (F21);
        // row accessible name also dropped 'Select row' prefix in Wave 1+2. Fallback to row checkbox.
        await page.getByRole('row', { name: 'Gray tiny' }).locator('input[type="checkbox"]').check();
        // Selector-dialog Set action on LidInfo selector.
        await page.getByTestId(LidInfoLidInfo.actions.set.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await page.waitForTimeout(800);
        await expect(page.getByTestId(boxView.storedAssociationRelations.lid.id).locator('input')).toHaveValue('Gray');
        // '󰅀' lone-icon caret on Lid inline field — mui-icon-caret exempt.
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        // Menu item inside open menu — mui-menu-option exempt.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: 'Gold', type: 'text' },
        ]);

        // F3 — see above (F21: per-row selectRow testid missing in DOM)
        await page.getByRole('row', { name: 'Gold small' }).locator('input[type="checkbox"]').check();
        await page.getByTestId(LidInfoLidInfo.actions.set.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);
        await expect(page.getByTestId(boxView.storedAssociationRelations.lid.id).locator('input')).toHaveValue('Gold');
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        // mui-menu-option exempt.
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(boxView.storedAssociationRelations.lid.id).locator('input')).toBeEmpty();

        // Inline-create '󱪝' — missing-catalog-entry.
        await componentLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByTestId(lidForm.attributes.colour.id).locator('input').fill(color2);
        await page.waitForTimeout(800);
        // 'Open' button on Lid dialog Size combo — missing-catalog-entry.
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LidInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();        

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await componentLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByTestId(lidForm.attributes.colour.id).locator('input').fill(color1);
        await page.waitForTimeout(800);
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LidInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);
        // Inline-view '󰈈' — missing-catalog-entry.
        await componentLocator.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByTestId(lidView.attributes.colour.id).locator('input')).toHaveValue(color1);
        await expect(page.getByTestId(lidView.attributes.size.id).locator('input')).toHaveValue('tiny');

        await page.getByTestId(lidView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'big' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(lidViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(lidView.attributes.colour.id).locator('input')).toHaveValue(color1);
        await expect(page.getByTestId(lidView.attributes.size.id).locator('input')).toHaveValue('big');

        await page.getByTestId(lidView.attributes.colour.id).locator('input').click();
        await page.getByTestId(lidView.attributes.colour.id).locator('input').fill(color1_update);
        await page.waitForTimeout(800);
        await page.getByTestId(lidView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'small' }).click();
        await page.getByTestId(lidViewActions.update.id).click();

        await expect(page.getByTestId(lidView.attributes.colour.id).locator('input')).toHaveValue(color1_update);
        await expect(page.getByTestId(lidView.attributes.size.id).locator('input')).toHaveValue('small');

        await page.getByTestId(lidViewActions.back.id).click();
        await page.waitForTimeout(800);
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // F2 — element-delete (unset-via-menu) confirm dialog is NOT catalogued (only Table-level deleteAction/rowDeleteAction are). Wave 3 candidate.
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(page.getByTestId(boxView.storedAssociationRelations.lid.id).locator('input')).toBeEmpty();

        // Open-selector '󰌷' on empty lid — missing-catalog-entry.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color2, type: 'text' },
        ]);
        await page.getByRole('gridcell', { name: color2 }).click();

        await page.getByTestId(LidInfoLidInfo.actions.set.id).click();
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        await page.waitForTimeout(800);
        await componentLocator.getByRole('button', { name: '󰈈' }).click();
        await page.getByTestId(lidView.attributes.size.id).locator('input').click();
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: 'medium' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(lidViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(lidView.attributes.size.id).locator('input')).toHaveValue('medium');
        await expect(page.getByTestId(lidView.attributes.colour.id).locator('input')).toHaveValue(color2);

        await page.getByTestId(lidViewActions.back.id).click();

    });
});
