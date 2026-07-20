import { expect, test, type Page } from '@playwright/test';
import { sanitizeId } from '@judo/test-ids';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import { TransferObjectATransferObject_Table } from '../helpers/visualElementIds/VisualElementIds';

const tableId = TransferObjectATransferObject_Table._id;
const tableTestId = testIds.table(tableId);
const helper = new TableHelper();

test('distinguishes an empty canonical table from a loading table', async ({ page }) => {
  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div role="progressbar"></div>
      <div role="grid"></div>
    </div>
    <script>setTimeout(() => document.querySelector('[role=progressbar]').remove(), 50)</script>
  `);

  await helper.expectEmpty(page, tableId);
  await expect(helper.getRows(page, tableId)).toHaveCount(0);
});

test('uses the model field token and keeps opaque column tokens intact', () => {
  const transfer = { __identifier: 'customer-1' };

  expect(testIds.cell(tableId, transfer, 'customerName')).toContain('::cell::customerName');
  expect(testIds.cell(tableId, transfer, 'opaque::+/=()')).toContain('::cell::opaque::+/=()');
  expect(testIds.cell(tableId, transfer, 'customerName')).not.toContain('Customer name');
});

test('checks the selection box within one exact canonical row', async ({ page }) => {
  const transfer = { __identifier: 'selected-row' };
  const rowTestId = testIds.row(tableId, transfer);
  const selectionTestId = testIds.cell(tableId, transfer, '__check__');

  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div role="grid">
        <div role="row" data-testid="${rowTestId}">
          <div role="gridcell" data-testid="${selectionTestId}">
            <input type="checkbox" aria-label="Select row" />
          </div>
        </div>
      </div>
    </div>
  `);

  await helper.selectRow(page, tableId, transfer);
  await expect(byTestId(page, selectionTestId).getByRole('checkbox')).toBeChecked();
});

test('reports duplicate model-field cells as a contract violation', async ({ page }) => {
  const transfer = { __identifier: 'duplicate-column-row' };
  const rowTestId = testIds.row(tableId, transfer);
  const cellTestId = testIds.cell(tableId, transfer, 'duplicateField');

  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div role="grid">
        <div role="row" data-testid="${rowTestId}">
          <div role="gridcell" data-testid="${cellTestId}"></div>
          <div role="gridcell" data-testid="${cellTestId}"></div>
        </div>
      </div>
    </div>
  `);

  await expect(helper.getCell(page, tableId, transfer, 'duplicateField')).toHaveCount(2);
  await expect(helper.getCell(page, tableId, transfer, 'duplicateField')).not.toHaveCount(1);
});

test('preserves opaque navigation paths and reports duplicate paths', async ({ page }) => {
  const opaquePath = 'Actor/(esm/_nav::+/=())/AccessMenuNavigationItemTable';
  const otherPath = 'Actor/(esm/_nav--+/=())/AccessMenuNavigationItemTable';
  const opaqueTestId = testIds.navigation(opaquePath);
  const otherTestId = testIds.navigation(otherPath);

  expect(opaqueTestId).not.toBe(otherTestId);
  await page.setContent(`
    <nav data-testid="desktop-nav"><button data-testid="${opaqueTestId}"></button></nav>
    <nav data-testid="mobile-nav"><button data-testid="${opaqueTestId}"></button></nav>
  `);

  await expect(byTestId(page, opaqueTestId)).toHaveCount(2);
  await expect(byTestId(page, 'desktop-nav').getByTestId(opaqueTestId)).toHaveCount(1);
  await expect(byTestId(page, 'mobile-nav').getByTestId(opaqueTestId)).toHaveCount(1);
});

test('uses the post-sanitization transfer token as one exact string', () => {
  const sanitized = sanitizeId('signed::value+/=()');
  const rowTestId = testIds.row(tableId, { __signedIdentifier: sanitized });

  expect(sanitized).toBe('signed-value-');
  expect(rowTestId).toBe(`${tableTestId}::row::${sanitized}`);
});

test('finds a filtered row after bounded vertical virtualization', async ({ page }) => {
  const transfer = { __identifier: 'filtered-row' };
  const rowTestId = testIds.row(tableId, transfer);

  await setVirtualGrid(page, `
    const row = document.createElement('div');
    row.role = 'row';
    row.dataset.testid = '${rowTestId}';
    row.textContent = 'Filtered row';
    content.append(row);
  `, 'grid.scrollTop >= 300');

  await expect(await helper.revealRow(page, tableId, transfer, { maxScrolls: 5, step: 100 })).toHaveCount(1);
});

test('finds an off-screen column after bounded horizontal virtualization', async ({ page }) => {
  const transfer = { __identifier: 'visible-row' };
  const rowTestId = testIds.row(tableId, transfer);
  const cellTestId = testIds.cell(tableId, transfer, 'offscreenColumn');

  await setVirtualGrid(page, `
    const row = document.getElementById('row');
    const cell = document.createElement('div');
    cell.role = 'gridcell';
    cell.dataset.testid = '${cellTestId}';
    row.append(cell);
  `, 'grid.scrollLeft >= 300', `<div role="row" data-testid="${rowTestId}" id="row"></div>`);

  await expect(
    await helper.revealCell(page, tableId, transfer, 'offscreenColumn', { maxScrolls: 5, step: 100 })
  ).toHaveCount(1);
});

test('finds a doubly-virtualized cell with one bounded both-axes search', async ({ page }) => {
  const transfer = { __identifier: 'both-axes-row' };
  const rowTestId = testIds.row(tableId, transfer);
  const cellTestId = testIds.cell(tableId, transfer, 'bothAxesColumn');

  await setVirtualGrid(page, `
    const row = document.createElement('div');
    row.role = 'row';
    row.dataset.testid = '${rowTestId}';
    const cell = document.createElement('div');
    cell.role = 'gridcell';
    cell.dataset.testid = '${cellTestId}';
    row.append(cell);
    content.append(row);
  `, 'grid.scrollTop >= 300 && grid.scrollLeft >= 300');

  await expect(
    await helper.revealCell(page, tableId, transfer, 'bothAxesColumn', { maxScrolls: 5, step: 100 })
  ).toHaveCount(1);
});

test('fails after the bounded scroll budget without a positional fallback', async ({ page }) => {
  const transfer = { __identifier: 'missing-row' };

  await setVirtualGrid(page, '', 'false');

  await expect(helper.revealRow(page, tableId, transfer, { maxScrolls: 2, step: 100 })).rejects.toThrow(
    'canonical selector did not attach after 2 bounded scroll(s)'
  );
});

async function setVirtualGrid(
  page: Page,
  mount: string,
  condition: string,
  initialContent = ''
) {
  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div role="grid" id="grid" style="width: 100px; height: 100px; overflow: auto">
        <div id="content" style="width: 500px; height: 500px">${initialContent}</div>
      </div>
    </div>
    <script>
      const grid = document.getElementById('grid');
      const content = document.getElementById('content');
      let mounted = false;
      grid.addEventListener('scroll', () => {
        if (!mounted && ${condition}) {
          mounted = true;
          ${mount}
        }
      });
    </script>
  `);
}
