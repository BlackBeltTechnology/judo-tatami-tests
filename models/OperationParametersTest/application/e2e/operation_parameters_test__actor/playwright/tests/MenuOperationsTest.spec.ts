import test, { expect } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { createOnAccesList, fillPrimitiveField, navigateToAccess, openAddAndApplyFilters, submitOnAccesListCreate } from "../helpers/utils";
import { TableHelper } from "../helpers/TableHelper";
import { fa, faker } from '@faker-js/faker';
import {
   FlowerInfoView,
   GardenPlanForm,
   GardenInfoView,
   GardenInfoTable,
   GardenerInfoTable,
   GardenerInfoView,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Testing static operations called from menu', () => {
   const apiHelper: ApiHelper = new ApiHelper();
   const tableHelper: TableHelper = new TableHelper();
   const equals: string = "Equals";
   const like: string = "Like";

   test('Operation without input and output', async ({ page }) => {
      await apiHelper.gotoWithWait(page);

      // F5: menu-level static operation buttons have no DOM testid — keep label-based.
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰳒 Create random gardener' }), /.*createRandomGardener$/);

      const [response] = await Promise.all([
         page.waitForResponse(resp => /.*createRandomGardener$/.test(resp.url())),
         // F5: menu-level static operation button.
         page.getByRole('button', { name: '󰳒 Create random gardener' }).click(),
      ]);

      expect(response.status()).toBe(204);

   }); 

   test('Operation with mapped output and without input', async ({ page }) => {
      const flowerType: string = "Rose";
      const flowerColour: string = "white static op";

      await apiHelper.gotoWithWait(page);
      // F5: menu-level static operation button.
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰉊 Create random flower' }), /.*get$/);

      // FlowerInfoView output (NOT FlowerView — mapped transfer object, verified via runtime probe).
      await expect(page.getByTestId(FlowerInfoView.view.type.id).locator('input')).toHaveValue(flowerType);
      await expect(page.getByTestId(FlowerInfoView.view.colour.id).locator('input')).toHaveValue(flowerColour);
     
   });

   test('Operation with unmapped input and mapped output', async ({ page }) => {
      const address: string = faker.string.alpha(10) + " Street";

      await apiHelper.gotoWithWait(page);
      // F5: menu-level static operation button.
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰳑 Create static garden' }), /.*template$/);
      // F4: catalogue tab suffix mismatch — keep label-based.
      await page.getByRole('tab', { name: 'ATTRIBUTES' }).click();
      await page.getByTestId(GardenPlanForm.form.tabBar.group_2.address.id).locator('input').click();
      await page.getByTestId(GardenPlanForm.form.tabBar.group_2.address.id).locator('input').fill(address);
      await page.getByTestId(GardenPlanForm.actions.actorCreateStaticGardenCreateStaticGardenOperationFormCallButton.id).click();
      // GardenInfoView output (mapped transfer object).
      await expect(page.getByTestId(GardenInfoView.view.address.id).locator('input')).toHaveValue(address);

      // Sidebar 'Gardens' (F1).
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Gardens' }), /.*list$/);
      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'address', startOption: like, option: like, value: address, type: "text" },
      ]);
      await expect(tableHelper.getRows(page)).toHaveCount(1);
      // Scope the content assertion to the testid'd GardenInfoTable (replaces the bare `getByRole('rowgroup')`).
      await expect(page.getByTestId(GardenInfoTable.table.table._id)).toContainText(address);
   });

   test('Operation with mapped input and mapped output', async ({ page }) => {
      const gardenerName: string = faker.string.alpha(10);
      const gardenerNameAfterOP: string = gardenerName + " Static Op";

      await apiHelper.gotoWithWait(page);

      await navigateToAccess(page, 'Gardeners');
      await createOnAccesList(page, page);

      await fillPrimitiveField(page, 'Name', gardenerName);

      await submitOnAccesListCreate(page);

      // F5: menu-level static operation button.
      await page.getByRole('button', { name: '󱨟 Create static gardener' }).click();

      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: gardenerName, type: "text" },
      ]);

      // tableHelper.getRows scoped to dialog — selector dialog content (content-assertion / MUI internal).
      await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
      // Row-by-content + 'Select row' checkbox (F3 + mui-menu-option).
      await page.getByRole('row', { name: `Select row ${gardenerName}` }).getByLabel('Select row').check();
      await page.getByTestId(GardenerInfoTable.actions.callOperation.id).click();

      // GardenerInfoView output (mapped transfer object).
      await expect(page.getByTestId(GardenerInfoView.view.name.id).locator('input')).toHaveValue(gardenerNameAfterOP);
      
      await navigateToAccess(page, 'Gardeners');

      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: gardenerNameAfterOP, type: "text" },
      ])

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      // Scope to testid'd GardenerInfoTable.
      await expect(page.getByTestId(GardenerInfoTable.table.table._id)).toContainText(gardenerNameAfterOP);
   });
});
