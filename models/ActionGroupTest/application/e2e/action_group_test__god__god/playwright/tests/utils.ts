import { expect, Locator, Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';

export const TEST_DATA_PREFIX = 'X_TEST_';

const apiHelper : ApiHelper = new ApiHelper();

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
    await page.waitForTimeout(200);
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.waitForTimeout(200);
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


// Primitive fields
export async function fillPrimitiveField( s: Page | Locator, label: elementNameType, value: string, backCheck=true) {
    let locator = s.getByLabel(label);
    await locator.waitFor({ state: 'visible'});
    await locator.click();
    await locator.fill(value);
    backCheck && await expect(locator).toHaveValue(value);
}

export async function fillPrimitiveCheckBox( s: Page | Locator, name: elementNameType, checked: boolean, backCheck=true) {
    if (checked) {
        await s.getByRole('checkbox', { name: name }).check();
        backCheck && await expect(s.getByRole('checkbox', { name: name })).toBeChecked();
    } else {
        await s.getByRole('checkbox', { name: name }).uncheck();
        backCheck && await expect(s.getByRole('checkbox', { name: name })).not.toBeChecked();
    }
}

export async function fillPrimitiveDate( s: Page | Locator, label: elementNameType, value: string ) {
    await s.getByLabel(label).click();
    await s.getByLabel(label).fill(value);

}

export async function checkPrimitiveFieldHaveValue( s: Page | Locator, label: elementNameType, value: string ) {
    await expect(s.getByLabel(label)).toHaveValue(value);
}

export async function checkCheckboxPrimitiveCheckBoxHaveValue( s: Page | Locator, name: elementNameType, checked: boolean ) {
    if (checked) {
        await expect(s.getByRole('checkbox', { name: name })).toBeChecked();
    } else {
        await expect(s.getByRole('checkbox', { name: name })).not.toBeChecked();
    }
}

export async function checkPrimitiveDateHaveValue(s: Page | Locator, label: elementNameType, value: string) {
    await expect(s.getByLabel(label)).toHaveValue(value);
}

// Single Relation Element

// attach exsiting with autocomplane
export async function fillSingleRelationElement(page: Page, locator: Page | Locator, name: elementNameType, value: string ) {
        await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('combobox', { name: 'Astronomer' }), /.*range$/);
        await apiHelper.triggerAndWaitWithAction(page, locator.getByRole('combobox', { name: 'Astronomer' }).first().fill(value), /.*range$/);
        await page.getByRole('option', { name: value }).first().click();
        await page.waitForTimeout(200);
}

export async function unsetSingleRelationElement(page: Page, locator: Page | Locator, name: elementNameType, update: boolean = false ) { 
        await locator.getByRole('combobox', { name: name }).locator('..').getByRole('button', { name: '󰅀', exact: true }).click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
        if (update) {
            await page.waitForTimeout(200);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);
        }
        await page.waitForTimeout(200);
}

export async function createSingleRelationElement(page: Page, locator: Page | Locator, name : elementNameType, relationElements : RelationCreateElement[], update: boolean = false ) {
        await openSingleRelationElementCreate(page, locator, name);
        for (let relationElement of relationElements) {
            await proccessRelationElement(page, page.getByRole("dialog"), relationElement);
            await page.waitForTimeout(200);
        }
        submitSingleRelationElementCreate(page, locator);
        if (update) {
            await page.waitForTimeout(200);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);
        }
        await page.waitForTimeout(200);
}

export async function openSingleRelationElementCreate(page: Page, locator: Page | Locator, name : elementNameType) {
     await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('combobox', { name: name }).locator('..').getByRole('button', { name: '󱪝', exact: true }), /.*~template$/);
}

export async function submitSingleRelationElementCreate(page: Page, locator: Page | Locator) {
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
}

export async function attachOnSingelRelationElement(page: Page, locator: Page | Locator, name: elementNameType, value: string, update: boolean = false, onSettedElement: boolean = false) {
        await openSingleRelationSelector(page, locator, name, onSettedElement);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: value, type: 'text' },
        ]);
        await page.getByRole('gridcell', { name: value }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();

        if (update) {
            await page.waitForTimeout(200);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);
        }
}

export async function openSingleRelationSelector(page: Page, locator: Page | Locator, name : elementNameType, onSettedElement: boolean = false) {
    if (onSettedElement) {
        await locator.getByRole('combobox', { name: name }).locator('..').getByRole('button', { name: '󰅀', exact: true }).click();
        await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('menuitem', { name: '󰌷 Open selector dialog', exact: true }), /.*~range$/);
    } else {
        await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('combobox', { name: name }).locator('..').getByRole('button', { name: '󰌷', exact: true }), /.*~range$/);
    }
}

export async function deletionOnSingelRelationElement(page: Page, locator: Page | Locator, name: elementNameType, update: boolean = false) {
        await locator.getByRole('combobox', { name: name }).locator('..').getByRole('button', { name: '󰅀', exact: true }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        if (update) {
            await page.waitForTimeout(200);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);
        }
        await page.waitForTimeout(200);
}

export async function navigateToSingleRelation(page: Page, locator: Page | Locator, name: elementNameType) {
    await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('combobox', { name: name }).locator('..').getByRole('button', { name: '󰈈', exact: true }), /.*get$/);
}

// check value on single relation element

