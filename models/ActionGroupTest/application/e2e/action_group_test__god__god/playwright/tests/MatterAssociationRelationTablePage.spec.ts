import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';

test.describe('Test List Association Relation Table Page', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  const GALAXY_NAME_0 = '0_TEST_' + faker.string.alpha(10);
  const GALAXY_MAGNITUDE_0 = faker.number.int({ min: 1, max: 500 });
  const MASS_0 = faker.number.int({ min: 10, max: 15000 });
  const MASS_1 = MASS_0 + 1;
  const MASS_2 = MASS_1 + 1;

  test('Open matters view and loads data', async ({ page }) => {
    await page.goto('');
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'like', option: 'like', value: 'Milky', type: 'text' },
    ]);

    await page.getByText('Milky Way').click();
    await page.getByRole('button', { name: 'Matter 󰁔' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);
  });

  test('Test sort matters', async ({ page }) => {
    await page.goto('');
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'like', option: 'like', value: 'Milky', type: 'text' },
    ]);

    await page.getByText('Milky Way').click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Matter 󰁔' }), /.*list$/);

    // Sort by mass ascending
    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'mass' }));
    // TODO https://blackbelt.atlassian.net/browse/JNG-5451
    await page.waitForTimeout(500);

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Sort by mass descending
    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'mass' }));
    // TODO https://blackbelt.atlassian.net/browse/JNG-5451
    await page.waitForTimeout(500);

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);
  });

  test('Filter matters', async ({ page }) => {
    await page.goto('');
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'like', option: 'like', value: 'Milky', type: 'text' },
    ]);

    await page.getByText('Milky Way').click();
    await page.getByRole('button', { name: 'Matter 󰁔' }).click();

    // Filter type dark
    await page.getByRole('button', { name: '󰈲 Filter' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('type').click();
    await page.getByLabel('​', { exact: true }).click();
    await page.getByRole('option', { name: 'dark' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Filter type interstellarMedium
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('dark').click();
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
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('type').click();
    await page.getByLabel('equals').click();
    await page.getByRole('option', { name: 'notEquals' }).click();
    await page.getByLabel('​', { exact: true }).click();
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
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('mass').click();
    await page.getByRole('spinbutton', { name: 'mass' }).click();
    await page.getByRole('spinbutton', { name: 'mass' }).fill('123');
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
    ]);

    // Filter mass not equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('equal').click();
    await page.getByRole('option', { name: 'notEqual' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));


    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass lessThan
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'lessThan' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass greaterThan
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'greaterThan' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Filter mass lessOrEqual
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'lessOrEqual' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass greaterOrEqual
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'greaterOrEqual' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
    ]);
  });

  test('Add and clear works on matters', async ({ page }) => {
    await page.goto('');

    // Create test galaxy
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
    await page.getByRole('button', { name: '󱪝 Create' }).click();

    await page.getByLabel('Name *').click();
    await page.getByLabel('Name *').fill(GALAXY_NAME_0);
    await page.getByLabel('Constellation *').click();
    await page.getByLabel('Constellation *').fill(GALAXY_NAME_0 + '-Cons');
    await page.getByRole('textbox', { name: 'Magnitude' }).click();
    await page.getByRole('textbox', { name: 'Magnitude' }).fill(GALAXY_MAGNITUDE_0.toString());

    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

    // Navigate to Galaxy
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
    await page.getByRole('cell', { name: GALAXY_NAME_0, exact: true }).click();

    // Create 3 different types of matter
    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Dark Matter').click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill(MASS_0.toString());
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰅂 Submit' }));

    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Intergalactic Dust').click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill(MASS_1.toString());
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰅂 Submit' }));

    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Interstellar Medium').click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill(MASS_2.toString());
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰅂 Submit' }));

    // Navigate to matters table page
    await page.getByRole('button', { name: 'Matter 󰁔' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Remove "dark" row
    await page.getByRole('row', { name: 'Select row dark' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Re-add "dark" matter
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'equal', option: 'equal', value: MASS_0.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `Select row dark ${formatNumber(MASS_0)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Remove intergalacticDust and interstellarMedium
    await page.getByRole('row', { name: 'Select row intergalacticDust' }).getByLabel('Select row').check();
    await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
    ]);

    // Re-add intergalacticDust and interstellarMedium
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'equal', option: 'equal', value: MASS_1.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `Select row intergalacticDust ${formatNumber(MASS_1)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();

    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'equal', option: 'equal', value: MASS_2.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `Select row interstellarMedium ${formatNumber(MASS_2)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Clear table
    await page.getByRole('button', { name: '󰌸 Clear' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);

    // Re-add all by selecting via range
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'equal', option: 'greaterOrEqual', value: MASS_0.toString(), type: 'numeric' },
      { attributeName: 'mass', startOption: 'equal', option: 'lessOrEqual', value: MASS_2.toString(), type: 'numeric', nth: 3 },
    ]);
    await page.getByRole('row', { name: `Select row dark ${formatNumber(MASS_0)}` }).getByLabel('Select row').check();
    await page.getByRole('row', { name: `Select row intergalacticDust ${formatNumber(MASS_1)}` }).getByLabel('Select row').check();
    await page.getByRole('row', { name: `Select row interstellarMedium ${formatNumber(MASS_2)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Delete rows
    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);
  });
});

function formatNumber(input: number | string): string {
  return new Intl.NumberFormat('en-US').format(typeof input === 'string' ? Number(input) : input);
}

async function openFilter(page: Page, clear?: boolean) {
  await page.getByRole('button', { name: '󰈲 Filter' }).click();
  if (clear) {
    await clearFilters(page);
  }
}

async function clearFilters(page: Page) {
  const clearButton = page.getByRole('button', { name: 'Clear all' });
  if (clearButton && await clearButton.isVisible()) {
    await clearButton.click();
  }
}

async function addFilter(page: Page, attributeName: string, startOption: string, option: string, value: string, type?: 'text' | 'numeric', nth?: number) {
  await page.getByRole('button', { name: 'Add new filter' }).click();
  await page.getByRole('menu').getByText(attributeName).click();
  if (nth !== undefined) {
    await page.getByLabel(startOption, { exact: true }).click();
    await page.getByRole('option', { name: option }).click();
    if (type === 'text') {
      await page.getByRole('textbox', { name: attributeName }).nth(nth).click();
      await page.getByRole('textbox', { name: attributeName }).nth(nth).fill(value);
    } else if (type === 'numeric') {
      await page.getByLabel(attributeName).nth(nth).click();
      await page.getByLabel(attributeName).nth(nth).fill(value);
    } else {
      throw new Error(`Unsupported filter type: ${type}!`);
    }

  } else {
    await page.getByLabel(startOption).click();
    await page.getByRole('option', { name: option, exact: true }).click();
    if (type === 'text') {
      await page.getByRole('textbox', { name: attributeName }).click();
      await page.getByRole('textbox', { name: attributeName }).fill(value);
    } else if (type === 'numeric') {
      await page.getByRole('spinbutton', { name: attributeName }).click();
      await page.getByRole('spinbutton', { name: attributeName }).fill(value);
    } else {
      throw new Error(`Unsupported filter type: ${type}!`);
    }
  }
}

async function applyFilters(page: Page, apiHelper: ApiHelper, count: number) {
  await apiHelper.triggerAndWait(page, page.getByRole('button', { name: `Apply (${count})` }));
}

async function openAddAndApplyFilters(page: Page, apiHelper: ApiHelper, filters: AddFilterSpec[]) {
  await openFilter(page, true);
  for (const filter of filters) {
    await addFilter(page, filter.attributeName, filter.startOption, filter.option, filter.value, filter.type, filter.nth);
  }
  await applyFilters(page, apiHelper, filters.length);
}

interface AddFilterSpec {
  attributeName: string;
  startOption: string;
  option: string;
  value: string;
  type?: 'text' | 'numeric';
  nth?: number;
}

async function assertRows(tableHelper: TableHelper, page: Page, rows: Array<CellAssertData[]>) {
  for (let idxR = 0; idxR < rows.length; idxR++) {
    await assertRowContent(tableHelper, page, idxR + 1, rows[idxR]);
  }
}

async function assertRowContent(tableHelper: TableHelper, page: Page, rowNum: number, data: CellAssertData[]) {
  for (const cell of data) {
    await assertCellContent(tableHelper, page, rowNum, cell);
  }
}

async function assertCellContent(tableHelper: TableHelper, page: Page, rowNum: number, data: CellAssertData) {
  if (data.textOperation === 'Have') {
    await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName)).toHaveText(data.value);
  } else if (data.textOperation === 'Contain') {
    await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName)).toContainText(data.value);
  } else {
    throw new Error(`Unsupported textOperation: ${data.textOperation}!`);
  }
}

interface CellAssertData {
  cellName: string;
  textOperation: 'Contain' | 'Have';
  value: string;
}
