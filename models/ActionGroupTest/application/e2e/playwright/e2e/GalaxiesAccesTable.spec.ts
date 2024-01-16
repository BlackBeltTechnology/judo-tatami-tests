import { test, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Test create, filter, sort on Access Table Page', () => {
    const tableHelper: TableHelper = new TableHelper();

    test.describe.configure({ mode: 'serial' });

    let page: Page;

    test.beforeAll(async ({ browser }) => {
        page = await browser.newPage();
    });

    test.beforeEach(async ({ page }) => {
        await page.goto('http://localhost:8181/ActionGroupTest/God/');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
    });

    test.afterAll(async () => {
        await page.close();
    });

    test('Create TestGalaxy on Galaxies Access Table page', async ({ page }) => {
      await page.getByRole('button', { name: '󱪝 Create' }).click();
      await page.getByLabel('Name *').click();
      await page.getByLabel('Name *').fill('TestGalaxy');
      await page.getByRole('checkbox', { name: 'Real' }).check();
      await page.getByLabel('Constellation *').click();
      await page.getByLabel('Constellation *').fill('Aries');
      await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
      await page.getByRole('textbox', { name: 'Magnitude' }).click();
      await page.getByRole('textbox', { name: 'Magnitude' }).fill('2.34');
      await page.getByLabel('OriginOfName').click();
      await page.getByLabel('OriginOfName').fill('Origin...');
      await page.getByLabel('Choose date, selected date is').click();
      await page.getByRole('gridcell', { name: '12' }).click();
      await page.getByRole('button', { name: 'OK' }).click();
      await page.getByLabel('Astronomer').click();
      await page.getByRole('option', { name: 'Jocelyn Bell Burnell' }).click();
      await page.getByRole('button', { name: '󰆓 Create' }).click();
    });

    test('Filter the created TestGalaxy (Access Table page : Filter)', async ({ page }) => {
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('TestGalaxy');
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        await expect(tableHelper.getRows(page)).toHaveCount(1);

        const firstRow = tableHelper.getRow(page, 1);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('TestGalaxy');
    });

    test('Modify the created TestGalaxy (Access View page : Update)', async ({ page }) => {
        await page.goto('http://localhost:8181/ActionGroupTest');
        await page.goto('http://localhost:8181/ActionGroupTest/God/');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('TestGalaxy');
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        await page.getByText('TestGalaxy').click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('TestGalaxy1');
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('Aries1');
        await page.getByLabel('Magnitude').click();
        await page.getByLabel('Magnitude').fill('2.345');
        await page.getByLabel('Naked Eye').uncheck();
        await page.getByLabel('Origin Of Name').click();
        await page.getByLabel('Origin Of Name').fill('Origin of');
        await page.getByLabel('Open', { exact: true }).click();
        await page.getByRole('option', { name: 'Max Tegmark' }).click();
        await page.getByLabel('Choose date, selected date is').click();
        await page.getByRole('gridcell', { name: '15' }).click();
        await page.getByRole('button', { name: '󰆓 Save' }).click()
    });

    // last
    test('Delete the created TestGalaxy (Access Table page : Delete)', async ({ page }) => {
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('TestGalaxy');
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        const firstRow = tableHelper.getRow(page, 1);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('TestGalaxy');

        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
    });
    





})
