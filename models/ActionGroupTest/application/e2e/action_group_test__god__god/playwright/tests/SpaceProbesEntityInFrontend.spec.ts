import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl } from '@faker-js/faker';
import { assertRows, checkPrimitiveFieldHasValue, fillPrimitiveField, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test the space probe entity on Frontend', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, probeName: string, starName: string): Promise<void> => {
          await apiHelper.gotoWithWait(page);

          await page.getByRole('button', { name: '󰴰 Space Probes' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(probeName);
          await page.getByRole('textbox', { name: 'Mass' }).click();
          await page.getByRole('textbox', { name: 'Mass' }).fill('123');
          // MUI v8 DatePicker no longer exposes a placeholder — drive it via the modeled label.
          await fillPrimitiveField(page, 'LastMissionDate', '11/11/1998');

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByLabel('Name *').click();
          await page.getByLabel('Name *').fill(starName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
          await page.waitForTimeout(300); 

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

          await page.getByRole('button', { name: '󰴰 Space Probes' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: probeName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(probeName);

          await page.getByText(probeName).click();

   };

   test('Space Probe Access Table {C, U, D}', async ({ page }) => {
          const probeName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const probeNameUpdated = probeName + '_updated';
          const starNameUpdated = starName + '_updated';
          const starName01 = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, probeName, starName);

          await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue(probeName);
          await expect(page.getByLabel('Mass')).toHaveValue('123');
          // MUI v8 DatePicker has no placeholder — read via the modeled label.
          await checkPrimitiveFieldHasValue(page, 'LastMissionDate', '11/11/1998');

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starName);

          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(probeNameUpdated);
          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill('1235');
          await fillPrimitiveField(page, 'LastMissionDate', '11/11/1999');
          await page.getByRole('button', { name: '󰆓 Update' }).click();

          await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue(probeNameUpdated);
          await expect(page.getByLabel('Mass')).toHaveValue(formatNumber(1235));
          await checkPrimitiveFieldHasValue(page, 'LastMissionDate', '11/11/1999');

          await page.getByRole('gridcell', { name: starName }).click();
          await page.getByLabel('Name *').click();
          await page.getByLabel('Name *').fill(starNameUpdated);
          await page.getByRole('button', { name: '󰆓 Update' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starNameUpdated);

          // MUI v8: row toolbar exposes both a delete and a view button under the same row;
          // disambiguate by testid suffix.
          await page.getByRole('row', { name: 'Select row' }).getByTestId(/TabularReferenceTableRowDeleteButton$/).click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starNameUpdated);

          await page.getByRole('button', { name: '󰁔 ObservedStars' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByLabel('Name *').click();
          await page.getByLabel('Name *').fill(starName01);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starName01);

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByRole('button', { name: '󰌸 Remove' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starName01);

          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: starName01, type: 'text' },
          ]);
          await page.getByRole('gridcell', { name: starName01 }).click();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.waitForTimeout(200);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starName01);

          await page.getByRole('button', { name: '󰌸 Clear' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starName01);

          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: starName01, type: 'text' },
          ]);
          await page.getByRole('gridcell', { name: starName01 }).click();
          await page.getByRole('button', { name: '󱫄 Add' }).click();

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('Delete').click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starName01);

    });

});
