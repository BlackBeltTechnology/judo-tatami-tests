import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import {
    FloristInfoTable,
    FloristInfoForm,
    FloristInfoView,
    BouquetView,
    BouquetPlanView,
    FlowerGardenView,
    FlowerTable,
} from '../helpers/visualElementIds/VisualElementIds';


test.describe('Test Florists operations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const floristTableToolbar = FloristInfoTable.table.table.toolbarActions;
    const floristForm        = FloristInfoForm.form;
    const floristFormActions = FloristInfoForm.actions;
    const floristView        = FloristInfoView.view;

    const prepareTest = async (page: Page, floristsName: string): Promise<void> => {

        await apiHelper.gotoWithWait(page);
        // Sidebar nav item 'Florists' has no catalogue entry (F1 finding).
        await page.getByRole('button', { name: 'Florists' }).click();

        // Create Florist
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristTableToolbar.create.id), /.*template$/);
        await page.getByTestId(floristForm.name.id).locator('input').click();
        await page.getByTestId(floristForm.name.id).locator('input').fill(floristsName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: floristsName, type: 'text' },
            ]);

        // DataGrid row click by content (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: floristsName }), /.*get$/);

    }


   test('Create Bouquet Plan operation (output type is unmapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristView.createBouquetPlan.id), /.*get$/);

        // BouquetPlanView output: roses grid and flowers grid.
        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.roses._id)).toContainText('Rose');

        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.flowers._id)).toContainText('Dandelion');
        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.flowers._id)).toContainText('Calendula');
        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.flowers._id)).toContainText('Tulip');
        await expect(page.getByTestId(BouquetPlanView.view.wrapperColour.id).locator('input')).toHaveValue('silver');

        await page.getByTestId(BouquetPlanView.actions.back.id).click();
        
    });

    test('Create Bouquet operation (output type is entity type 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);

        // Sidebar nav item 'Florists' has no catalogue entry (F1 finding).
        await page.getByRole('button', { name: 'Florists' }).click();
        // DataGrid row click by content (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: floristsName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristView.createBouquet.id), /.*get$/);

        // BouquetView output.
        await expect(page.getByTestId(BouquetView.view.pretty.id).locator('input')).toBeChecked();
        await expect(page.getByTestId(BouquetView.view.rELATIONS.decoration.id).locator('input')).toHaveValue('ribbon');
        await expect(page.getByTestId(BouquetView.view.rELATIONS.origin.id)).toBeEnabled();

        // Click RedFlowers → navigates to FlowerTable filtered by red.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(BouquetView.view.rELATIONS.redFlowers.id), /.*list$/);
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByTestId(FlowerTable.table.table._id)).toContainText('red');

        // Back from FlowerTable → BouquetView.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(FlowerTable.actions.back.id), /.*get$/);
        await expect(tableHelper.getRows(page)).toHaveCount(5);

        // Back from BouquetView → FloristInfoView.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(BouquetView.actions.back.id), /.*get$/);
        
    });

    test('Decorate Garden operation (output type is mapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristView.decorateGarden.id), /.*get$/);

        // FlowerGardenView output (NOT GardenView — verified via runtime probe).
        await expect(page.getByTestId(FlowerGardenView.view.address.id).locator('input')).toHaveValue('52 Silk Road, Rainbow City');
        await expect(page.getByTestId(FlowerGardenView.view.pretty.id).locator('input')).toBeChecked();
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.gnome.id).locator('input')).toHaveValue('red');
        await expect(page.getByTestId(FlowerGardenView.view.type.id).locator('input')).toHaveValue('japanese');
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.lawn.id).locator('input')).toHaveValue('11 Silver Square, Orchid Town');

        // 3 inline grids on FlowerGardenView, verified order via runtime probe:
        //   nth(0) = redFlowers (3 rows), nth(1) = equipment (2 rows), nth(2) = flowers (9 rows)
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.redFlowers._id).getByRole('row')).toHaveCount(3);
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.equipment._id).getByRole('row')).toHaveCount(2);
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.flowers._id).getByRole('row')).toHaveCount(9);
        
        await page.getByTestId(FlowerGardenView.actions.back.id).click();
    });

});
