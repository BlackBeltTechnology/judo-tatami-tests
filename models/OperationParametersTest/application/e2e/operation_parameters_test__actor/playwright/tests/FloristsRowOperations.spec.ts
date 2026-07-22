import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import {
    FloristInfoTable,
    FloristInfoForm,
    BouquetView,
    BouquetPlanView,
    FlowerGardenView,
    FlowerTable,
    Sidebar,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test Florists row operations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const floristTable        = FloristInfoTable.table.table;
    const floristTableToolbar = floristTable.toolbarActions;
    const floristTableRow     = floristTable.rowActions;
    const floristForm         = FloristInfoForm.form;
    const floristFormActions  = FloristInfoForm.actions;

    const prepareTest = async (page: Page, floristsName: string): Promise<void> => {

        await apiHelper.gotoWithWait(page);
        await page.getByTestId(Sidebar.navItems.accessTablePage2.id).click();

        // Create Florist
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristTableToolbar.create.id), /.*template$/);
        await page.getByTestId(floristForm.name.id).locator('input').click();
        await page.getByTestId(floristForm.name.id).locator('input').fill(floristsName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(floristFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: floristsName, type: 'text' },
            ]);
    }

   test('Create Bouquet Plan row operation (output type is unmapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);
        await page.waitForTimeout(300);

        // Row-action kebab opener — mui-icon-caret exempt per design D5 (DOM testid exists but is non-unique across rows and not catalogue-enumerated).
        await page.getByRole('button', { name: '󰍝' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${floristTableRow.createBouquetPlan.id}-"]`), /.*list$/);

        // BouquetPlanView output.
        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.roses._id)).toContainText('Rose');

        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.flowers._id)).toContainText('Dandelion');
        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.flowers._id)).toContainText('Calendula');
        await expect(page.getByTestId(BouquetPlanView.view.rELATIONS.flowers._id)).toContainText('Tulip');
        await expect(page.getByTestId(BouquetPlanView.view.wrapperColour.id).locator('input')).toHaveValue('silver');

        await page.getByTestId(BouquetPlanView.actions.back.id).click();
        
    });

    test('Create Bouquet row operation (output type is entity type 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);
        await page.waitForTimeout(300);

        // mui-icon-caret exempt.
        await page.getByRole('button', { name: '󰍝' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${floristTableRow.createBouquet.id}-"]`), /.*get$/);

        // BouquetView output.
        await expect(page.getByTestId(BouquetView.view.pretty.id).locator('input')).toBeChecked();
        await expect(page.getByTestId(BouquetView.view.rELATIONS.decoration.id).locator('input')).toHaveValue('ribbon');
        await expect(page.getByTestId(BouquetView.view.rELATIONS.origin.id)).toBeEnabled();

        // RedFlowers TabularReferenceFieldButton → navigates to FlowerTable (probed in FloristsOperations.spec.ts).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(BouquetView.view.rELATIONS.redFlowers.id), /.*list$/);
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByTestId(FlowerTable.table.table._id)).toContainText('red');

        // Back from FlowerTable → BouquetView.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(FlowerTable.actions.back.id), /.*get$/);
        await expect(tableHelper.getRows(page)).toHaveCount(5);

        // Back from BouquetView → FloristInfoTable.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(BouquetView.actions.back.id), /.*list$/);
        
    });

    test('Decorate Garden row operation (output type is mapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);
        await page.waitForTimeout(300);

        // mui-icon-caret exempt.
        await page.getByRole('button', { name: '󰍝' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${floristTableRow.decorateGarden.id}-"]`), /.*get$/);

        // FlowerGardenView output (NOT GardenView — verified via runtime probe in FloristsOperations.spec.ts).
        await expect(page.getByTestId(FlowerGardenView.view.address.id).locator('input')).toHaveValue('52 Silk Road, Rainbow City');
        await expect(page.getByTestId(FlowerGardenView.view.pretty.id).locator('input')).toBeChecked();
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.gnome.id).locator('input')).toHaveValue('red');
        await expect(page.getByTestId(FlowerGardenView.view.type.id).locator('input')).toHaveValue('japanese');
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.lawn.id).locator('input')).toHaveValue('11 Silver Square, Orchid Town');

        // 3 inline grids on FlowerGardenView (render order verified via probe):
        //   nth(0) = redFlowers (3 rows), nth(1) = equipment (2 rows), nth(2) = flowers (9 rows)
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.redFlowers._id).getByRole('row')).toHaveCount(3);
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.equipment._id).getByRole('row')).toHaveCount(2);
        await expect(page.getByTestId(FlowerGardenView.view.rELATIONS.flowers._id).getByRole('row')).toHaveCount(9);
        
        await page.getByTestId(FlowerGardenView.actions.back.id).click();
    });

});
