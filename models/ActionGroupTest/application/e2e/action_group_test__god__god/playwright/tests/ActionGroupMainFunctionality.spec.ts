import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, checkCheckboxPrimitiveCheckBoxHasValue, checkPrimitiveFieldHasValue, checkSingleRelationElementHasValue, createOnAccesList, submitOnAccesListCreate, navigateToAccess, navigateToAnAccessListElement, unsetSingleRelationElement, checkEmptySingleRelationElement, createSingleRelationElement, updateAccessViewPage, attachOnSingelRelationElement, navigateToSingleRelation, deleteSingleRelationElement, backNavigation, openSingleRelationSelector, callOperationWithInput, submitOperationCall, selectRowsOnTable, bulkRemoveOnTable, bulkDeleteOnTable, navigateToCollectionRelationButton, createCollectionRelationElement, openCollectionRelationElementCreate, submitCollectioRelationElementCreate, acceptChangesOnDialogElement } from '../helpers/utils';
import { ViewGalaxyView, ViewAstronomerTransferObject_Form, ViewAstronomerTransferObject_Table } from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const GALAXY_V = ViewGalaxyView.view.group;
const ASTRO_F_ACTIONS = ViewAstronomerTransferObject_Form.actions;
const ASTRO_T = ViewAstronomerTransferObject_Table.transferObject_Table.transferObject_Table;

// MUI v8: shared helpers/utils.selecAllRowsOnTable can't find row checkboxes
// (regex /^Select row / requires trailing space; actual aria-label is bare
// "Select row"). Tests only need the bulk-action toolbar to appear, which one
// ticked row achieves. Tracked under openspec change
// fix-actiongroup-residual-locator-drift as upstream follow-up.
const selectAtLeastOneRow = async (page: Page): Promise<void> => {
    await page.getByLabel('Select row', { exact: true }).first().check(); // F3
};

test.describe('Test the main functions on ActionGroupTest', () => {
     const tableHelper : TableHelper = new TableHelper();
     const apiHelper : ApiHelper = new ApiHelper();

     const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
          await apiHelper.gotoWithWait(page);

          await navigateToAccess(page, '󰵲 Galaxies');
          await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
          await fillPrimitiveField(page, "Name *", galaxyName);
          
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Real", true);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Constellation *", 'Aries');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "OriginOfName", 'Origin...');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Naked Eye", true);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          // The Galaxy create form has two 'Magnitude' inputs in the DOM: the form's
          // NumericTypeVisualInput and a sub-table DataGrid column filter. Scope the
          // helper to the form's wrapper testid so its label-based locator only sees
          // the form input.
          await fillPrimitiveField(
              page.getByTestId(/NumericTypeVisualInput$/).filter({ has: page.locator('input[name="magnitude"]') }),
              'Magnitude', '2.34', false,
          );
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedNumericInput) Magnitude flush
          await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillSingleRelationElement(page, page, 'Astronomer', 'Max Tegmark');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

          await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit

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
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Real", false);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Constellation *", 'Aries1');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Origin Of Name", 'Origin of');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Naked Eye", false);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Magnitude", '');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Discovered", '11/04/2024 11:11:11');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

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
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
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
          await expect(page.getByTestId(GALAXY_V.discoverer.astronomer.id).locator('input')).not.toBeEmpty();

          await unsetSingleRelationElement(page, page, 'Astronomer', true);
          await checkEmptySingleRelationElement(page, 'Astronomer');

          await createSingleRelationElement(page, page, 'Astronomer', 
               [{type: 'string', name: /^Name\s\*$/, value: astro}],
               true
          );
          await checkSingleRelationElementHasValue(page, 'Astronomer', astro);

          await openSingleRelationSelector(page, page, 'Astronomer', true);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ASTRO_T.toolbarActions.create.id), /.*template$/);

          await fillPrimitiveField(page.getByRole('dialog'), "Name *", astro2);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page.getByRole('dialog'), "Born", '11/11/2024');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

          await page.getByTestId(ASTRO_F_ACTIONS.create.id).click();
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
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, 'ShortNote', 'dark');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await submitOperationCall(page);
          await checkPrimitiveFieldHasValue(page, 'Dark Matter', formatNumber(mass_0));

          await callOperationWithInput(page, page, '󰅂 Create Intergalactic Dust', '󰵲 Create Matter 󰅀');
          await fillPrimitiveField(page, 'Mass', mass_0.toString(), false, false);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, 'ShortNote', 'interGal');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await submitOperationCall(page);
          await checkPrimitiveFieldHasValue(page, 'Intergalactic Dust', formatNumber(mass_0));

          await callOperationWithInput(page, page, '󰅂 Create Interstellar Medium', '󰵲 Create Matter 󰅀');
          await fillPrimitiveField(page, 'Mass', mass_0.toString(), false, false);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, 'ShortNote', 'interStel');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await submitOperationCall(page);
          await checkPrimitiveFieldHasValue(page, 'Interstellar Medium', formatNumber(mass_0));

          await navigateToCollectionRelationButton(page, page, '󰗣 Matter');
          await backNavigation(page);

          await navigateToCollectionRelationButton(page, page, '󰗣 Matter');

          await selectRowsOnTable(page, page, ['interstellarMedium']);
          await bulkRemoveOnTable(page);

          await backNavigation(page);

          await expect(page.getByTestId(GALAXY_V.group_3.interstellarMedium.id).locator('input')).toBeEmpty();

          await navigateToCollectionRelationButton(page, page, '󰗣 Matter');

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: mass_0.toString(), type: 'numeric' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(2);
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'mass')).toHaveText(formatNumber(mass_0));

          // Bulk-delete ALL remaining matters. The earlier session's selectAtLeastOneRow
          // helper only ticks the first row, which would leave the other matter intact
          // and break the post-delete aggregation assertions below. Header 'Select all
          // rows' is deselect-only here too (per CrudActionsOnManyRelations findings).
          // Strategy: keep ticking the first unchecked 'Select row' checkbox until none
          // remain; the toolbar re-mounts after the first tick, so re-query per loop.
          while (true) {
               const remaining = page.locator('input[aria-label="Select row"]:not(:checked)');
               const n = await remaining.count();
               if (n === 0) break;
               await remaining.first().check();
               await page.waitForTimeout(200);
          }
          await bulkDeleteOnTable(page);

          await navigateToAccess(page, '󰵲 Galaxies');
          await navigateToAnAccessListElement(page, page, galaxyName);

          await expect(page.getByTestId(GALAXY_V.group_3.darkMatter.id).locator('input')).toBeEmpty();
          await expect(page.getByTestId(GALAXY_V.group_3.intergalacticDust.id).locator('input')).toBeEmpty();
          await expect(page.getByTestId(GALAXY_V.group_3.interstellarMedium.id).locator('input')).toBeEmpty();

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
          await page.waitForTimeout(800); // F16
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
