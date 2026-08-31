import { expect, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { testIds } from '../helpers/TestIdHelper';
import {
  FlowerInfoForm,
  GardenInfoForm,
  GardenInfoTable,
  NavigationItems
} from '../helpers/visualElementIds/VisualElementIds';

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

const form = new FormHelper();
const tabBar = GardenInfoForm.form.tabBar;
const attributes = tabBar.group_2;

/**
 * Creates a garden with its eager flowers through the modeled create flow.
 *
 * The garden is committed by the form's own `CreateActionDefinition` button.
 * The RELATIONS group also carries a `submit` control, but that one is a
 * `CustomActionDefinition`: it does not commit the form and leaves the dialog
 * open, so it is never the create gesture.
 */
export async function createGarden(apiHelper: ApiHelper, page: Page, id: string, address: string, flowers: Flower[]) {
    await apiHelper.triggerAndWaitWithRegex(
        page,
        page.getByTestId(testIds.navigation(NavigationItems.gardens.id)),
        /.*~list$/
    );
    await apiHelper.triggerAndWaitWithRegex(
        page,
        page.getByTestId(testIds.button(GardenInfoTable.table.table.toolbarActions.create)),
        /.*template$/
    );

    for (const flower of flowers) {
        await apiHelper.triggerAndWaitWithRegex(
            page,
            page.getByTestId(testIds.button(tabBar.rELATIONS.flowers.toolbarActions.create)),
            /.*template$/
        );
        await form.selectEnum(page, FlowerInfoForm.form.type.id, flower.type);
        await form.setValue(page, FlowerInfoForm.form.colour.id, flower.colour);
        // An eager relation item is staged locally until the parent persists, so
        // this create emits no request at all. The completed gesture is the
        // dialog closing, not a response.
        const flowerType = page.getByTestId(testIds.field(FlowerInfoForm.form.type.id));
        await page.getByTestId(testIds.button(FlowerInfoForm.actions.create)).click();
        await flowerType.waitFor({ state: 'hidden' });
    }

    await page.getByTestId(testIds.tab(tabBar._id, attributes._id, 1)).click();
    await form.setValue(page, attributes.address.id, address);
    await form.setValue(page, attributes.id.id, id);
    await apiHelper.triggerAndWaitWithRegex(
        page,
        page.getByTestId(testIds.button(GardenInfoForm.actions.create)),
        /.*list$/
    );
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
