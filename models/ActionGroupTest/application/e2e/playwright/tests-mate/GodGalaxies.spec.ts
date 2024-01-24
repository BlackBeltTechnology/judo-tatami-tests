import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Test sort, filter on Access Table Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    
    test('Loads data', async ({ page }) => {
        await page.goto('http://localhost:5173/#/God/Galaxies/AccessTablePage');
        const firstRow = tableHelper.getRow(page, 1);
        const secondRow = tableHelper.getRow(page, 2);
        const thirdRow = tableHelper.getRow(page, 3);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(firstRow, "constellation")).toHaveText('Eastern Diamond');
        await expect(tableHelper.getCell(firstRow, "real").locator('> span')).toHaveClass('mdi mdi-check-circle true');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('112');
        await expect(tableHelper.getCell(firstRow, "nakedEye").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(firstRow, "darkMatter")).toHaveText('184');
        await expect(tableHelper.getCell(firstRow, "intergalacticDust")).toHaveText('2,214');
        await expect(tableHelper.getCell(firstRow, "interstellarMedium")).toHaveText('12');
        await expect(tableHelper.getCell(firstRow, "discovered")).toHaveText('09/16/2023, 24:00:00');
        await expect(tableHelper.getCell(secondRow, "name")).toHaveText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(thirdRow, "name")).toHaveText('Andromeda Galaxy');
    });

    test('Sort data by name', async ({ page }) => {
        await page.goto('http://localhost:5173/');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        const firstRow = tableHelper.getRow(page, 1);
        const secondRow = tableHelper.getRow(page, 2);
        const thirdRow = tableHelper.getRow(page, 3);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(secondRow, "name")).toHaveText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(thirdRow, "name")).toHaveText('Andromeda Galaxy');
        await page.getByRole('button', { name: 'Sort' }).click();
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Zeta Proioxis');
        await expect(tableHelper.getCell(secondRow, "name")).toHaveText('Zeta Eusebeia');
        await expect(tableHelper.getCell(thirdRow, "name")).toHaveText('ZC-999');
        await tableHelper.getSortButton(page, "name").click();
        await page.getByLabel("name").hover();
        await tableHelper.getSortButton(page, "name").click();
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(secondRow, "name")).toHaveText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(thirdRow, "name")).toHaveText('Andromeda Galaxy');
    });

    //test('sort DESC and sort ASC by magnitude', async ({ page }) => {
    //    await page.goto('http://localhost:5173/#/God/Galaxies/AccessTablePage');
    //    const firstRow = tableHelper.getRow(page, 1);
    //    const secondRow = tableHelper.getRow(page, 2);
    //    const thirdRow = tableHelper.getRow(page, 3);
    //    await page.getByLabel("magnitude").hover();
    //    await tableHelper.getSortButton(page, "magnitude").click();
    //    await expect(tableHelper.getCell(firstRow, "name")).toContainText('Cartwheel Galaxy');
    //});

    test('Filter works', async ({ page }) => {
        await page.goto('http://localhost:5173/#/God/Galaxies/AccessTablePage');
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('Milky');
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        const firstRow = tableHelper.getRow(page, 1);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Milky Way');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('-6.5');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menuitem', { name: 'Name' }).click();
        await page.getByLabel('like').click();
        await page.getByRole('option', { name: 'equal', exact: true }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('BI-62');
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('BI-62');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('7.4');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('equal').click();
        await page.getByRole('option', { name: 'notEqual' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(25);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('112');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: '󰅖' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Magnitude').click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).fill('4.1');
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('4.1');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: '󰅖' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Magnitude').click();
        await page.getByLabel('equal').click();
        await page.getByRole('option', { name: 'lessThan' }).click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).fill('6.3');
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(11);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('4.1');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 11), "name")).toContainText('Zeta Eusebeia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 11), "magnitude")).toHaveText('5.7');
        await expect(page.getByRole('grid')).not.toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).not.toContainText('6.3');

        
        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'greaterThan' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(6);
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('112');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 6), "name")).toContainText('Sculptor Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 6), "magnitude")).toHaveText('7.2');
        await expect(page.getByRole('grid')).not.toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).not.toContainText('6.3');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'lessOrEqual' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(12);
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('4.1');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 12), "name")).toContainText('Zeta Eusebeia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 12), "magnitude")).toHaveText('5.7');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'greaterOrEqual' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(7);
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
        await expect(tableHelper.getCell(firstRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toHaveText('112');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 7), "name")).toContainText('Sculptor Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 7), "magnitude")).toHaveText('7.2');
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
    });


})

