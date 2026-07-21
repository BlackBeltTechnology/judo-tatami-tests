import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl } from '@faker-js/faker';
import { assertRows, fillPrimitiveField, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import {GardenerInfoTable,
    GardenerInfoForm,
    GardenPlanForm,
    GardenInfoTable,
    LawnTable,
    LawnInfoView,
    BouquetView,
    Sidebar,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test Gardeners row operations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const gardenerTable        = GardenerInfoTable.table.table;
    const gardenerTableToolbar = gardenerTable.toolbarActions;
    const gardenerTableRow     = gardenerTable.rowActions;
    const gardenerForm         = GardenerInfoForm.form;
    const gardenerFormActions  = GardenerInfoForm.actions;
    const gardenPlanAttrs      = GardenPlanForm.form.tabBar.group_2;
    const gardenPlanActions    = GardenPlanForm.actions;
    const lawnInfoView         = LawnInfoView.view;

    const prepareTest = async (page: Page, gardnerName: string, gardenName : string): Promise<void> => {

        await apiHelper.gotoWithWait(page);
        await page.getByTestId(Sidebar.navItems.accessTablePage.id).click();

        // Create Gardener.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerTableToolbar.create.id), /.*template$/);
        await page.getByTestId(gardenerForm.name.id).locator('input').click();
        await page.getByTestId(gardenerForm.name.id).locator('input').fill(gardnerName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(gardenerFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);
        await page.waitForTimeout(300);

        // Row-action kebab (mui-icon-caret exempt).
        await page.getByRole('button', { name: '󰍝' }).click();
        // Menu item — gardenerTableRow.createGarden (label="CreateGarden" in catalogue; rendered as 'createGarden' in DOM but the testid is what matters).
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${gardenerTableRow.createGarden.id}-"]`), /.*template$/);

        await createGarden(page, gardenName);
    
    }

    const createGarden = async (page: Page, gardenName: string): Promise<void> => {

        await page.getByTestId(gardenPlanAttrs.tab).click();
        await page.getByTestId(gardenPlanAttrs.address.id).locator('input').click();
        await page.getByTestId(gardenPlanAttrs.address.id).locator('input').fill(gardenName);
        await page.waitForTimeout(800);
        // MUI v8 DatePicker: getByPlaceholder('MM/DD/YYYY') no longer works (the field is a
        // role="group" wrapping per-segment <span role="spinbutton"> editors). Use the helper that
        // already handles this in helpers/utils.ts (same fix as ActionGroupTest).
        await fillPrimitiveField(page, 'LastMowingDate', '05/12/2024');
        await page.getByTestId(gardenPlanAttrs.type.id).click();
        await page.getByRole('option', { name: 'japanese' }).click();
        await page.getByTestId(gardenPlanAttrs.desiredType.id).click();
        await page.getByRole('option', { name: 'japanese' }).click();
        await page.getByTestId(gardenPlanAttrs.pretty.id).locator('input').check();
        // Submit: Table-variant since CreateGarden is invoked from the row menu in the GardenerInfo table.
        await page.getByTestId(gardenPlanActions.gardenerInfoTableCreateGardenOperationFormCallButton.id).click();
        // F2: confirm dialog 'Yes' — keep label-based.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes'}), /.*list$/);

    }


   test('Create Garden row operation (unmapped to input 0..1)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const lawnName = gardnerName + '_Lawn';
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        // Sidebar 'Gardens' (F1).
        await page.getByTestId(Sidebar.navItems.accessTablePage3.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'address')).toHaveText(gardenName);

    });

    test('Mown the Lawn row operation (entity type input 0..1)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';
        const lawnName = gardenName + '_Lawn';

        await prepareTest(page, gardnerName, gardenName);

        // Row-action kebab (mui-icon-caret exempt).
        await page.getByRole('button', { name: '󰍝' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${gardenerTableRow.mownTheLawn.id}-"]`), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'string', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardenName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(LawnTable.actions.gardenerInfoTableMownTheLawnCallOperation.id), /.*list$/);

        // Sidebar 'Gardens' (F1).
        await page.getByTestId(Sidebar.navItems.accessTablePage3.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
            ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page,  page.getByRole('gridcell', { name: gardenName }), /.*get$/);

        // Lone-icon 'view' on lawn link (mui-icon-caret exempt; no catalogue sub-action for Link view).
        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByTestId(lawnInfoView.freshlyMowed.id)).toBeVisible();
        await expect(page.getByTestId(lawnInfoView.freshlyMowed.id).locator('input')).toBeChecked();
        await expect(page.getByTestId(lawnInfoView.address.id).locator('input')).toHaveValue(lawnName);

    });

    test('Grow Flowers row operation (mapped to input 0..1) Conditional dialog (Condition false)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        // Row-action kebab (mui-icon-caret exempt).
        await page.getByRole('button', { name: '󰍝' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${gardenerTableRow.growFlowers.id}-"]`), /.*range$/);


        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardnerName }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(GardenInfoTable.actions.gardenerInfoTableGrowFlowersCallOperation.id), /.*list$/);

        // Sidebar 'Gardens' (F1).
        await page.getByTestId(Sidebar.navItems.accessTablePage3.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);
        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardnerName }), /.*get$/);
        // MUI pagination — mui-menu-option exempts.
        await page.getByLabel('10').nth(4).click();
        await page.getByRole('option', { name: '50' }).click();

        await page.waitForTimeout(300);

        // 5th grid (index 4) on GardenInfoView — content-assertion exempt.
        await expect(page.getByRole('grid').nth(4).getByRole('row')).toHaveCount(17);

    });

    test('Grow Flowers row operation (mapped to input 0..1) Conditional dialog (Condition true)', async ({ page }) => {
        const gardnerName = 'J_' + TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        // Row-action kebab (mui-icon-caret exempt).
        await page.getByRole('button', { name: '󰍝' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${gardenerTableRow.growFlowers.id}-"]`), /.*range$/);

        
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardnerName }).click();

        await page.getByTestId(GardenInfoTable.actions.gardenerInfoTableGrowFlowersCallOperation.id).click();
        // F2: confirm dialog 'Yes' (conditional confirm) — keep label-based.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes'}), /.*list$/);

        // Sidebar 'Gardens' (F1).
        await page.getByTestId(Sidebar.navItems.accessTablePage3.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);
        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardnerName }), /.*get$/);
        // MUI pagination — mui-menu-option exempts.
        await page.getByLabel('10').nth(4).click();
        await page.getByRole('option', { name: '50' }).click();

        await page.waitForTimeout(300);

        // 5th grid (index 4) on GardenInfoView — content-assertion exempt.
        await expect(page.getByRole('grid').nth(4).getByRole('row')).toHaveCount(17);

    });

    test('Pick Some Flowers row operation (operation with mapped to as input and entity as output)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        // Row-action kebab (mui-icon-caret exempt).
        await page.getByRole('button', { name: '󰍝' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${gardenerTableRow.pickFlowers.id}-"]`), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: gardnerName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(GardenInfoTable.actions.gardenerInfoTablePickFlowersCallOperation.id), /.*get$/);

        // BouquetView output.
        await expect(page.getByTestId(BouquetView.view.rELATIONS.decoration.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(BouquetView.view.pretty.id).locator('input')).toBeChecked();

        await expect(tableHelper.getRows(page)).toHaveCount(8);

        await page.getByTestId(BouquetView.view.rELATIONS.origin.id).click();

        // After Origin click, destination view's grid contains the gardnerName — content-assertion exempt.
        await expect(page.getByRole('grid')).toContainText(gardnerName);

    });

});
