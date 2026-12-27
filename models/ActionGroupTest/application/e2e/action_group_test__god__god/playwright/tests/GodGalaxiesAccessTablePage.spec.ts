import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRowContent, assertRows, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, openFilter, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';
import { faker } from '@faker-js/faker';

test.describe('The Galaxies Access Table Page loads, filters, and sorts data', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, magnitude?: number, constellation = 'Aries'): Promise<void> => {
        await navigateToAccess(page, '󰵲 Galaxies');
        await createOnAccesList(page);
        
        await fillPrimitiveField(page, "Name *", galaxyName);
        await fillPrimitiveCheckBox(page, "Real", true);
        await fillPrimitiveCheckBox(page, "Real", false);
        await fillPrimitiveField(page, "Constellation *", constellation);
        await fillPrimitiveField(page, "OriginOfName", 'Origin...');
        await fillPrimitiveCheckBox(page, "Naked Eye", true);
        await fillPrimitiveCheckBox(page, "Naked Eye", false);
        if (magnitude){
            await fillPrimitiveField(page, "Magnitude", magnitude.toString(), true, false);
        }
        await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
        await submitOnAccesListCreate(page);
        await page.waitForTimeout(200);
};

    test('Loads data on Access Table', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        await prepareTest(page, galaxyName);

    
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);
        
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText(galaxyName);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Aries');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "real").locator('> div span')).toHaveClass('mdi mdi-close-circle JUDO-mdi-icon false');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "nakedEye").locator('> div span')).toHaveClass('mdi mdi-close-circle JUDO-mdi-icon false');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "darkMatter")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "intergalacticDust")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "interstellarMedium")).toBeEmpty();
        // await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "discovered")).toBeEmpty(); // if a table has many columns the last ones not rendered.
    });
    
    test('A collapsed always-shown filter stays applied on Galaxies Access Table Page', async ({ page }) => {
        const prefix = TEST_DATA_PREFIX + faker.string.alpha(10);
        const constellationFilter = page.getByRole('textbox', { name: 'Constellation' });

        await apiHelper.gotoWithWait(page);
        await prepareTest(page, prefix + '#A', undefined, prefix + '-Lyra');
        await prepareTest(page, prefix + '#B', undefined, prefix + '-Orion');

        // Name, Naked Eye and Magnitude fill the first row, so Constellation starts collapsed
        await expect(page.getByRole('textbox', { name: 'Name' })).toBeVisible();
        await expect(constellationFilter).toBeHidden();

        await page.getByRole('button', { name: 'Expand filters' }).click();
        await apiHelper.triggerAndWaitWithAction(page, constellationFilter.fill(prefix + '-Lyra'), /.*list$/);
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'name')).toHaveText(prefix + '#A');

        await page.getByRole('button', { name: 'Collapse filters' }).click();
        await expect(constellationFilter).toBeHidden();
        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await page.getByRole('button', { name: 'Expand filters' }).click();
        await expect(constellationFilter).toHaveValue(prefix + '-Lyra');
        await apiHelper.triggerAndWaitWithAction(page, constellationFilter.fill(prefix), /.*list$/);
        await expect(tableHelper.getRows(page)).toHaveCount(2);
    });

    test('String filters (eq, neq, like, matches) on Galaxies Access Table Page', async ({ page }) => {
        // create galaxies for test
        const prefix = TEST_DATA_PREFIX + faker.string.alpha(10);
        
        const galaxyNameA = prefix + "#A";
        const galaxyNameAA = prefix + "#AA";
        const galaxyNameAAA = prefix + "#AAA";
        const galaxyNameB = prefix + "#B";
        const galaxyNameC = prefix + "#C";
        const galaxyNameD = prefix + "#D";
        const galaxyNameE = prefix + "#E";
        const galaxyNameF = prefix + "#F";
        const galaxyNameG = prefix + "#G";
        
        await apiHelper.gotoWithWait(page);

        await prepareTest(page, galaxyNameA);
        await prepareTest(page, galaxyNameAA);
        await prepareTest(page, galaxyNameAAA);
        await prepareTest(page, galaxyNameB);
        await prepareTest(page, galaxyNameC);
        await prepareTest(page, galaxyNameD);
        await prepareTest(page, galaxyNameE);
        await prepareTest(page, galaxyNameF);
        await prepareTest(page, galaxyNameG);

        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: "#A", type: 'text', operationNth: 1, valueNth: 1 } ,
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAAA }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: galaxyNameA, type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Not equal', value: galaxyNameA, type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(8);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: galaxyNameA + '$', type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: prefix + '#A{1,3}$', type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAAA }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: prefix + '#A{1,2}$', type: 'text', operationNth: 1, valueNth: 1 },
        ])

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAA }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Less than', value: galaxyNameC, type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(4);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAAA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Greater than', value: galaxyNameC, type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(4);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameF }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameG }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Less or equal', value: galaxyNameC, type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(5);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameAAA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text' },
            { attributeName: 'Name', startOption: 'Like', option: 'Greater or equal', value: galaxyNameC, type: 'text', operationNth: 1, valueNth: 1 },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(5);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameF }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameG }],
        ]);
    });

    test('Number filters (eq, lt, gt, le, ge) on Galaxies Access Table Page', async ({ page }) => {

        // create galaxies for test
        const prefix = TEST_DATA_PREFIX + faker.string.alpha(10);

        const galaxyNameA = prefix + "#A";
        const galaxyNameB = prefix + "#B";
        const galaxyNameC = prefix + "#C";
        const galaxyNameD = prefix + "#D";
        const galaxyNameE = prefix + "#E";
        const galaxyNameF = prefix + "#F";
        
        await apiHelper.gotoWithWait(page);

        await prepareTest(page, galaxyNameA, -5);
        await prepareTest(page, galaxyNameB, -2);
        await prepareTest(page, galaxyNameC, 4.1);
        await prepareTest(page, galaxyNameD, 5);
        await prepareTest(page, galaxyNameE, 6.5);
        await prepareTest(page, galaxyNameF);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Equal', value: '4.1', type: 'numeric'},
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Not equal', value: '4.1', type: 'numeric'},
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(4);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }, { cellName: 'magnitude', textOperation: 'Have', value: '-5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }, { cellName: 'magnitude', textOperation: 'Have', value: '-2' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }, { cellName: 'magnitude', textOperation: 'Have', value: '5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }, { cellName: 'magnitude', textOperation: 'Have', value: '6.5' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Less than', value: '4.1', type: 'numeric' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }, { cellName: 'magnitude', textOperation: 'Have', value: '-5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }, { cellName: 'magnitude', textOperation: 'Have', value: '-2' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Less or equal', value: '4.1', type: 'numeric' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }, { cellName: 'magnitude', textOperation: 'Have', value: '-5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }, { cellName: 'magnitude', textOperation: 'Have', value: '-2' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }],
            
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
        ]);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Greater than', value: '4.1', type: 'numeric' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }, { cellName: 'magnitude', textOperation: 'Have', value: '5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }, { cellName: 'magnitude', textOperation: 'Have', value: '6.5' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Is not empty', value: '', type: 'boolean' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(5);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }, { cellName: 'magnitude', textOperation: 'Have', value: '-5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }, { cellName: 'magnitude', textOperation: 'Have', value: '-2' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }, { cellName: 'magnitude', textOperation: 'Have', value: '5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }, { cellName: 'magnitude', textOperation: 'Have', value: '6.5' }],
            
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
            { attributeName: 'Magnitude', startOption: 'Equal', option: 'Is empty', value: '', type: 'boolean' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameF }],
        ]);

    });

    test('Sort on Galaxies Access Table Page', async ({ page }) => {
        // create galaxies for test
        const prefix = TEST_DATA_PREFIX + faker.string.alpha(10);

        const galaxyNameA = prefix + "#A";
        const galaxyNameB = prefix + "#B";
        const galaxyNameC = prefix + "#C";
        const galaxyNameD = prefix + "#D";
        const galaxyNameE = prefix + "#E";
        const galaxyNameF = prefix + "#F";
        
        await apiHelper.gotoWithWait(page);

        await prepareTest(page, galaxyNameA);
        await prepareTest(page, galaxyNameB);
        await prepareTest(page, galaxyNameC, 3);
        await prepareTest(page, galaxyNameD, 2);
        await prepareTest(page, galaxyNameE, 1);
        await prepareTest(page, galaxyNameF);

        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: prefix, type: 'text'},
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameA }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameB }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }],
        ]);

        await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'Name' }));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameF }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }],
        ]);

        await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'Magnitude' }));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameE }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameD }],
            [{ cellName: 'name', textOperation: 'Contain', value: galaxyNameC }],
        ]);
    });
});
