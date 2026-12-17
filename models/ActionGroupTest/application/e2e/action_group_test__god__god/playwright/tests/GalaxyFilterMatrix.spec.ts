import { expect, test, type Page, type Response } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { DEBOUNCED_INPUT_COMMIT_MS, FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import { NavigationItems, ViewGalaxyForm, ViewGalaxyTable } from '../helpers/visualElementIds/VisualElementIds';

/**
 * Engine-neutral filter matrix for the ActionGroupTest God actor, replacing the
 * legacy `String filters (eq, neq, like, matches)` and `Number filters` cases of
 * GodGalaxiesAccessTablePage.spec.ts, which drove the panel through
 * accessible-name option labels ('Like', 'Not equal') and positional
 * `operationNth` / `valueNth` indexes.
 *
 * Three things make this shareable now:
 *  - the runtime offers the modeled backend operator vocabulary (`like`, `equal`,
 *    `notEqual`, `matches`, …) instead of engine-specific tokens,
 *  - every operator option carries a canonical `::operator::<operation>` role,
 *    so the spec never matches a translated label (React renders 'Not equal',
 *    the runtime renders 'notEqual'), and
 *  - filter rows are addressable by index (`::row::<n>::operator` / `::value`),
 *    which the matrix needs because it filters the SAME attribute twice: a
 *    shared prefix narrows the dataset, then a second row applies the operator
 *    under test.
 *
 * No icon-glyph, accessible-name or positional locators, and no engine branches.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = ViewGalaxyTable.table.table;
const form = ViewGalaxyForm.form;
const panel = testIds.filterPanel(listTable._id);

/** Distinct suffixes ordered so string comparison operators have a stable pivot. */
const SUFFIXES = ['#A', '#AA', '#AAA', '#B', '#C', '#D'] as const;

async function openList(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
}

async function createGalaxy(page: Page, name: string): Promise<void> {
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await forms.setValue(page, form.constellation.id, 'Aries');
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(response.status()).toBe(200);
}

/** Same as createGalaxy, plus a magnitude so numeric operators have an operand. */
async function createGalaxyWithMagnitude(page: Page, name: string, magnitude: string): Promise<void> {
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await forms.setValue(page, form.constellation.id, 'Aries');
  if (magnitude !== '') {
    await forms.setValue(page, form.magnitude.id, magnitude);
  }
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(response.status()).toBe(200);
}

test('reads created primitive values through canonical row cells', async ({ page }) => {
  const name = `Loaded-${Date.now()}`;
  await openList(page);
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await byTestId(page, testIds.field(form.real.id)).locator('input').check();
  await forms.setValue(page, form.constellation.id, 'Aries');
  await forms.setValue(page, form.originOfName.id, 'Origin');
  await byTestId(page, testIds.field(form.nakedEye.id)).locator('input').check();
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(response.status()).toBe(200);

  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await byTestId(page, testIds.filterAdd(listTable._id)).click();
  await byTestId(page, testIds.filterColumn(listTable._id, 'name')).click();
  await byTestId(page, testIds.filterValue(listTable._id)).fill(name);
  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await api.captureLastResponse(page, () => byTestId(page, testIds.filterConfirm(listTable._id)).click(), /~list$/);

  const rowId = await tables.resolveRenderedRowId(page, listTable._id, 'name', name);
  await expect(byTestId(page, testIds.cellOf(rowId, 'name'))).toHaveText(name);
  await expect(byTestId(page, testIds.cellOf(rowId, 'constellation'))).toHaveText('Aries');
  for (const column of ['real', 'nakedEye', 'magnitude']) {
    await expect(byTestId(page, testIds.cellOf(rowId, column))).toHaveCount(1);
  }
});

/** Picks a backend operator on one filter row through its canonical option role. */
async function chooseOperator(page: Page, index: number, operation: string): Promise<void> {
  await byTestId(page, testIds.filterOperator(listTable._id, index)).click();
  await byTestId(page, testIds.filterOperatorOption(listTable._id, index, operation)).click();
}

async function addRow(page: Page, attributeName: string): Promise<void> {
  await byTestId(page, testIds.filterAdd(listTable._id)).click();
  await byTestId(page, testIds.filterColumn(listTable._id, attributeName)).click();
}

/**
 * Applies `name LIKE <prefix>` on row 0 plus `name <operation> <value>` on
 * row 1, then returns the rendered name cells so the caller asserts the match
 * set rather than a row count that seeded data could shift.
 */
async function applyMatrix(
  page: Page,
  prefix: string,
  operation: string,
  value: string,
  expected: number
): Promise<string[]> {
  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await expect(byTestId(page, panel)).toHaveCount(1);

  await addRow(page, 'name');
  await chooseOperator(page, 0, 'like');
  await byTestId(page, testIds.filterValue(listTable._id, 0)).fill(prefix);

  await addRow(page, 'name');
  await chooseOperator(page, 1, operation);
  await byTestId(page, testIds.filterValue(listTable._id, 1)).fill(value);

  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  // The reloaded collection is only eventually consistent with the committed
  // filter model, so the match set is polled instead of read once.
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.filterConfirm(listTable._id)).click(),
    /~list$/
  );

  const cells = tables.getColumnCells(page, listTable._id, 'name');
  await expect(byTestId(page, panel)).toHaveCount(0);
  await expect(cells).toHaveCount(expected, { timeout: 20_000 });
  return (await cells.allInnerTexts()).map(text => text.trim()).sort();
}

