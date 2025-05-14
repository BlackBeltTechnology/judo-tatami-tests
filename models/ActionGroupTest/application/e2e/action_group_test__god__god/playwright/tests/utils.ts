import { expect, Page } from '@playwright/test';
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

export async function addFilter(page: Page, attributeName: string, startOption: string, option: string, value: string, type?: 'text' | 'numeric' | 'boolean', operationNth?: number, valueNth?: number) {
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText(attributeName, { exact: true }).click();
    await page.waitForTimeout(200);
    if (valueNth !== undefined) {
        if (operationNth !== undefined) {
            await page.getByLabel(startOption, { exact: true }).nth(operationNth).click();
        } else {
            await page.getByLabel(startOption, { exact: true }).click();
        }
        await page.getByRole('option', { name: option, exact: true }).click();
        if (type === 'text') {
            await page.getByRole('textbox', { name: attributeName }).nth(valueNth).click();
            await page.getByRole('textbox', { name: attributeName }).nth(valueNth).fill(value);
        } else if (type === 'numeric') {
            await page.getByLabel(attributeName).nth(valueNth).click();
            await page.getByLabel(attributeName).nth(valueNth).fill(value);
        } else if (type === 'boolean') {
        } else {
            throw new Error(`Unsupported filter type: ${type}!`);
        }

    } else {
        if (operationNth !== undefined) {
            await page.getByLabel(startOption, { exact: true }).nth(operationNth).click();
        } else {
            await page.getByLabel(startOption, { exact: true }).click();
        }
        await page.getByRole('option', { name: option, exact: true }).click();
        if (type === 'text') {
            await page.getByRole('textbox', { name: attributeName }).click();
            await page.getByRole('textbox', { name: attributeName }).fill(value);
        } else if (type === 'numeric') {
            await page.getByRole('spinbutton', { name: attributeName }).click();
            await page.getByRole('spinbutton', { name: attributeName }).fill(value);
        } else if (type === 'boolean') {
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
        await addFilter(page, filter.attributeName, filter.startOption, filter.option, filter.value, filter.type, filter.operationNth, filter.valueNth);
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
    } else if (data.textOperation === 'BooleanValue') {
        if (data.value.toLowerCase() === 'true') {
            await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName).locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        } else if (data.value.toLowerCase() === 'false') {
            await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName).locator('> div span')).toHaveClass('mdi mdi-close-circle JUDO-mdi-icon false');
        } else if (data.value.toLowerCase() === 'undefined') {
            await expect(tableHelper.getCell(tableHelper.getRow(page, rowNum), data.cellName).locator('> div span')).toHaveClass('mdi mdi-minus JUDO-mdi-icon undefined');
        } else {
            throw new Error(`Unsupported BooleanValue: ${data.value}!`);

        }
    } else {
        throw new Error(`Unsupported textOperation: ${data.textOperation}!`);
    }
}

export interface AddFilterSpec {
    attributeName: string;
    startOption: string;
    option: string;
    value: string;
    type?: 'text' | 'numeric' | "boolean";
    operationNth?: number;
    valueNth?: number;
}

export interface CellAssertData {
    cellName: string;
    textOperation: 'Contain' | 'Have' | 'BooleanValue';
    value: string;
}
