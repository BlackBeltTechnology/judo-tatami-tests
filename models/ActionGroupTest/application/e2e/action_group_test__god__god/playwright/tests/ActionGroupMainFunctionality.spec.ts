import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, checkCheckboxPrimitiveCheckBoxHasValue, checkPrimitiveFieldHasValue, checkSingleRelationElementHasValue, createOnAccesList, submitOnAccesListCreate, navigateToAccess, navigateToAnAccessListElement, unsetSingleRelationElement, checkEmptySingleRelationElement, createSingleRelationElement, updateAccessViewPage, attachOnSingelRelationElement, navigateToSingleRelation, deleteSingleRelationElement, backNavigation, openSingleRelationSelector, callOperationWithInput, submitOperationCall, selectRowsOnTable, bulkRemoveOnTable, selecAllRowsOnTable, bulkDeleteOnTable, navigateToCollectionRelationButton, createCollectionRelationElement, openCollectionRelationElementCreate, submitCollectioRelationElementCreate, acceptChangesOnDialogElement } from '../helpers/utils';
test.describe('Test the main functions on ActionGroupTest', () => {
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
          await fillSingleRelationElement(page, page, 'Astronomer', 'Max Tegmark');

          await submitOnAccesListCreate(page);
     };

     test('Filter the created TestGalaxy (Access Table page : Filter)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Have', value: galaxyName }],
          ]);

          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Check the created TestGalaxy attributes and relations (Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await navigateToAnAccessListElement(page, page, galaxyName);

          await checkPrimitiveFieldHasValue(page, 'Constellation *', 'Aries');
          await checkPrimitiveFieldHasValue(page, 'Magnitude', '2.34');
          await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Naked Eye', true);
          await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Real', true);
          await checkPrimitiveFieldHasValue(page, 'Origin Of Name', 'Origin...');
          await checkPrimitiveFieldHasValue(page, 'Discovered', '11/05/2024 12:12:12');
          await checkSingleRelationElementHasValue(page, 'Astronomer', 'Max Tegmark');

          await navigateToAccess(page, '󰵲 Galaxies');
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Modify the created TestGalaxy (Access View page : Update)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          
          await prepareTest(page, galaxyName);

          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);
          await navigateToAnAccessListElement(page, page, galaxyName);

          await fillPrimitiveField(page, "Name *", galaxyName + '1');
          await fillPrimitiveCheckBox(page, "Real", false);
          await fillPrimitiveField(page, "Constellation *", 'Aries1');
          await fillPrimitiveField(page, "Origin Of Name", 'Origin of');
          await fillPrimitiveCheckBox(page, "Naked Eye", false);
          await fillPrimitiveField(page, "Magnitude", '');
          await fillPrimitiveField(page, "Discovered", '11/04/2024 11:11:11');

          await updateAccessViewPage(page);

          await checkPrimitiveFieldHasValue(page, 'Constellation *', 'Aries1');
          await checkPrimitiveFieldHasValue(page, 'Magnitude', '');
          await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Real', false);
          await checkPrimitiveFieldHasValue(page, 'Origin Of Name', 'Origin of');
          await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Naked Eye', false);
          await checkPrimitiveFieldHasValue(page, 'Magnitude', '');
          await checkPrimitiveFieldHasValue(page, 'Discovered', '11/04/2024 11:11:11');
          await checkSingleRelationElementHasValue(page, 'Astronomer', 'Max Tegmark');

          await navigateToAccess(page, '󰵲 Galaxies');
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Astronomer (Single Aggregation Association actions on Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const astro = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);
          const astroUpdate = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);

          await prepareTest(page, galaxyName);
          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);
          await navigateToAnAccessListElement(page, page, galaxyName);

          await checkSingleRelationElementHasValue(page, 'Astronomer', 'Max Tegmark');

          await unsetSingleRelationElement(page, page, 'Astronomer', true);

          await checkEmptySingleRelationElement(page, 'Astronomer');

          await createSingleRelationElement(page, page, 'Astronomer', 
               [{type: 'string', name: /^Name\s\*$/, value: astro}],
               true
          );
          await checkSingleRelationElementHasValue(page, 'Astronomer', astro);

          await unsetSingleRelationElement(page, page, 'Astronomer', true);
          await checkEmptySingleRelationElement(page, 'Astronomer');

          await attachOnSingelRelationElement(page, page, 'Astronomer', 'Name', astro, true);
          await checkSingleRelationElementHasValue(page, 'Astronomer', astro);

          await unsetSingleRelationElement(page, page, 'Astronomer', true);
          await checkEmptySingleRelationElement(page, 'Astronomer');

          await attachOnSingelRelationElement(page, page, 'Astronomer', 'Name', astro, true);
          await checkSingleRelationElementHasValue(page, 'Astronomer', astro);

          await navigateToSingleRelation(page, page, 'Astronomer');

          await fillPrimitiveField(page, 'Name *', astroUpdate);
          await updateAccessViewPage(page);
          await checkPrimitiveFieldHasValue(page, 'Name *', astroUpdate);
          await backNavigation(page);

          await deleteSingleRelationElement(page, page, 'Astronomer', true);
          await checkEmptySingleRelationElement(page, 'Astronomer');

          await navigateToAccess(page, '󰵲 Galaxies');
          await openClearAndApplyFilters(page, apiHelper, 1);

     });

     test('Astronomer overwrite create (Single Aggregation Association on Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const astro = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);
          const astro2 = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);

          await prepareTest(page, galaxyName);
          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await navigateToAnAccessListElement(page, page, galaxyName);
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).not.toBeEmpty();

          await unsetSingleRelationElement(page, page, 'Astronomer', true);
          await checkEmptySingleRelationElement(page, 'Astronomer');

          await createSingleRelationElement(page, page, 'Astronomer', 
               [{type: 'string', name: /^Name\s\*$/, value: astro}],
               true
          );
          await checkSingleRelationElementHasValue(page, 'Astronomer', astro);

          await openSingleRelationSelector(page, page, 'Astronomer', true);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

          await fillPrimitiveField(page.getByRole('dialog'), "Name *", astro2);
          await fillPrimitiveField(page.getByRole('dialog'), "Born", '11/11/2024');

          await page.getByRole('button', { name: '󰆓 Create' }).click();
          await updateAccessViewPage(page);

          await navigateToSingleRelation(page, page, 'Astronomer');
          await checkPrimitiveFieldHasValue(page, "Name *", astro2);
          await checkPrimitiveFieldHasValue(page, "Born", '11/11/2024');

          await backNavigation(page);
          await checkSingleRelationElementHasValue(page, 'Astronomer', astro2);

          await deleteSingleRelationElement(page, page, 'Astronomer', true);
          await checkEmptySingleRelationElement(page, 'Astronomer');
     });


     test('Create Matter operations (Operation with unmapped transfer object input)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const mass_0 = faker.number.int({min: 1000, max: 1000000})
          await prepareTest(page, galaxyName);

          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await navigateToAnAccessListElement(page, page, galaxyName);

          await callOperationWithInput(page, page, '󰅂 Create Dark Matter', '󰵲 Create Matter 󰅀');
          await fillPrimitiveField(page, 'Mass', mass_0.toString(), false, false);
          await fillPrimitiveField(page, 'ShortNote', 'dark');
          await submitOperationCall(page);
          await checkPrimitiveFieldHasValue(page, 'Dark Matter', formatNumber(mass_0));

          await callOperationWithInput(page, page, '󰅂 Create Intergalactic Dust', '󰵲 Create Matter 󰅀');
          await fillPrimitiveField(page, 'Mass', mass_0.toString(), false, false);
          await fillPrimitiveField(page, 'ShortNote', 'interGal');
          await submitOperationCall(page);
          await checkPrimitiveFieldHasValue(page, 'Intergalactic Dust', formatNumber(mass_0));

          await callOperationWithInput(page, page, '󰅂 Create Interstellar Medium', '󰵲 Create Matter 󰅀');
          await fillPrimitiveField(page, 'Mass', mass_0.toString(), false, false);
          await fillPrimitiveField(page, 'ShortNote', 'interStel');
          await submitOperationCall(page);
          await checkPrimitiveFieldHasValue(page, 'Interstellar Medium', formatNumber(mass_0));

          await navigateToCollectionRelationButton(page, page, '󰗣 Matter');
          await backNavigation(page);

          await navigateToCollectionRelationButton(page, page, '󰗣 Matter');

          await selectRowsOnTable(page, page, ['interstellarMedium']);
          await bulkRemoveOnTable(page);

          await backNavigation(page);

          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await navigateToCollectionRelationButton(page, page, '󰗣 Matter');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: mass_0.toString(), type: 'numeric' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(2);
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'mass')).toHaveText(formatNumber(mass_0));

          await selecAllRowsOnTable(page);
          await bulkDeleteOnTable(page);

          await navigateToAccess(page, '󰵲 Galaxies');
          await navigateToAnAccessListElement(page, page, galaxyName);

          await expect(page.getByLabel('Dark Matter')).toBeEmpty();
          await expect(page.getByLabel('Intergalactic Dust')).toBeEmpty();
          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await navigateToAccess(page, '󰵲 Galaxies');
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Create Star, create Planet (Collection Aggregation Composition)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);

          let starsTable = page.locator('[data-table-name="stars"]');
          let planetsTable = page.locator('[data-table-name="planets"]');

          await prepareTest(page, galaxyName);
          await navigateToAccess(page, '󰵲 Galaxies');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await navigateToAnAccessListElement(page, page, galaxyName);

          await createCollectionRelationElement(page, starsTable, [{type: 'string', name: 'Name', value: starName}]);
          await updateAccessViewPage(page);
          
          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);
          await page.getByText(starName).click();
          await openCollectionRelationElementCreate(page, planetsTable);

          await page.getByRole('textbox').fill(planetName);
          await submitCollectioRelationElementCreate(page, planetsTable);
          await acceptChangesOnDialogElement(page);

          await updateAccessViewPage(page);
          await page.getByRole('gridcell', { name: starName }).click();

          await expect(tableHelper.getRows(page).nth(1)).toHaveCount(1);
          await expect(planetsTable.getByRole('gridcell').nth(1)).toContainText(planetName);

          await backNavigation(page, '󰁍 Back', {checkNetwork: false});
          await navigateToAccess(page, '󰵲 Galaxies');
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

});
