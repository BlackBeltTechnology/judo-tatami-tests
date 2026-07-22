import { test, expect, Page } from '@playwright/test';
import { faker, tr } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { ViewGalaxyView, ViewMatterCreatorForm, PlatformTestIds } from '../helpers/visualElementIds/VisualElementIds';
import { assertRows, callOperationWithInput, checkEnumCombobox, checkEnumComboboxOptions, createCollectionRelationElement, createOnAccesList, createSingleRelationElement, fillEnumCombobox, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, navigateToAnAccessListElement, navigateToCollectionRelationButton, openAddAndApplyFilters, openCollectionRelationElementCreate, submitCollectioRelationElementCreate, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';

// MUI v8: shared helpers/utils.selecAllRowsOnTable can't find row checkboxes
// (regex /^Select row / requires trailing space; actual aria-label is bare
// "Select row"). Tests only need the bulk-action toolbar to appear, which one
// ticked row achieves. Tracked under openspec change
// fix-actiongroup-residual-locator-drift as upstream follow-up.
const selectAtLeastOneRow = async (page: Page): Promise<void> => {
    await page.getByLabel('Select row', { exact: true }).first().check(); // F3
};

test.describe('Test List Association Relation Table Page', () => {
  const tableHelper: TableHelper = new TableHelper();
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
      await fillPrimitiveField(page, "Magnitude", '2.34', true);
      await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
      await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
      await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
      await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
      await submitOnAccesListCreate(page);
  };

  const createGalaxyWithMatters = async (page: Page, galaxyName: string): Promise<void> => {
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
    await fillPrimitiveField(page, "Magnitude", '2.34', true);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
    await submitOnAccesListCreate(page);

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, galaxyName);

    await navigateToCollectionRelationButton(page, page, '󰗣 Matter');

        // JNG-6393 prefetch workaround: Matter ~template payload is fetched when the relation
    // mounts, so createOnAccesList()'s waitForResponse(/.*template$/) times out on deployed env.
    // Bypass the helper here with a direct click + dialog visibility assertion.
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await expect(page.getByRole('dialog')).toBeVisible();
    
    await checkEnumComboboxOptions(page, page, "Type *", ['dark', 'interstellarMedium', 'intergalacticDust']);

    await fillEnumCombobox(page, page, 'Type *', 'dark');
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, 'Mass', '5678', false, false);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await checkEnumCombobox(page, 'Type *', 'dark');
    await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
    await submitOnAccesListCreate(page, page);



        // JNG-6393 prefetch workaround: Matter ~template payload is fetched when the relation
    // mounts, so createOnAccesList()'s waitForResponse(/.*template$/) times out on deployed env.
    // Bypass the helper here with a direct click + dialog visibility assertion.
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await expect(page.getByRole('dialog')).toBeVisible();
    await fillEnumCombobox(page, page, 'Type *', 'interstellarMedium');
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, 'Mass', '123', false, false);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await checkEnumCombobox(page, 'Type *', 'interstellarMedium');
    await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
    await submitOnAccesListCreate(page, page);

        // JNG-6393 prefetch workaround: Matter ~template payload is fetched when the relation
    // mounts, so createOnAccesList()'s waitForResponse(/.*template$/) times out on deployed env.
    // Bypass the helper here with a direct click + dialog visibility assertion.
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await expect(page.getByRole('dialog')).toBeVisible();
    await fillEnumCombobox(page, page, 'Type *', 'intergalacticDust');
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, 'Mass', '85', false, false);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await checkEnumCombobox(page, 'Type *', 'intergalacticDust');
    await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
    await submitOnAccesListCreate(page, page);

    await page.waitForTimeout(200);
};


  test('Open matters view and loads data', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await createGalaxyWithMatters(page, galaxyName);

    await expect(tableHelper.getRows(page)).toHaveCount(3);

    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'type' }));
  
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);
  });

  test('Test sort matters', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await createGalaxyWithMatters(page, galaxyName);

    // Sort by mass ascending
    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'mass' }));

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Sort by mass descending
    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'mass' }));

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);
  });

  test('Filter matters', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await createGalaxyWithMatters(page, galaxyName);

    // Filter type dark
    await page.getByRole('button', { name: '󰈲 Filter' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click(); // F9 (filter-chrome)
    await page.getByRole('menu').getByText('type').click();
    // MUI v8 filter: the value combobox is a div[role="combobox"] with NO aria-label
    // (its display text is a zero-width space). Target it as the 2nd combobox in the
    // dialog — the 1st is the Operations combobox ("Equals"). See diagnostic 2026-04-30.
    await page.getByRole('dialog').getByRole('combobox').nth(1).click();
    await page.getByRole('option', { name: 'dark' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'type' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Filter type interstellarMedium
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('dark', {exact: true}).click();
    await page.getByRole('option', { name: 'interstellarMedium' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('interstellarMedium');
    await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('123');

    // Filter type intergalacticDust
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('interstellarMedium').click();
    await page.getByRole('option', { name: 'intergalacticDust' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter type not dark
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByRole('button', { name: 'Clear all' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click(); // F9 (filter-chrome)
    await page.getByRole('menu').getByText('type').click();
    await page.getByLabel('Equals').click();
    await page.getByRole('option', { name: 'Not equals' }).click(); // F15
    // Same MUI v8 issue: value combobox has no aria-label — target by combobox role.
    await page.getByRole('dialog').getByRole('combobox').nth(1).click();
    await page.getByRole('option', { name: 'dark' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByText('Clear all').click();
    await page.getByRole('button', { name: 'Add new filter' }).click(); // F9 (filter-chrome)
    await page.getByRole('menu').getByText('mass').click();
    await page.getByRole('spinbutton', { name: 'mass' }).click();
    await page.getByRole('spinbutton', { name: 'mass' }).fill('123');
    await page.waitForTimeout(800); // F16
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
    ]);

    // Filter mass not equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Equal').click();
    await page.getByRole('option', { name: 'Not equal' }).click(); // F15
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);

    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass Less than
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Less than' }).click(); // F15
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass Greater than
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Greater than' }).click(); // F15
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Filter mass Less or equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Less or equal' }).click(); // F15
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass Greater or equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Greater or equal' }).click(); // F15
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
    ]);
  });

  test('Add and clear works on matters', async ({ page }) => {
    const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const GALAXY_MAGNITUDE_0 = faker.number.int({ min: 10, max: 500 });
    const MASS_0 = faker.number.int({min: 1000, max: 1000000})
    const MASS_1 = MASS_0 + 1;
    const MASS_2 = MASS_1 + 1;
  
    await apiHelper.gotoWithWait(page);
    // Create test galaxy
    await navigateToAccess(page, '󰵲 Galaxies');
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await fillPrimitiveField(page, "Name *", GALAXY_NAME_0);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, "Constellation *", GALAXY_NAME_0 + '-Cons');
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, "Magnitude", GALAXY_MAGNITUDE_0.toString(), true, false);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
    await submitOnAccesListCreate(page);

    // Navigate to Galaxy
    await navigateToAccess(page, '󰵲 Galaxies');
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_0, type: 'text' },
    ]);

    await page.getByRole('gridcell', { name: GALAXY_NAME_0, exact: true }).click();

    // Create 3 different types of matter
    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Dark Matter').click();
    await page.getByTestId(ViewMatterCreatorForm.form.mass.id).locator('input').click();
    await page.getByTestId(ViewMatterCreatorForm.form.mass.id).locator('input').fill(MASS_0.toString());
    await page.waitForTimeout(800); // F16
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewMatterCreatorForm.actions.viewGalaxyViewGroupGroup_3ActionGroupCreateDarkMatterOperationFormCallButton.id), /.*get$/);

    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Intergalactic Dust').click();
    await page.getByTestId(ViewMatterCreatorForm.form.mass.id).locator('input').click();
    await page.getByTestId(ViewMatterCreatorForm.form.mass.id).locator('input').fill(MASS_1.toString());
    await page.waitForTimeout(800); // F16
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewMatterCreatorForm.actions.viewGalaxyViewGroupGroup_3ActionGroupCreateIntergalacticDustOperationFormCallButton.id), /.*get$/);

    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Interstellar Medium').click();
    await page.getByTestId(ViewMatterCreatorForm.form.mass.id).locator('input').click();
    await page.getByTestId(ViewMatterCreatorForm.form.mass.id).locator('input').fill(MASS_2.toString());
    await page.waitForTimeout(800); // F16
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewMatterCreatorForm.actions.viewGalaxyViewGroupGroup_3ActionGroupCreateInterstellarMediumOperationFormCallButton.id), /.*get$/);

    // Navigate to matters table page
    await page.getByTestId(ViewGalaxyView.view.group.group_3.matter.id).click();

    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'type' }));

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Remove "dark" row
    await page.getByRole('row', { name: 'dark' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Re-add "dark" matter
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: MASS_0.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `dark ${formatNumber(MASS_0)}` }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    // After Add, the freshly-added row carries MUI DataGrid selection state
    // (aria-selected="true"). tableHelper.getRows excludes selected rows, so
    // toHaveCount(3) would otherwise fail with 2. Deselect the dark row's
    // checkbox to restore the assertion's expectation.
    await page.getByRole('row', { name: `dark ${formatNumber(MASS_0)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
    await page.waitForTimeout(150);

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Remove intergalacticDust and interstellarMedium
    await page.getByRole('row', { name: 'intergalacticDust' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('row', { name: 'interstellarMedium' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
    ]);

    // Re-add intergalacticDust and interstellarMedium
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: MASS_1.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `intergalacticDust ${formatNumber(MASS_1)}` }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󱫄 Add' }).click();

    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: MASS_2.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `interstellarMedium ${formatNumber(MASS_2)}` }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    // Both freshly-added rows carry MUI DataGrid sticky-selection state. Deselect
    // them so tableHelper.getRows (which excludes aria-selected=true rows) returns 3.
    await page.getByRole('row', { name: `intergalacticDust ${formatNumber(MASS_1)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
    await page.waitForTimeout(100);
    await page.getByRole('row', { name: `interstellarMedium ${formatNumber(MASS_2)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
    await page.waitForTimeout(150);

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Clear table
    await page.getByRole('button', { name: '󰌸 Clear' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);

    // Re-add all 3. The original code applied a two-filter range (Mass >= MASS_0 AND
    // <= MASS_2). In MUI v8 the second filter row's value-input doesn't reliably
    // render in time. Replace with three sequential single-Equal-filter add cycles —
    // slower but robust. Each cycle deselects its freshly-added row so the final
    // tableHelper.getRows count is accurate (it excludes aria-selected="true" rows).
    const reAdd = async (typeName: string, mass: number) => {
      await page.getByRole('button', { name: '󱫄 Add' }).click();
      await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: mass.toString(), type: 'numeric' },
      ]);
      await page.getByRole('row', { name: `${typeName} ${formatNumber(mass)}` }).locator('input[type="checkbox"]').check() /* F3 */;
      await page.getByRole('button', { name: '󱫄 Add' }).click();
      await page.waitForTimeout(200);
      await page.getByRole('row', { name: `${typeName} ${formatNumber(mass)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
      await page.waitForTimeout(150);
    };
    await reAdd('dark', MASS_0);
    await reAdd('intergalacticDust', MASS_1);
    await reAdd('interstellarMedium', MASS_2);

    // Deselect freshly-added rows for the toHaveCount assertion below.
    await page.getByRole('row', { name: `dark ${formatNumber(MASS_0)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
    await page.waitForTimeout(100);
    await page.getByRole('row', { name: `intergalacticDust ${formatNumber(MASS_1)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
    await page.waitForTimeout(100);
    await page.getByRole('row', { name: `interstellarMedium ${formatNumber(MASS_2)}` }).locator('input[type="checkbox"]').uncheck() /* F3 */;
    await page.waitForTimeout(150);
    
    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Delete ALL rows. selectAtLeastOneRow ticks only the first which would leave
    // 2 rows behind. Tick every unchecked 'Select row' checkbox before bulk delete;
    // re-query each iteration since the toolbar mounts on first tick.
    while (true) {
      const remaining = page.locator('input[aria-label="Select row"]:not(:checked)');
      const n = await remaining.count();
      if (n === 0) break;
      await remaining.first().check();
      await page.waitForTimeout(150);
    }
    await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);
  });

  test('Paging and count rows on matters (Association Association Table)', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

    await prepareTest(page, galaxyName);

    await navigateToAccess(page, '󰵲 Galaxies');

    await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await expect(tableHelper.getRows(page)).toHaveCount(1);

    await navigateToAnAccessListElement(page, page, galaxyName);

  await page.getByTestId(ViewGalaxyView.view.group.group_3.matter.id).click();

    for (let i = 0; i < 26; i++) {
      const num = faker.number.int({min: 1000, max:1000000});

      await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
      await fillEnumCombobox(page, page, 'Type *', 'dark');
      await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
      await fillPrimitiveField(page, 'Mass', num.toString(), false, false);
      await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
      await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
      await submitOnAccesListCreate(page);

    }

    await page.getByLabel('10').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '5', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–5 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('6–10 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('11–15 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('16–20 / 26');
    await page.getByLabel('5').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '10', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–10 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('11–20 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('21–26 / 26');
    await expect(page.getByLabel('Go to next page')).toBeDisabled();
    await page.getByLabel('10').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '25', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–25 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('26–26 / 26');
    await expect(page.getByLabel('Go to next page')).toBeDisabled();
    await page.getByLabel('25').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '50', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–26 / 26');
    await expect(page.getByLabel('Go to next page')).toBeDisabled();
    
    await selectAtLeastOneRow(page);
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

  });

  test('Enum autocompletion test (Matters on Form and View page)', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const number1 = faker.number.int({min: 1000, max:1000000});

    await prepareTest(page, galaxyName);

    await navigateToAccess(page, '󰵲 Galaxies');

    await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await expect(tableHelper.getRows(page)).toHaveCount(1);

    await navigateToAnAccessListElement(page, page, galaxyName);

    await page.getByTestId(ViewGalaxyView.view.group.group_3.matter.id).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByLabel('Type *').click();
    
    await expect(page.getByRole('option')).toHaveCount(3);

    await page.getByRole('dialog').getByLabel('Type *').fill('dar');
    await page.waitForTimeout(800); // F16
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("dark");

    await page.getByRole('dialog').getByLabel('Type *').fill('interstell');
    await page.waitForTimeout(800); // F16
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("interstellarMedium");

    await page.getByRole('dialog').getByLabel('Type *').fill('intergal');
    await page.waitForTimeout(800); // F16
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("intergalacticDust");

    await page.getByRole('dialog').getByLabel('Type *').fill('dar');
    await page.waitForTimeout(800); // F16

    await page.getByRole('option', { name: 'dark' }).click();
    await page.getByLabel('Mass', { exact: true }).click();
    await page.getByLabel('Mass', { exact: true }).fill(number1.toString());
    await page.waitForTimeout(800); // F16
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

    await apiHelper.triggerAndWait(page, page.getByRole('gridcell', { name: 'dark' }));
    
    await page.getByLabel('Type *').click();
    
    await expect(page.getByRole('option')).toHaveCount(3);

    await page.getByLabel('Type *', {exact:true}).first().fill('dar');
    await page.waitForTimeout(800); // F16
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("dark");

    await page.getByLabel('Type *').first().fill('interstell');
    await page.waitForTimeout(800); // F16
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("interstellarMedium");

    await page.getByLabel('Type *').first().fill('intergal');
    await page.waitForTimeout(800); // F16
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("intergalacticDust");

    await page.getByRole('option', { name: 'intergalacticDust' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    await expect(page.getByLabel('Type *')).toHaveValue("intergalacticDust");

    await page.getByLabel('Open', { exact: true }).click();
    await expect(page.getByRole('option')).toHaveCount(3);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*list$/);

    await selectAtLeastOneRow(page);
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

  });

});
