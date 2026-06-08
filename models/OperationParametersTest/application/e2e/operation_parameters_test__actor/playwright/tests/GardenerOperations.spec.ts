import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { fillPrimitiveField, openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import {
    GardenerInfoTable,
    GardenerInfoForm,
    GardenerInfoView,
    GardenPlanForm,
    GardenInfoTable,
    LawnTable,
    LawnInfoView,
    BouquetView,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test Gardeners operations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const gardenerTableToolbar = GardenerInfoTable.table.table.toolbarActions;
    const gardenerForm         = GardenerInfoForm.form;
    const gardenerFormActions  = GardenerInfoForm.actions;
    const gardenerView         = GardenerInfoView.view;
    const gardenPlanAttrs      = GardenPlanForm.form.tabBar.group_2;
    const gardenPlanActions    = GardenPlanForm.actions;
    const lawnInfoView         = LawnInfoView.view;

    const prepareTest = async (page: Page, gardnerName: string, gardenName: string): Promise<void> => {

        await apiHelper.gotoWithWait(page);
        // Sidebar nav item 'Gardeners' has no catalogue entry (F1 finding).
        await page.getByRole('button', { name: 'Gardeners' }).click();

        // Create Gardener.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerTableToolbar.create.id), /.*template$/);
        await page.getByTestId(gardenerForm.name.id).locator('input').click();
        await page.getByTestId(gardenerForm.name.id).locator('input').fill(gardnerName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);
        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardnerName }), /.*get$/);

        // Invoke CreateGarden from GardenerInfoView.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerView.createGarden.id), /.*template$/);

        // Switch to ATTRIBUTES tab of the GardenPlan input form.
        // F4 finding: catalogue says testid suffix is `GroupVisualElement-tab` but DOM emits `GroupTab-tab`.
        // confirmed-bug, no spec change — keep label-based.
        await page.getByRole('tab', { name: 'ATTRIBUTES' }).click();
        await page.getByTestId(gardenPlanAttrs.address.id).locator('input').click();
        await page.getByTestId(gardenPlanAttrs.address.id).locator('input').fill(gardenName);
        // MUI v8 DatePicker: getByPlaceholder('MM/DD/YYYY') no longer works (the field is a
        // role="group" wrapping per-segment <span role="spinbutton"> editors). Use the helper that
        // already handles this in helpers/utils.ts (same fix as ActionGroupTest).
        await fillPrimitiveField(page, 'LastMowingDate', '05/12/2024');
        await page.getByTestId(gardenPlanAttrs.type.id).click();
        await page.getByRole('option', { name: 'japanese' }).click();
        await page.getByTestId(gardenPlanAttrs.desiredType.id).click();
        await page.getByRole('option', { name: 'japanese' }).click();
        await page.getByTestId(gardenPlanAttrs.pretty.id).locator('input').check();
        await page.getByTestId(gardenPlanActions.gardenerInfoViewCreateGardenOperationFormCallButton.id).click();
        // Confirmation dialog 'Yes' button — F2 finding (non-delete confirm; DOM testid pattern may differ from delete-action-action-confirm).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes'}), /.*get$/);

    }


   test('Create Garden operation (unmapped to input 0..1)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        // Sidebar 'Gardens' (F1).
        await page.getByRole('button', { name: 'Gardens' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'address')).toHaveText(gardenName);

    });

    test('Mown the Lawn operation (entity type input 0..1)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';
        const lawnName = gardenName + '_Lawn';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerView.mownTheLawn.id), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'string', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardenName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LawnTable.actions.gardenerInfoViewMownTheLawnCallOperation.id), /.*get$/);

        // Sidebar 'Gardens' (F1).
        await page.getByRole('button', { name: 'Gardens' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
            ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page,  page.getByRole('gridcell', { name: gardenName }), /.*get$/);
        // Lone-icon 'view' button on the lawn link (no catalogue sub-action for Link view) — mui-icon-caret exempt.
        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByTestId(lawnInfoView.freshlyMowed.id)).toBeVisible();
        await expect(page.getByTestId(lawnInfoView.freshlyMowed.id).locator('input')).toBeChecked();
        await expect(page.getByTestId(lawnInfoView.address.id).locator('input')).toHaveValue(lawnName);

    });

    test('Grow Flowers operation (mapped to input 0..1) Conditional dialog (Condition false)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerView.growFlowers.id), /.*range$/);
        
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardnerName }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(GardenInfoTable.actions.gardenerInfoViewGrowFlowersCallOperation.id), /.*get$/);

        // Sidebar 'Gardens' (F1).
        await page.getByRole('button', { name: 'Gardens' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);
        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);
        // MUI pagination "Rows per page" select (current value '10') and the '50' option — mui-menu-option exempts.
        await page.getByLabel('10').nth(4).click();
        await page.getByRole('option', { name: '50' }).click();

        await page.waitForTimeout(300);

        // 5th grid (index 4) on GardenInfoView — content-assertion exempt (specific grid mapping not yet probed).
        await expect(page.getByRole('grid').nth(4).getByRole('row')).toHaveCount(17);

    });

    test('Grow Flowers operation (mapped to input 0..1) Conditional dialog (Condition true)', async ({ page }) => {
        const gardnerName = 'J_' + TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerView.growFlowers.id), /.*range$/);

        
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardnerName }).click();


        await page.getByTestId(GardenInfoTable.actions.gardenerInfoViewGrowFlowersCallOperation.id).click();
        // Conditional confirmation dialog (Condition true: gardener name starts with 'J_') — F2 finding.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes'}), /.*get$/);

        // The 'Yes' confirmation triggers a downstream backend update that re-loads the Gardens
        // relation table; without giving the new view time to settle, the Filter button's
        // popover still animates while clearFilters() tries to click 'Clear all', producing an
        // 'element is not stable' flake. Wait for network quiescence + a short paint settle
        // before opening the filter, matching the pattern already used at line ~152 below.
        // Sidebar 'Gardens' (F1).
        await page.getByRole('button', { name: 'Gardens' }).click();
        await page.waitForLoadState('networkidle');
        await page.waitForTimeout(300);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);
        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);
        // MUI pagination — mui-menu-option exempts.
        await page.getByLabel('10').nth(4).click();
        await page.getByRole('option', { name: '50' }).click();

        await page.waitForTimeout(300);

        // 5th grid (index 4) on GardenInfoView — content-assertion exempt.
        await expect(page.getByRole('grid').nth(4).getByRole('row')).toHaveCount(17);

    });

    test('Pick Some Flowers operation (operation with mapped to as input and entity as output)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';
        const lawnName = gardenName + '_Lawn';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerView.pickFlowers.id), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardenName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(GardenInfoTable.actions.gardenerInfoViewPickFlowersCallOperation.id), /.*get$/);

        // BouquetView output.
        await expect(page.getByTestId(BouquetView.view.rELATIONS.decoration.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(BouquetView.view.pretty.id).locator('input')).toBeChecked();

        await expect(tableHelper.getRows(page)).toHaveCount(8);

        await page.getByTestId(BouquetView.view.rELATIONS.origin.id).click();

        // After Origin click, destination view's grid contains the gardenName — content-assertion exempt (destination not yet probed).
        await expect(page.getByRole('grid')).toContainText(gardenName);

    });

});