export async function checkSingleRelationElementHaveValue(locator: Page | Locator, name: elementNameType, value: string ) {
        await expect(locator.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(value);
}

export async function checkEmptySingleRelationElement(locator: Page | Locator, name: elementNameType ) {
        await expect(locator.getByRole('combobox', { name: name })).toBeEmpty();
}

export async function checkSingleRelationElement(locator: Page | Locator, name: elementNameType, value: string ) {
        await expect(locator.getByRole('combobox', { name: name })).toHaveValue(value);
}

/// Collection Actions



export async function navigateToCollectionRelationButton(page: Page, locator: Page | Locator, name: string) {
    await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('button', { name: name, exact: true }), /.*list$/);
}

// select rows
export async function selectRowsOnTable(page: Page, locator: Page | Locator, rows: string[] ) {
    for (let row of rows) {
        await locator.getByRole('row', { name: `Select row ${row}` }).getByLabel('Select row').check();
        await page.waitForTimeout(200); 
    }
}

export async function createCollectionRelationElement(page: Page, locator: Page | Locator, relationElements : RelationCreateElement[], update: boolean = false ) {
        await openCollectionRelationElementCreate(page, locator);
        for (let relationElement of relationElements) {
            await proccessRelationElement(page, page.getByRole("dialog"), relationElement);
            await page.waitForTimeout(200);
        }
        submitCollectioRelationElementCreate(page, locator);
        if (update) {
            await page.waitForTimeout(200);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);
        }
        await page.waitForTimeout(200);
}

export async function openCollectionRelationElementCreate(page: Page, locator: Page | Locator, createButton: elementNameType ='󱪝 Create',) {
     await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('button', { name: createButton, exact: true }), /.*~template$/);
}

export async function submitCollectioRelationElementCreate(page: Page, locator: Page | Locator) {
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
     await page.waitForTimeout(200);
}

export async function updateOnDialogElement(page: Page, locator: Page | Locator = page) {
     await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
     await page.waitForTimeout(200);
}


// select all rows
export async function selecAllRowsOnTable(page: Page, locator: Page | Locator = page) {
    await locator.getByLabel('Select all rows').check();
    await page.waitForTimeout(200);
}

// remove selected items
export async function bulkRemoveOnTable(page: Page, locator: Page | Locator = page, removeButton: elementNameType = '󰌸 Remove selected', conditionDialog: boolean = true ) {
        await page.getByRole('button', { name: removeButton }).first().click();
        conditionDialog && await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
}

// delete selected items
export async function bulkDeleteOnTable(page: Page, locator: Page | Locator = page, removeButton: elementNameType = '󰗨 Delete selected', conditionDialog: boolean = true ) {
        await page.getByRole('button', { name: removeButton }).first().click();
        conditionDialog && await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
}


/// Access
// Navigate to access
export async function navigateToAccess(page: Page, menuLabel: elementNameType, regexExp: RegExp =  /.*~list$/ ) {
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: menuLabel }), regexExp);
}

// Create on access
export async function createOnAccesList(page: Page, locator: Page | Locator = page, createButton: elementNameType ='󱪝 Create', regexExp: RegExp =  /.*template$/ ) {
    await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('button', { name: createButton }), regexExp);
}

export async function submitOnAccesListCreate(page: Page, locator: Page | Locator = page, createButton: elementNameType ='󰆓 Create', regexExp: RegExp =  /.*list$/ ) {
    await apiHelper.triggerAndWaitWithRegex(page, locator.getByRole('button', { name: createButton }), regexExp);
}

// navigate to an access list element
export async function navigateToAnAccessListElement(page: Page, locator: Page | Locator, cellName: elementNameType, regexExp: RegExp =  /.*get$/ ) {
    await apiHelper.triggerAndWaitWithRegex(page, locator.getByText(cellName).first(), regexExp);
}

// update access page view
export async function updateAccessViewPage(page: Page, updateButton: elementNameType = '󰆓 Update', regexExp: RegExp =  /.*get$/ ) {
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: updateButton }), regexExp);
}

export async function backNavigation(page: Page, backButton: elementNameType = '󰁍 Back', options: BackNavigationOptions = {}) {
    const {checkNetwork = true, regexExp = /.*get$/} = options;
    if (checkNetwork) {
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: backButton }), regexExp);
    } else {
        await page.getByRole('button', { name: backButton }).click();
    }
}

export async function proccessRelationElement(page: Page, locator: Page | Locator, relationElements : RelationCreateElement) {
    switch (relationElements.type) {
        case 'string':
        case 'numeric':
            await fillPrimitiveField(locator, relationElements.name, relationElements.value);
            break;
        case 'date':
            await fillPrimitiveDate(locator, relationElements.name, relationElements.value);
            break;
        case 'boolean':
            await fillPrimitiveCheckBox(locator, relationElements.name, relationElements.value === 'true');
            break;
        case 'single':
            await fillSingleRelationElement(page, locator, relationElements.name, relationElements.value);
            break;
        default:
            break;
    }
}

// operation calls
export async function callOperationWithInput(page: Page, locator: Page | Locator, name : elementNameType, groupName?: elementNameType) {
    if (groupName) {
       await locator.getByRole('button', { name: groupName }).click(); 
    }
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: name }), /.*template$/);
}

export async function submitOperationCall(page: Page, locator: Page | Locator = page, submitButton : elementNameType = '󰅂 Submit', regExp: RegExp = /.*get$/) {
    await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: submitButton }), regExp);
}

type BackNavigationOptions = {
  checkNetwork?: boolean;
  regexExp?: RegExp;
};

type elementNameType = string | RegExp;

export interface RelationCreateElement {
    type: 'string' | 'numeric' | 'date' | 'boolean' | 'single';
    name: elementNameType;
    value: string;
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
