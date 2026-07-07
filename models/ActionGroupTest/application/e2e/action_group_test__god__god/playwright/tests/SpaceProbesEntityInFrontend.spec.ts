import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl } from '@faker-js/faker';
import { assertRows, checkPrimitiveFieldHasValue, fillPrimitiveField, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import {
    EntitiesOnFrontendSpaceProbeSpaceProbe_Form,
    EntitiesOnFrontendSpaceProbeSpaceProbe_Table,
    EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit,
    StarForm,
    StarTable,
    StarView,
} from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const SP_F = EntitiesOnFrontendSpaceProbeSpaceProbe_Form.spaceProbe_Form;
const SP_F_ACTIONS = EntitiesOnFrontendSpaceProbeSpaceProbe_Form.actions;
const SP_T = EntitiesOnFrontendSpaceProbeSpaceProbe_Table.spaceProbe_Table.spaceProbe_Table;
const SP_V = EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit.spaceProbe_View_Edit;
const SP_V_ACTIONS = EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit.actions;
const STAR_F = StarForm.form;
const STAR_F_ACTIONS = StarForm.actions;
const STAR_T = StarTable.table.table;
const STAR_T_ACTIONS = StarTable.actions;
const STAR_V_ACTIONS = StarView.actions;

test.describe('Test the space probe entity on Frontend', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, probeName: string, starName: string): Promise<void> => {
          await apiHelper.gotoWithWait(page);

          await page.getByRole('button', { name: '󰴰 Space Probes' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(SP_T.toolbarActions.create.id), /.*template$/);
          await page.getByTestId(SP_F.attributes.name.id).locator('input').click();
          await page.getByTestId(SP_F.attributes.name.id).locator('input').fill(probeName);
          await page.waitForTimeout(800); // F16
          await page.getByTestId(SP_F.attributes.mass.id).locator('input').click();
          await page.getByTestId(SP_F.attributes.mass.id).locator('input').fill('123');
          await page.waitForTimeout(800); // F16
          // MUI v8 DatePicker no longer exposes a placeholder — drive it via the modeled label.
          await fillPrimitiveField(page, 'LastMissionDate', '11/11/1998');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(SP_F.relations.observedStarsComposition.toolbarActions.create.id), /.*template$/);
          const _spStarName = page.getByTestId(StarForm.form.name.id).locator('input');
          await _spStarName.click();
          await _spStarName.fill(starName);
          await page.waitForTimeout(800); // F16
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
          await page.waitForTimeout(300); 

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(SP_F_ACTIONS.create.id), /.*create$/);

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

          await expect(page.getByTestId(SP_V.attributes.name.id).locator('input')).toHaveValue(probeName);
          await expect(page.getByTestId(SP_V.attributes.mass.id).locator('input')).toHaveValue('123');
          // MUI v8 DatePicker has no placeholder — read via the modeled label.
          await checkPrimitiveFieldHasValue(page, 'LastMissionDate', '11/11/1998');

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starName);

          await page.getByTestId(SP_V.attributes.name.id).locator('input').click();
          await page.getByTestId(SP_V.attributes.name.id).locator('input').fill(probeNameUpdated);
          await page.waitForTimeout(800); // F16
          await page.getByTestId(SP_V.attributes.mass.id).locator('input').click();
          await page.getByTestId(SP_V.attributes.mass.id).locator('input').fill('1235');
          await page.waitForTimeout(800); // F16
          await fillPrimitiveField(page, 'LastMissionDate', '11/11/1999');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await page.getByTestId(SP_V_ACTIONS.update.id).click();

          await expect(page.getByTestId(SP_V.attributes.name.id).locator('input')).toHaveValue(probeNameUpdated);
          await expect(page.getByTestId(SP_V.attributes.mass.id).locator('input')).toHaveValue(formatNumber(1235));
          await checkPrimitiveFieldHasValue(page, 'LastMissionDate', '11/11/1999');

          await page.getByRole('gridcell', { name: starName }).click();
          const _editStarName = page.getByTestId(StarView.view.name.id).locator('input');
          await _editStarName.click();
          await _editStarName.fill(starNameUpdated);
          await page.waitForTimeout(800); // F16
          await page.getByRole('button', { name: '󰆓 Update' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starNameUpdated);

          // MUI v8: row toolbar exposes both a delete and a view button under the same row;
          // disambiguate by testid suffix.
          // F11 regex variant: react-template now emits `${scalar}-<rowUUID>`, so match by prefix `-` instead of end-of-string `$`.
          await page.getByRole('row', { name: 'Select row' }).getByTestId(/TabularReferenceTableRowDeleteButton-/).click();
          await page.getByRole('button', { name: 'Yes' }).click(); // F2

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(SP_V_ACTIONS.update.id), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starNameUpdated);

          await page.getByTestId(SP_V.relations.observedStars.id).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(StarTable.table.table.toolbarActions.create.id), /.*template$/);
          const _newStarName = page.getByTestId(StarForm.form.name.id).locator('input');
          await _newStarName.click();
          await _newStarName.fill(starName01);
          await page.waitForTimeout(800); // F16
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(StarForm.actions.create.id), /.*create$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starName01);

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11 prefix-match for per-row-suffixed row action (portal-scoped, .first()).
          await page.locator(`[data-testid^="${StarTable.table.table.rowActions.remove.id}-"]`).first().click();

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starName01);

          await page.getByTestId(StarTable.table.table.toolbarActions.add.id).click();
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: starName01, type: 'text' },
          ]);
          await page.getByRole('gridcell', { name: starName01 }).click();
          await page.getByTestId(StarTable.actions.add.id).click();
          await page.waitForTimeout(200);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(starName01);

          await page.getByTestId(StarTable.table.table.toolbarActions.clear.id).click();

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starName01);

          await page.getByTestId(StarTable.table.table.toolbarActions.add.id).click();
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: starName01, type: 'text' },
          ]);
          await page.getByRole('gridcell', { name: starName01 }).click();
          await page.getByTestId(StarTable.actions.add.id).click();

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11 prefix-match for per-row-suffixed row action.
          await page.locator(`[data-testid^="${StarTable.table.table.rowActions.delete.id}-"]`).first().click();
          await page.getByRole('button', { name: 'Yes' }).click(); // F2

          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await expect(page.getByRole('grid')).not.toContainText(starName01);

    });

});
