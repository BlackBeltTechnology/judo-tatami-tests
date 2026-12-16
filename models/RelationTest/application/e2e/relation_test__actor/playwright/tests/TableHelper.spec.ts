import { expect, test, type Page } from '@playwright/test';
import { sanitizeId } from '@judo/test-ids';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';
import { ANY, byTestId, matchingTestIds, testIds, varyingPart } from '../helpers/TestIdHelper';
import { TransferObjectATransferObject_Table } from '../helpers/visualElementIds/VisualElementIds';

const tableId = TransferObjectATransferObject_Table._id;
const tableTestId = testIds.table(tableId);
const helper = new TableHelper();

test('distinguishes an empty canonical table from a loading table', async ({ page }) => {
  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div role="grid" data-testid="${tableTestId}::grid">
        <div data-testid="${tableTestId}::loading"><span role="progressbar"></span></div>
      </div>
    </div>
    <script>setTimeout(() => document.querySelector('[data-testid$="::loading"]').remove(), 50)</script>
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
      <div role="grid" data-testid="${tableTestId}::grid">
        <div role="row" data-testid="${rowTestId}">
          <div role="gridcell" data-testid="${selectionTestId}">
            <input type="checkbox" aria-label="Select row" />
          </div>
        </div>
      </div>
    </div>
  `);

  await helper.selectRow(page, tableId, transfer);
  await expect(byTestId(page, selectionTestId).locator('input[type="checkbox"]')).toBeChecked();
});

test('reports duplicate model-field cells as a contract violation', async ({ page }) => {
  const transfer = { __identifier: 'duplicate-column-row' };
  const rowTestId = testIds.row(tableId, transfer);
  const cellTestId = testIds.cell(tableId, transfer, 'duplicateField');

  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div role="grid" data-testid="${tableTestId}::grid">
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
      <div role="grid" data-testid="${tableTestId}::grid" id="grid" style="width: 100px; height: 100px; overflow: auto">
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

/**
 * The filter panel is a modal dialog with an explicit commit control, so a
 * committed filter leaves no overlay floating above the grid and the following
 * row selection is unobstructed. This is the canonical close gesture: the
 * panel's own confirm, never Escape or a click-away.
 */
test('commits a filter through the panel and leaves the rows selectable', async ({ page }) => {
  const transfer = { __identifier: 'filtered-owner' };
  const rowTestId = testIds.row(tableId, transfer);
  const selectionTestId = testIds.cell(tableId, transfer, '__check__');

  await page.setContent(`
    <button data-testid="open-filter">Filter</button>
    <div data-testid="${testIds.filterPanel(tableId)}" hidden>
      <button data-testid="${testIds.filterAdd(tableId)}">Add new filter</button>
      <div data-testid="${testIds.filterColumn(tableId)}">
        <div data-testid="${testIds.filterColumn(tableId, 'customerName')}">Customer name</div>
      </div>
      <button data-testid="${testIds.filterConfirm(tableId)}">Apply</button>
    </div>
    <div data-testid="${tableTestId}">
      <div role="grid" data-testid="${tableTestId}::grid">
        <div role="row" data-testid="${rowTestId}">
          <div role="gridcell" data-testid="${selectionTestId}">
            <input type="checkbox" aria-label="Select row" />
          </div>
        </div>
      </div>
    </div>
    <script>
      const panel = document.querySelector('[data-testid$="::filter-panel"]');
      document.querySelector('[data-testid=open-filter]').addEventListener('click', () => {
        panel.hidden = false;
      });
      document.querySelector('[data-testid$="::filter-panel::add"]').addEventListener('click', () => {
        document.querySelector('[data-testid$="::filter-panel::column::customerName"]')
          .addEventListener('click', () => {
            const row = document.createElement('div');
            row.dataset.testid = '${testIds.filterRow(tableId, 0)}';
            row.innerHTML = '<span data-testid="${testIds.filterValue(tableId, 0)}"><input /></span>';
            panel.append(row);
          }, { once: true });
      });
      document.querySelector('[data-testid$="::filter-panel::confirm"]').addEventListener('click', () => {
        panel.hidden = true;
      });
    </script>
  `);

  await helper.applyFilter(
    page,
    new ApiHelper(),
    tableId,
    page.getByTestId('open-filter'),
    'Owner',
    { doWait: false, column: 'customerName' }
  );

  await expect(byTestId(page, testIds.filterPanel(tableId))).toBeHidden();
  await helper.selectRow(page, tableId, transfer);
  await expect(byTestId(page, selectionTestId).locator('input[type="checkbox"]')).toBeChecked();
});

// The runtime renders the canonical value testid on the input element itself,
// not on a wrapper around it; both shapes must resolve to the same editor.
test('fills the filter value when the canonical testid is on the input itself', async ({ page }) => {
  const helper = new TableHelper();
  const tableId = 'orders';

  await page.setContent(`
    <button data-testid="open-filter">Filter</button>
    <div data-testid="${testIds.filterPanel(tableId)}" hidden>
      <button data-testid="${testIds.filterAdd(tableId)}">Add new filter</button>
      <div data-testid="${testIds.filterColumn(tableId)}">
        <div data-testid="${testIds.filterColumn(tableId, 'customerName')}">Customer name</div>
      </div>
      <button data-testid="${testIds.filterConfirm(tableId)}">Apply</button>
    </div>
    <script>
      const panel = document.querySelector('[data-testid$="::filter-panel"]');
      document.querySelector('[data-testid=open-filter]').addEventListener('click', () => {
        panel.hidden = false;
      });
      document.querySelector('[data-testid$="::filter-panel::add"]').addEventListener('click', () => {
        document.querySelector('[data-testid$="::filter-panel::column::customerName"]')
          .addEventListener('click', () => {
            const row = document.createElement('div');
            row.dataset.testid = '${testIds.filterRow(tableId, 0)}';
            row.innerHTML = '<input data-testid="${testIds.filterValue(tableId, 0)}" type="text" />';
            panel.append(row);
          }, { once: true });
      });
      document.querySelector('[data-testid$="::filter-panel::confirm"]').addEventListener('click', () => {
        panel.hidden = true;
      });
    </script>
  `);

  await helper.applyFilter(
    page,
    new ApiHelper(),
    tableId,
    page.getByTestId('open-filter'),
    'Owner',
    { doWait: false, column: 'customerName' }
  );

  await expect(helper.getFilterValueInput(page, tableId)).toHaveValue('Owner');
});

// Several filter rows commit together; each row is addressed by the index it
// was added at, and operators are named by their backend identity.
test('applies several canonical filter rows in one commit', async ({ page }) => {
  const helper = new TableHelper();
  const tableId = 'orders';

  await page.setContent(`
    <button data-testid="open-filter">Filter</button>
    <div data-testid="${testIds.filterPanel(tableId)}" hidden>
      <button data-testid="${testIds.filterAdd(tableId)}">Add new filter</button>
      <div data-testid="${testIds.filterColumn(tableId)}">
        <div data-testid="${testIds.filterColumn(tableId, 'customerName')}">Customer name</div>
        <div data-testid="${testIds.filterColumn(tableId, 'status')}">Status</div>
      </div>
      <button data-testid="${testIds.filterConfirm(tableId)}">Apply</button>
    </div>
    <script>
      const panel = document.querySelector('[data-testid$="::filter-panel"]');
      const prefix = '${testIds.filterPanel(tableId)}';
      let next = 0;
      document.querySelector('[data-testid=open-filter]').addEventListener('click', () => {
        panel.hidden = false;
      });
      document.querySelector('[data-testid$="::filter-panel::add"]').addEventListener('click', () => {
        const pick = (event) => {
          const index = next++;
          const row = document.createElement('div');
          row.dataset.testid = prefix + '::row::' + index;
          row.innerHTML =
            '<div data-testid="' + prefix + '::row::' + index + '::operator">operator' +
            '  <div data-testid="' + prefix + '::row::' + index + '::operator::equal">equal</div>' +
            '</div>' +
            '<input data-testid="' + prefix + '::row::' + index + '::value" type="text" />';
          panel.append(row);
          document.querySelectorAll('[data-testid^="' + prefix + '::column::"]')
            .forEach(c => c.removeEventListener('click', pick));
        };
        document.querySelectorAll('[data-testid^="' + prefix + '::column::"]')
          .forEach(c => c.addEventListener('click', pick, { once: true }));
      });
      document.querySelector('[data-testid$="::filter-panel::confirm"]').addEventListener('click', () => {
        panel.hidden = true;
      });
    </script>
  `);

  await helper.applyFilters(
    page,
    new ApiHelper(),
    tableId,
    page.getByTestId('open-filter'),
    [
      { column: 'customerName', value: 'Owner' },
      { column: 'status', value: 'Open', operation: 'equal' },
    ],
    { doWait: false }
  );

  await expect(byTestId(page, testIds.filterValue(tableId, 0))).toHaveValue('Owner');
  await expect(byTestId(page, testIds.filterValue(tableId, 1))).toHaveValue('Open');
  await expect(byTestId(page, testIds.filterPanel(tableId))).toBeHidden();
});

test('reads a RowId back from a rendered cell and builds the row ids from it', async ({ page }) => {
  // An opaque identity with the grammar's separator in it must survive the round trip.
  const row = testIds.rowId(tableId, 'opaque::id+/=');
  const otherRow = testIds.rowId(tableId, 'other');

  await page.setContent(`
    <div data-testid="${tableTestId}">
      <div data-testid="${testIds.rowOf(row)}">
        <div data-testid="${testIds.selectionOf(row)}"><input type="checkbox" /></div>
        <div data-testid="${testIds.cellOf(row, 'name')}">Alpha</div>
        <button data-testid="${testIds.rowActionOf(row, 'view')}"></button>
        <button data-testid="${testIds.rowActionOf(row, 'delete')}"></button>
      </div>
      <div data-testid="${testIds.rowOf(otherRow)}">
        <div data-testid="${testIds.selectionOf(otherRow)}"><input type="checkbox" /></div>
        <div data-testid="${testIds.cellOf(otherRow, 'name')}">Beta</div>
      </div>
    </div>
  `);

  const resolved = await helper.resolveRenderedRowId(page, tableId, 'name', 'Alpha');
  expect(resolved).toEqual(row);
  await expect(helper.getRows(page, tableId)).toHaveCount(2);
  await expect(helper.getColumnCells(page, tableId, 'name')).toHaveText(['Alpha', 'Beta']);
  await expect(helper.getSelectionCells(page, tableId)).toHaveCount(2);
  await expect(helper.getRowActions(page, resolved)).toHaveCount(2);
  expect(await helper.rowIdOfSelection(tableId, byTestId(page, testIds.selectionOf(otherRow)))).toEqual(otherRow);
  expect(await helper.rowIdOfRow(tableId, helper.getRows(page, tableId).filter({ hasText: 'Alpha' }))).toEqual(row);
  await expect(page.locator(helper.columnCellSelector(tableId, 'name'))).toHaveCount(2);
});

test('matches a family of test ids around ANY and reads the varying part', async ({ page }) => {
  const fieldId = 'Actor/(esm/_field)/Field';
  await page.setContent(`
    <div data-testid="${testIds.enumOption(fieldId, 'RED')}"></div>
    <div data-testid="${testIds.enumOption(fieldId, 'GREEN')}"></div>
    <div data-testid="${testIds.field(fieldId)}"></div>
  `);

  const options = page.locator(matchingTestIds(testIds.enumOption(fieldId, ANY)));
  await expect(options).toHaveCount(2);
  expect(varyingPart(testIds.enumOption(fieldId, ANY), testIds.enumOption(fieldId, 'RED'))).toBe('RED');
  expect(() => varyingPart(testIds.enumOption(fieldId, ANY), testIds.field(fieldId))).toThrow();
  expect(() => matchingTestIds(testIds.field(fieldId))).toThrow();
});
