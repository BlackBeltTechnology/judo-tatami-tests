import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { checkPrimitiveFieldHasValue, checkSingleRelationElementHasValue, clearPrimitiveField, createOnAccesList, createSingleRelationElement, fillPrimitiveCheckBox, fillPrimitiveField, navigateToAccess, navigateToAnAccessListElement, navigateToSingleRelation, openAddAndApplyFilters, openSingleRelationElementCreate, submitOnAccesListCreate, submitSingleRelationElementCreate, TEST_DATA_PREFIX, updateAccessViewPage } from '../helpers/utils';
import { faker } from '@faker-js/faker';


test.describe('Single Aggregation Relation View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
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
            await submitOnAccesListCreate(page);
    };

    test('Editing primitive values update the values on the screen after saving them', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const astronomerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const astronomerEditName = TEST_DATA_PREFIX + faker.string.alpha(10) + "_Edited";

        await prepareTest(page, galaxyName);
        
        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);
        await navigateToAnAccessListElement(page, page, galaxyName);

        // create Astronomer
        await createSingleRelationElement(page, page, 'Astronomer', 
               [{
                type: 'string', name: /^Name\s\*$/, value: astronomerName},
                {type: 'date', name: /^Born$/, value: '01/22/2025'}
               ],
               true
        );
        await checkSingleRelationElementHasValue(page, 'Astronomer', astronomerName);

        await navigateToSingleRelation(page, page, 'Astronomer');
        await fillPrimitiveField(page, "Name *", astronomerEditName);
        await fillPrimitiveField(page, "Born", '01/22/1995');
        await updateAccessViewPage(page);

        await checkPrimitiveFieldHasValue(page, "Name *", astronomerEditName);
        await checkPrimitiveFieldHasValue(page, "Born", '01/22/1995');

        await fillPrimitiveField(page, "Name *", astronomerName);
        await clearPrimitiveField(page, "Born", 'MM/DD/YYYY');
        await updateAccessViewPage(page);

        await checkPrimitiveFieldHasValue(page, "Name *", astronomerName);
        await checkPrimitiveFieldHasValue(page, "Born", '');

    });

    test('Validate Single Association Aggregation (missing attributes)', async ({ page }) => {
        
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', {name: '󰵲 Galaxies'}).click();

        await createOnAccesList(page);
        await fillPrimitiveField(page, "Name *", galaxyName);
        await fillPrimitiveField(page, "Constellation *", galaxyName + '-Cons');
        await fillPrimitiveField(page, "Magnitude", '3.2', true);

        await submitOnAccesListCreate(page);
        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);
        await navigateToAnAccessListElement(page, page, galaxyName);

        await openSingleRelationElementCreate(page, page, 'Astronomer');
        await submitSingleRelationElementCreate(page, page);
        await expect(page.getByText('Missing required attribute.')).toBeVisible();
    });
});
