import test, { expect } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { createOnAccesList, fillPrimitiveField, navigateToAccess, openAddAndApplyFilters, submitOnAccesListCreate } from "../helpers/utils";
import { TableHelper } from "../helpers/TableHelper";
import { fa, faker } from '@faker-js/faker';

test.describe('Testing static operations called from menu', () => {
   const apiHelper: ApiHelper = new ApiHelper();
   const tableHelper: TableHelper = new TableHelper();
   const equals: string = "Equals";
   const like: string = "Like";

   test('Operation without input and output', async ({ page }) => {
      await apiHelper.gotoWithWait(page);

      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰳒 Create random gardener' }), /.*createRandomGardener$/);

      const [response] = await Promise.all([
         page.waitForResponse(resp => /.*createRandomGardener$/.test(resp.url())),
         page.getByRole('button', { name: '󰳒 Create random gardener' }).click(),
      ]);

      expect(response.status()).toBe(204);

   }); 

   test('Operation with mapped output and without input', async ({ page }) => {
      const flowerType: string = "Rose";
      const flowerColour: string = "white static op";

      await apiHelper.gotoWithWait(page);
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰉊 Create random flower' }), /.*get$/);

      await expect(page.getByLabel('Type')).toHaveValue(flowerType);
      await expect(page.getByLabel('Colour')).toHaveValue(flowerColour);
     
   });

   test('Operation with unmapped input and mapped output', async ({ page }) => {
      const address: string = faker.string.alpha(10) + " Street";

      await apiHelper.gotoWithWait(page);
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰳑 Create static garden' }), /.*template$/);
      await page.getByRole('tab', { name: 'ATTRIBUTES' }).click();
      await page.getByLabel('Address').click();
      await page.getByLabel('Address').fill(address);
      await page.getByRole('button', { name: 'Submit' }).click();
      await expect(page.getByLabel('Address')).toHaveValue(address);

      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Gardens' }), /.*list$/);
      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'address', startOption: like, option: like, value: address, type: "text" },
      ]);
      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(page.getByRole('rowgroup')).toContainText(address);
   });

   test('Operation with mapped input and mapped output', async ({ page }) => {
      const gardenerName: string = faker.string.alpha(10);
      const gardenerNameAfterOP: string = gardenerName + " Static Op";

      await apiHelper.gotoWithWait(page);

      await navigateToAccess(page, 'Gardeners');
      await createOnAccesList(page, page);

      await fillPrimitiveField(page, 'Name', gardenerName);

      await submitOnAccesListCreate(page);

      await page.getByRole('button', { name: '󱨟 Create static gardener' }).click();

      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: gardenerName, type: "text" },
      ]);

      await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
      await page.getByRole('row', { name: `Select row ${gardenerName}` }).getByLabel('Select row').check();
      await page.getByRole('button', { name: '󱓞 Submit' }).click();

      await expect(page.getByLabel('Name', { exact: true })).toHaveValue(gardenerNameAfterOP);
      
      await navigateToAccess(page, 'Gardeners');

      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: gardenerNameAfterOP, type: "text" },
      ])

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(page.getByRole('rowgroup')).toContainText(gardenerNameAfterOP);
   });
});