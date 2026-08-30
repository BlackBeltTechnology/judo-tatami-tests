import { expect, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';

export const TEST_DATA_PREFIX = 'X_TEST_';
export function formatNumber(input: number | string): string {
    return new Intl.NumberFormat('en-US').format(typeof input === 'string' ? Number(input) : input);
}

export async function openFilter(page: Page, clear?: boolean, number?: number) {
    await page.getByRole('button', { name: number ? `󰈲 Filter (${number})` : '󰈲 Filter' }).click();
    if (clear) {
        await clearFilters(page);
    }
}

export async function clearFilters(page: Page) {
    const clearButton = page.getByRole('button', { name: 'Clear all' });
    if (clearButton && await clearButton.isVisible()) {
        await clearButton.click();
    }
}

export async function openClearAndApplyFilters(page: Page, apiHelper: ApiHelper, filtersPresent: number, doWait?: boolean) {
    await openFilter(page, true, filtersPresent);
    await applyFilters(page, apiHelper, 0, doWait);
}

export async function addFilter(page: Page, attributeName: string, startOption: string, option: string, value: string, type?: 'text' | 'numeric' | 'enum', nth?: number) {
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText(attributeName, { exact : true}).click();
    if (nth !== undefined) {
        await page.getByLabel(startOption, { exact: true }).click();
        await page.getByRole('option', { name: option }).first().click();
        if (type === 'text') {
            await page.getByRole('textbox', { name: attributeName }).nth(nth).click();
            await page.getByRole('textbox', { name: attributeName }).nth(nth).fill(value);
        } else if (type === 'numeric') {
            await page.getByLabel(attributeName).nth(nth).click();
            await page.getByLabel(attributeName).nth(nth).fill(value);
        } else if (type === 'enum') { 
            await page.getByLabel(attributeName).nth(nth).click();
            await page.getByRole('option', { name: value }).click();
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
        } else if (type === 'enum') { 
            await page.getByLabel(attributeName, { exact: true }).click();
            await page.getByRole('option', { name: value }).click();
        } else {
            throw new Error(`Unsupported filter type: ${type}!`);
        }
    }
}

export async function applyFilters(page: Page, apiHelper: ApiHelper, count: number, doWait = true) {
    if (doWait) {
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: `Apply (${count})` }), /.*(list|range)$/);
    } else {
        await page.getByRole('button', { name: `Apply (${count})` }).click();
    }
}

export async function openAddAndApplyFilters(page: Page, apiHelper: ApiHelper, filters: AddFilterSpec[], doWait?: boolean) {
    await openFilter(page, true);
    for (const filter of filters) {
        await addFilter(page, filter.attributeName, filter.startOption, filter.option, filter.value, filter.type, filter.nth);
    }
    await applyFilters(page, apiHelper, filters.length, doWait);
}

export async function assertRows(tableHelper: TableHelper, page: Page, rows: Array<CellAssertData[]>) {
    for (let idxR = 0; idxR < rows.length; idxR++) {
        await assertRowContent(tableHelper, page, idxR + 1, rows[idxR]);
    }
}

export async function assertRowContent(tableHelper: TableHelper, page: Page, rowNum: number, data: CellAssertData[]) {
    for (const cell of data) {
        await assertCellContent(tableHelper, page, rowNum, cell);
    }
}

export async function assertCellContent(tableHelper: TableHelper, page: Page, rowNum: number, data: CellAssertData) {
    if (data.textOperation === 'Have') {
        await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName)).toHaveText(data.value);
    } else if (data.textOperation === 'Contain') {
        await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName)).toContainText(data.value);
    } else {
        throw new Error(`Unsupported textOperation: ${data.textOperation}!`);
    }
}

export async function createGarden(apiHelper: ApiHelper, page: Page, id: string, address: string, flowers: Flower[]) {
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Gardens' }), /.*list$/);
    await page.getByRole('button', { name: 'Gardens' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

    for (const flower of flowers) {
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: flower.type }).click();
        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').fill(flower.colour);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
        await page.waitForTimeout(200);
    }

    await page.getByRole('tab', { name: 'ATTRIBUTES' }).click();
    await page.getByLabel('Address').click();
    await page.getByLabel('Address').fill(address);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill(id);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
}

export interface AddFilterSpec {
    attributeName: string;
    startOption: string;
    option: string;
    value: string;
    type?: 'text' | 'numeric' | 'enum';
    nth?: number;
}

export interface CellAssertData {
    cellName: string;
    textOperation: 'Contain' | 'Have';
    value: string;
}

export interface Flower {
    type: 'Rose' | 'Orchid' | 'Tulip';
    colour: string;
}