test('narrows the galaxy list through two canonical filter rows on the same attribute', async ({ page }) => {
  test.setTimeout(120_000);
  const prefix = `Matrix-${Date.now()}`;
  await openList(page);
  for (const suffix of SUFFIXES) {
    await createGalaxy(page, `${prefix}${suffix}`);
  }

  // LIKE on the second row keeps the three '#A*' records of the prefixed set.
  expect(await applyMatrix(page, prefix, 'like', '#A', 3)).toEqual(
    [`${prefix}#A`, `${prefix}#AA`, `${prefix}#AAA`].sort()
  );
});

test('applies the canonical equal and notEqual operators to the same attribute', async ({ page }) => {
  // Six creates plus two full filter cycles, each waiting out the input
  // debounce, do not fit the default per-test budget.
  test.setTimeout(120_000);
  const prefix = `Matrix-${Date.now()}`;
  await openList(page);
  for (const suffix of SUFFIXES) {
    await createGalaxy(page, `${prefix}${suffix}`);
  }

  const target = `${prefix}#A`;
  expect(await applyMatrix(page, prefix, 'equal', target, 1)).toEqual([target]);

  await openList(page);
  const remaining = await applyMatrix(page, prefix, 'notEqual', target, SUFFIXES.length - 1);
  expect(remaining).not.toContain(target);
  expect(remaining).not.toContain(target);
});

test('removes one filter row through its canonical remove role', async ({ page }) => {
  const prefix = `Matrix-${Date.now()}`;
  await openList(page);
  await createGalaxy(page, `${prefix}#A`);
  await createGalaxy(page, `${prefix}#B`);

  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await addRow(page, 'name');
  await chooseOperator(page, 0, 'like');
  await byTestId(page, testIds.filterValue(listTable._id, 0)).fill(prefix);
  await addRow(page, 'name');
  await chooseOperator(page, 1, 'equal');
  await byTestId(page, testIds.filterValue(listTable._id, 1)).fill(`${prefix}#A`);

  // Dropping the narrowing row leaves the prefix filter alone, and the rows
  // re-index so the survivor answers to row 0.
  await byTestId(page, testIds.filterRemove(listTable._id, 1)).click();
  await expect(byTestId(page, testIds.filterRow(listTable._id, 1))).toHaveCount(0);
  await expect(byTestId(page, testIds.filterValue(listTable._id, 0))).toHaveValue(prefix);

  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await api.captureLastResponse(page, () => byTestId(page, testIds.filterConfirm(listTable._id)).click(), /~list$/);

  const cells = tables.getColumnCells(page, listTable._id, 'name');
  await expect(cells).toHaveCount(2, { timeout: 20_000 });
  expect((await cells.allInnerTexts()).map(t => t.trim()).sort()).toEqual(
    [`${prefix}#A`, `${prefix}#B`].sort()
  );
});

/**
 * Numeric variant of applyMatrix: a `name LIKE <prefix>` row scopes the dataset
 * to this test's records, and row 1 carries the numeric operator under test.
 * `isEmpty`/`isNotEmpty` take no operand, so no value is typed for them.
 */
async function applyNumericMatrix(
  page: Page,
  prefix: string,
  operation: string,
  value: string,
  expected: number
): Promise<string[]> {
  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await expect(byTestId(page, panel)).toHaveCount(1);

  await addRow(page, 'name');
  await chooseOperator(page, 0, 'like');
  await byTestId(page, testIds.filterValue(listTable._id, 0)).fill(prefix);

  await addRow(page, 'magnitude');
  await chooseOperator(page, 1, operation);
  if (value !== '') {
    await byTestId(page, testIds.filterValue(listTable._id, 1)).fill(value);
  } else {
    // A unary operator drops its value editor.
    await expect(byTestId(page, testIds.filterValue(listTable._id, 1))).toHaveCount(0);
  }

  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await api.captureLastResponse(page, () => byTestId(page, testIds.filterConfirm(listTable._id)).click(), /~list$/);

  const cells = tables.getColumnCells(page, listTable._id, 'name');
  await expect(byTestId(page, panel)).toHaveCount(0);
  await expect(cells).toHaveCount(expected, { timeout: 20_000 });
  return (await cells.allInnerTexts()).map(text => text.trim()).sort();
}

