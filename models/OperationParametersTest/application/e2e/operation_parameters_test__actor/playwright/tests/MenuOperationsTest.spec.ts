import test, { expect } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { openAddAndApplyFilters } from "../helpers/utils";
import { TableHelper } from "../helpers/TableHelper";

test.describe('Testing static operations called from menu', () => {
   const apiHelper: ApiHelper = new ApiHelper();
   const tableHelper: TableHelper = new TableHelper();
   const equals: string = "Equals";
   const like: string = "Like";

   test.skip('Operation without input and output', async ({ page }) => {
      const gardenerName: string = "Random Gardener";

      await page.goto('');
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰳒 Create random gardener' }), /.*createRandomGardener$/);
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Gardeners' }), /.*list$/);

      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: gardenerName, type: 'text' },
      ]);

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(page.getByRole('rowgroup')).toContainText(gardenerName);
   }); 

   test.skip('Operation with mappede output and without input', async ({ page }) => {
      const flowerType: string = "Rose";
      const flowerColour: string = "white static op";

      await page.goto('');
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰉊 Create random flower' }), /.*get$/);
      await expect(page.getByLabel('Type')).toHaveValue(flowerType);
      await expect(page.getByLabel('Colour')).toHaveValue(flowerColour);

      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Flowers' }), /.*list$/);
      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'type', startOption: equals, option: equals, value: flowerType, type: "enum" },
        { attributeName: 'colour', startOption: like, option: like, value: flowerColour, type: "text" },
      ]);
      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(page.getByRole('rowgroup')).toContainText(flowerType);
      await expect(page.getByRole('rowgroup')).toContainText(flowerColour);
   });

   test.skip('Operation with unmapped input and mapped output', async ({ page }) => {
      const address: string = "10 Random road, New York";

      await page.goto('');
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

   test.skip('Operation with mapped input and mapped output', async ({ page }) => {
      const defaultName: string = "John";
      const nameAfterperation: string = defaultName + " Static Op";

      await page.goto('');
      await page.getByRole('button', { name: '󱨟 Create static gardener' }).click();
      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: defaultName, type: "text" },
      ]);
      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await page.getByRole('row', { name: 'Select row John 󰗠' }).getByLabel('Select row').check();
      await page.getByRole('button', { name: '󱓞 Submit' }).click();
      await expect(page.getByLabel('Name', { exact: true })).toHaveValue(nameAfterperation);
      
      await page.getByRole('button', { name: 'Gardeners' }).click();
      openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: like, option: like, value: nameAfterperation, type: "text" },
      ])
      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(page.getByRole('rowgroup')).toContainText('John Static Op');
   });
});