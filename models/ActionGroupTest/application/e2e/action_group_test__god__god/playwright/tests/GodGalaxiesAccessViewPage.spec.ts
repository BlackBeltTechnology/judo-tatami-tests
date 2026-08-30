import { test, expect, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import { ViewGalaxyTable, ViewGalaxyView } from '../helpers/visualElementIds/VisualElementIds';
import { assertRows, checkCheckboxPrimitiveCheckBoxHasValue, checkPrimitiveFieldHasValue, checkSingleRelationElementHasValue, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, navigateToAnAccessListElement, openAddAndApplyFilters, openClearAndApplyFilters, openCollectionRelationElementCreate, submitCollectioRelationElementCreate, submitOnAccesListCreate, TEST_DATA_PREFIX, updateAccessViewPage } from '../helpers/utils';

test.describe('Galaxies Access View Page', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
        await apiHelper.gotoWithWait(page);
        await navigateToAccess(page, '󰵲 Galaxies');
        await createOnAccesList(page);
        await fillPrimitiveField(page, "Name *", galaxyName);
        await fillPrimitiveCheckBox(page, "Real", true);
        await fillPrimitiveField(page, "Constellation *", 'Aries');
        await fillPrimitiveField(page, "OriginOfName", 'Origin...');
        await fillPrimitiveCheckBox(page, "Naked Eye", true);
        await fillPrimitiveField(page, "Magnitude", '2.34', true);
        await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
        await fillSingleRelationElement(page, page, 'Astronomer', 'Jocelyn Bell Burnell');
        await submitOnAccesListCreate(page);
    };

    test('Relation types are present on Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const mass0 = faker.number.int({min: 1000, max: 1000000})
        await prepareTest(page, galaxyName);

        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page, ViewGalaxyTable.table.table._id)).toHaveCount(1);

        await navigateToAnAccessListElement(page, page, galaxyName);

        await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('Jocelyn Bell Burnell');

        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Dark Matter').click();
        await page.getByLabel('Mass').fill(mass0.toString());
        await page.getByLabel('ShortNote').click();
        await page.getByLabel('ShortNote').fill('dark');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

        await expect(tableHelper.getRows(page, ViewGalaxyTable.table.table._id)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Contain', value: formatNumber(mass0) }],
        ]);

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await checkPrimitiveFieldHasValue(page, "Name *", galaxyName);
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Real", true);
        await checkPrimitiveFieldHasValue(page, "Constellation *", 'Aries');
        await checkPrimitiveFieldHasValue(page, "Origin Of Name", 'Origin...');
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Naked Eye", true);
        await checkPrimitiveFieldHasValue(page, "Magnitude", '2.34');
        await checkPrimitiveFieldHasValue(page, "Discovered", '11/05/2024 12:12:12');
        await checkSingleRelationElementHasValue(page, 'Astronomer', 'Jocelyn Bell Burnell');

        await navigateToAccess(page, '󰵲 Galaxies');
        await openClearAndApplyFilters(page, apiHelper, 1);

        await page.getByRole('button', { name: '󰗣 Matters' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: mass0.toString(), type: 'numeric' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'mass', textOperation: 'Have', value: formatNumber(mass0) }],
        ]);
    });


    test('Removing required primitive value in edit mode not cause validation error in nested validation', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starsTable = byTestId(page, testIds.table(ViewGalaxyView.view.group.group.stars._id));
        await navigateToAccess(page, '󰵲 Galaxies');
        await prepareTest(page, galaxyName);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: galaxyName }).click();

        await fillPrimitiveField(page, "Name *", '');
        await fillPrimitiveField(page, "Constellation  *", '');

        await openCollectionRelationElementCreate(page, starsTable);
        await submitCollectioRelationElementCreate(page, starsTable);

        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await fillPrimitiveField(page.getByRole('dialog'), "Name", 'A');
        await page.waitForTimeout(200);
        await submitCollectioRelationElementCreate(page, starsTable);
        await page.waitForTimeout(200);
        await updateAccessViewPage(page, '󰆓 Update', /.*update/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
    });

    test.skip('The table action are not available when the view is in edit mode (composition aggregations)', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, galaxyName);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: galaxyName }), /.*get$/);
        
        await createOnAccesList(page);
        await fillPrimitiveField(page.getByRole('dialog'), "Name", starName);
        await submitOnAccesListCreate(page);

        await fillPrimitiveField(page, "Name", galaxyName + '_Diff');
        await fillPrimitiveField(page, "Constellation", 'Aries_Diff');
        await page.waitForTimeout(200);

        await expect(page.getByRole('row', { name: 'Select row ' + starName }).getByRole('button')).toBeDisabled();
        await expect(page.getByRole('button', { name: '󱪝 Create' })).toBeDisabled();
        await expect(page.getByRole('button', { name: '󱀮 Export' })).toBeDisabled();
        await expect(page.getByRole('button', { name: '󰈲 Filter' })).toBeEnabled();

        await updateAccessViewPage(page);

        await expect(page.getByRole('row', { name: 'Select row ' + starName }).getByRole('button')).toBeEnabled();
        await expect(page.getByRole('button', { name: '󱪝 Create' })).toBeEnabled();
        await expect(page.getByRole('button', { name: '󱀮 Export' })).toBeEnabled();
        await expect(page.getByRole('button', { name: '󰈲 Filter' })).toBeEnabled();
        
    });

});
