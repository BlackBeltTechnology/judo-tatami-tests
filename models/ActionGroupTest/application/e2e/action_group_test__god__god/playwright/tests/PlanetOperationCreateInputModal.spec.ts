import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX, assertRows, formatNumber, navigateToAccess, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, submitOnAccesListCreate } from '../helpers/utils';

test.describe('Operation Create Input Modal (Transient Input)', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string): Promise<void> => {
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

    await navigateToAccess(page, '󰵲 Galaxies');

    await openAddAndApplyFilters(page, apiHelper, [
         { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(starName);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);


    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
         [{ cellName: 'name', textOperation: 'Contain', value: starName }],
    ]);

    await page.getByText(starName).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox').fill(planetName);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
    
    await page.waitForTimeout(200);
    await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
    await assertRows(tableHelper, page, [
         [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
    ]);
    
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    await page.getByRole('gridcell', { name: starName }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: planetName }), /.*get$/);
    await page.waitForTimeout(200);

  };

  test('Default values coming from backend are filled in', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);

    await expect(page.getByLabel('Id *')).not.toBeEmpty();
    await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue('Creature');
  });

  test('Missing required attributes trigger validation errors', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill('');
    await page.getByRole('button', { name: '󰅂 Submit' }).click();

    await expect(page.getByLabel('Create a Creature')).toContainText('Missing required attribute.');
  });

  test('Sings table add, remove, bulk operations (add, remove) (Transient add, remove)', async ({ page }) => {

    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({min: 1000, max: 1000000})

    await prepareTest(page, galaxyName, starName, planetName)

    await page.getByRole('button', { name: '󰖕 Create Life' }).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill(id.toString());
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);

    // After fill(creatureName) the Name input has a pending debounce that only flushes
    // on blur (DebouncedTextField onBlur-flush from JNG-6391/6393). Tab to blur + wait
    // before clicking Add. Then click Add and wait for the selector dialog.
    await page.keyboard.press('Tab');
    await page.waitForTimeout(250);
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await expect(page.getByRole('dialog')).toBeVisible();

    // Pass doWait=false to skip applyFilters' strict /.*(list|range)$/ wait — the
    // selector dialog may have prefetched the list data on mount, in which case no
    // new request fires after Apply. Wait for the filtered row to appear instead.
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
    ], false);
    await expect(page.getByRole('row', { name: /Select row burning bush/ }).first()).toBeVisible();
    
    await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    await page.getByRole('button', { name: '󰌸 Remove' }).click();

    apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);

    await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('row', { name: 'Select row burning bush 2 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).toContainText('burning bush 2');

    await page.getByRole('row', { name: 'Select row burning bush 2 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󰌸 Remove selected' }).click();

    await page.waitForTimeout(200);
    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    // MUI v8: 'Select all rows' header checkbox is deselect-only; tick the
    // remaining row's own checkbox to enable bulk-remove.
    await page.getByLabel('Select row', { exact: true }).first().check();
    await page.getByRole('button', { name: '󰌸 Remove selected' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);
    await expect(page.getByRole('grid')).not.toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
    await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    await page.getByRole('gridcell', { name: creatureName }).click();

    await expect(page.getByLabel('Name').first()).toHaveValue(creatureName);
    await expect(page.getByLabel('ID *')).toHaveValue(formatNumber(id));
    await expect(page.getByLabel('Rewarded')).toHaveValue('0');
    await expect(page.getByLabel('Punished')).toHaveValue('0');

  });

  test('After the create operation, the created item appeared', async ({ page }) => {
    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({min: 1000, max: 1000000})

    await prepareTest(page, galaxyName, starName, planetName);

    await page.getByRole('button', { name: '󰖕 Create Life' }).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill(id.toString());
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
    await page.getByRole('textbox', { name: 'Name' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*~get$/);

    //Clear elements
    await navigateToAccess(page, '󰵲 Galaxies');

    await openClearAndApplyFilters(page, apiHelper, 1);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: galaxyName, type: 'text' },
    ]);

    await page.getByRole("row", { name : galaxyName}).getByRole('gridcell').first().click();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await page.getByRole('button', { name: '󱗃 Creatures' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: creatureName, type: 'text' },
    ])

    await page.getByRole("row", { name : creatureName}).getByRole('gridcell').first().click();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
  });
});