test('applies the canonical numeric comparison operators', async ({ page }) => {
  // Six creates plus four filter cycles, each waiting out the input debounce.
  test.setTimeout(180_000);
  const prefix = `Numeric-${Date.now()}`;
  await openList(page);

  // Magnitudes chosen so every comparison has a distinct, non-empty answer, and
  // one record is left without a magnitude for the emptiness operators.
  const seeded: [string, string][] = [
    ['#A', '-5'],
    ['#B', '-2'],
    ['#C', '4.1'],
    ['#D', '5'],
    ['#E', '6.5'],
    ['#F', ''],
  ];
  for (const [suffix, magnitude] of seeded) {
    await createGalaxyWithMagnitude(page, `${prefix}${suffix}`, magnitude);
  }

  expect(await applyNumericMatrix(page, prefix, 'equal', '4.1', 1)).toEqual([`${prefix}#C`]);

  await openList(page);
  expect(await applyNumericMatrix(page, prefix, 'lessThan', '4.1', 2)).toEqual(
    [`${prefix}#A`, `${prefix}#B`].sort()
  );

  await openList(page);
  expect(await applyNumericMatrix(page, prefix, 'lessOrEqual', '4.1', 3)).toEqual(
    [`${prefix}#A`, `${prefix}#B`, `${prefix}#C`].sort()
  );

  await openList(page);
  expect(await applyNumericMatrix(page, prefix, 'greaterThan', '4.1', 2)).toEqual(
    [`${prefix}#D`, `${prefix}#E`].sort()
  );
});

test('applies the canonical emptiness operators, which take no operand', async ({ page }) => {
  test.setTimeout(120_000);
  const prefix = `Empty-${Date.now()}`;
  await openList(page);

  await createGalaxyWithMagnitude(page, `${prefix}#A`, '-5');
  await createGalaxyWithMagnitude(page, `${prefix}#B`, '4.1');
  await createGalaxyWithMagnitude(page, `${prefix}#C`, '');

  expect(await applyNumericMatrix(page, prefix, 'isNotEmpty', '', 2)).toEqual(
    [`${prefix}#A`, `${prefix}#B`].sort()
  );

  await openList(page);
  expect(await applyNumericMatrix(page, prefix, 'isEmpty', '', 1)).toEqual([`${prefix}#C`]);
});

/** Reads the rendered name column top-to-bottom, preserving row order. */
async function renderedNames(page: Page): Promise<string[]> {
  const cells = tables.getColumnCells(page, listTable._id, 'name');
  return (await cells.allInnerTexts()).map(text => text.trim());
}

/** Whether the list request behind `response` sorts by name, ascending. */
function requestsNameAscending(response: Response): boolean {
  const body: unknown = response.request().postDataJSON();
  if (typeof body !== 'object' || body === null || !('_orderBy' in body) || !Array.isArray(body._orderBy)) {
    return false;
  }
  const [first]: unknown[] = body._orderBy;
  return (
    typeof first === 'object' &&
    first !== null &&
    'attribute' in first &&
    first.attribute === 'name' &&
    'descending' in first &&
    first.descending === false
  );
}

test('sorts the list through the canonical column header role', async ({ page }) => {
  // Replaces the legacy sort case, which clicked the MUI
  // `.MuiDataGrid-columnHeaderTitle` class — an implementation detail neither
  // engine promises. The header now carries `table::<id>::header::<column>`.
  test.setTimeout(120_000);
  const prefix = `Sort-${Date.now()}`;
  await openList(page);

  for (const suffix of ['#B', '#A', '#C']) {
    await createGalaxyWithMagnitude(page, `${prefix}${suffix}`, '1');
  }

  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await addRow(page, 'name');
  await chooseOperator(page, 0, 'like');
  await byTestId(page, testIds.filterValue(listTable._id, 0)).fill(prefix);
  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await api.captureLastResponse(page, () => byTestId(page, testIds.filterConfirm(listTable._id)).click(), /~list$/);
  await expect(byTestId(page, panel)).toHaveCount(0);

  const ascending = [`${prefix}#A`, `${prefix}#B`, `${prefix}#C`];
  const descending = [...ascending].reverse();
  const header = byTestId(page, testIds.columnHeader(listTable._id, 'name'));

  // The header cycles asc -> desc -> unsorted, and where the cycle starts is
  // engine-specific (a model default sort starts it at asc). The unsorted state
  // can render A,B,C by chance, so the stop condition is the sort the click
  // requested, not the rendered order.
  let reachedAscending = false;
  for (let click = 0; click < 3 && !reachedAscending; click++) {
    const response = await api.captureLastResponse(page, () => header.click(), /~list$/);
    reachedAscending = requestsNameAscending(response);
  }
  expect(reachedAscending, 'ascending order within one sort cycle').toBe(true);
  await expect.poll(() => renderedNames(page), { timeout: 20_000 }).toEqual(ascending);

  // The next click flips the direction; the same handle serves both.
  await api.captureLastResponse(page, () => header.click(), /~list$/);
  await expect.poll(() => renderedNames(page), { timeout: 20_000 }).toEqual(descending);
});
