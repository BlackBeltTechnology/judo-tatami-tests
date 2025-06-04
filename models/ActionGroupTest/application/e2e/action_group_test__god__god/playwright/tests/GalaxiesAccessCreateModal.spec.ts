import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { checkCheckboxPrimitiveCheckBoxHaveValue, checkPrimitiveDateHaveValue, checkPrimitiveFieldHaveValue, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveDate, fillPrimitiveField, formatNumber, navigateToAccess, navigateToAnAccessListElement, openAddAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from './utils';

test.describe('Galaxies Access Create Modal', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Missing mandatory fields trigger validation error on Galaxies Create Form', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        await navigateToAccess(page, '󰵲 Galaxies');

        await createOnAccesList(page);

        await submitOnAccesListCreate(page, page, '󰆓 Create', /.*create$/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toBeDefined();
        await expect(page.getByText('Missing required attribute.').nth(1)).toBeDefined();
        await expect(page.getByLabel('Name *')).toBeEmpty();
        await expect(page.getByLabel('Constellation *')).toBeEmpty();
    });

    test('Primitive types can be filled out on Galaxies Create Form and created view page has the previously filled data', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const magnitude0 = faker.number.int({ min: 10, max: 5000 });

        await navigateToAccess(page, '󰵲 Galaxies');
        await createOnAccesList(page);

        await fillPrimitiveField(page, 'Name *', galaxyName);
        await fillPrimitiveCheckBox(page, 'Real', true);
        await fillPrimitiveField(page, 'Constellation *', galaxyName + 'Cons');
        await fillPrimitiveCheckBox(page, 'Naked Eye', true);
        await fillPrimitiveField(page, 'Magnitude', magnitude0.toString(), false);
        await fillPrimitiveField(page, 'OriginOfName', 'Origin');
        await fillPrimitiveDate(page, 'Discovered', '11/05/2024 12:12:12');

        // Assertions
        await checkPrimitiveFieldHaveValue(page, 'Name *', galaxyName);
        await checkPrimitiveFieldHaveValue(page, 'Constellation *', galaxyName + 'Cons');
        await checkCheckboxPrimitiveCheckBoxHaveValue(page, 'Real', true);
        await checkPrimitiveFieldHaveValue(page, 'Magnitude', formatNumber(magnitude0));
        await checkCheckboxPrimitiveCheckBoxHaveValue(page, 'Naked Eye', true);
        await checkPrimitiveFieldHaveValue(page, 'OriginOfName', 'Origin');
        await checkPrimitiveDateHaveValue(page, 'Discovered', '11/05/2024 12:12:12');

        await submitOnAccesListCreate(page);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);
        await navigateToAnAccessListElement(page, page, galaxyName);

        await checkPrimitiveFieldHaveValue(page, 'Name *', galaxyName);
        await checkPrimitiveFieldHaveValue(page, 'Constellation *', galaxyName + 'Cons');
        await checkCheckboxPrimitiveCheckBoxHaveValue(page, 'Real', true);
        await checkPrimitiveFieldHaveValue(page, 'Magnitude', formatNumber(magnitude0));
        await checkCheckboxPrimitiveCheckBoxHaveValue(page, 'Naked Eye', true);
        await checkPrimitiveFieldHaveValue(page, 'Origin Of Name', 'Origin');
        await checkPrimitiveDateHaveValue(page, 'Discovered', '11/05/2024 12:12:12');
        await navigateToAccess(page, '󰵲 Galaxies');

        await page.getByRole("row", { name : galaxyName}).getByRole('gridcell').first().click();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
    });

    test('Test name of Galaxy is unique', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const galaxy1Name = galaxyName + '-2';
        const constellationName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const constellation1Name = constellationName + '2';

        await apiHelper.gotoWithWait(page);

        await navigateToAccess(page, '󰵲 Galaxies');

        await createOnAccesList(page);

        await fillPrimitiveField(page, 'Name *', galaxyName);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(constellationName);
        await fillPrimitiveField(page, 'Constellation *', constellationName);
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await submitOnAccesListCreate(page);

        await createOnAccesList(page);
        await fillPrimitiveField(page, 'Name *', galaxyName);
        await fillPrimitiveField(page, 'Constellation *', constellation1Name);
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await submitOnAccesListCreate(page, page, '󰆓 Create', /.*create$/);

        await expect(page.getByRole('paragraph')).toContainText('Identifier attribute is not unique.');

        await fillPrimitiveField(page, 'Name *', galaxy1Name);

        await submitOnAccesListCreate(page);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(page.getByRole('grid')).toContainText(galaxyName);
        await expect(page.getByRole('grid')).toContainText(galaxy1Name);
    });

    test('Default values are filled correctly on Creatures (rewarded, punished)', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        await navigateToAccess(page, '󰇧 Planet', /.*get$/);
        await page.getByRole('gridcell', { name: 'Adam' }).click();

        await checkPrimitiveFieldHaveValue(page, 'Rewarded', '0');
        await checkPrimitiveFieldHaveValue(page, 'Punished', '0');
        await checkPrimitiveFieldHaveValue(page, 'Name', 'Adam');
        await checkPrimitiveFieldHaveValue(page, 'ID *', '1');
    });
});
