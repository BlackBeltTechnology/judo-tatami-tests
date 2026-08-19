import type { Locator, Page, Response } from '@playwright/test';
import type { TransferData } from '@judo/test-ids';
import { byTestId, testIds } from './TestIdHelper.js';
import { ApiHelper } from './ApiHelper.js';

type ScrollOptions = {
  maxScrolls?: number;
  step?: number;
};

type FilterOptions = {
  doWait?: boolean;
  responsePattern?: RegExp;
};

export class TableHelper {
  getTable(page: Page, modelTableId: string): Locator {
    return byTestId(page, testIds.table(modelTableId));
  }

  getRows(page: Page, modelTableId: string): Locator {
    return this.getTable(page, modelTableId).locator('[role="row"][data-testid]');
  }

  getRow(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    index?: number
  ): Locator {
    return byTestId(page, testIds.row(modelTableId, transfer, index));
  }

  getCell(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    column: string,
    index?: number
  ): Locator {
    return byTestId(page, testIds.cell(modelTableId, transfer, column, index));
  }

  getCellInput(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    column: string,
    index?: number
  ): Locator {
    return this.getCell(page, modelTableId, transfer, column, index).locator('input');
  }

  getSelectionCheckbox(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    index?: number
  ): Locator {
    return byTestId(page, testIds.selection(modelTableId, transfer, index)).getByRole('checkbox');
  }

  /**
   * Resolves the rendered row that carries the given value in a modeled column.
   *
   * Row identities are signed per list response, so an identity taken from one
   * response does not address a rendering produced by a later response. This
   * reads the identity back from the canonical cell test ID of the current
   * rendering, staying within the canonical grammar while remaining stable
   * across re-renders.
   */
  async resolveRenderedRowId(
    page: Page,
    modelTableId: string,
    column: string,
    value: string
  ): Promise<string> {
    const prefix = `${testIds.table(modelTableId)}::row::`;
    const suffix = `::cell::${column}`;
    const cell = this.getTable(page, modelTableId)
      .locator(`[data-testid^="${prefix}"][data-testid$="${suffix}"]`)
      .filter({ hasText: value });

    await cell.first().waitFor({ state: 'attached' });
    const cellTestId = await cell.first().getAttribute('data-testid');
    if (!cellTestId) {
      throw new Error(`no canonical ${column} cell rendered for value ${value}`);
    }
    return cellTestId.slice(0, cellTestId.length - suffix.length);
  }

  getFilterValueInput(page: Page, modelTableId: string): Locator {
    return byTestId(page, testIds.filterValue(modelTableId)).locator('input');
  }

  /**
   * Applies a single canonical value filter on the given table. The runtime
   * filter panel commits on a debounced value change (no Apply button), so the
   * helper opens the panel via the table's own filter button and fills the
   * value, optionally awaiting the domain list/range response. The panel is a
   * transient MUI popover anchored to the filter button; it stays open and can
   * float over the grid rows. The committed filter model applies to the rows
   * beneath, and `selectRow` force-checks the canonical selection cell so the
   * overlay does not block selection. Escape is avoided because it would
   * dismiss a host selector dialog, not just the panel. Column/operator default
   * to the first modeled string column with a contains operator.
   */
  async applyFilter(
    page: Page,
    apiHelper: ApiHelper,
    modelTableId: string,
    filterButton: Locator,
    value: string,
    { doWait = true, responsePattern = /.*(list|range)$/ }: FilterOptions = {}
  ): Promise<Response | undefined> {
    const panel = byTestId(page, testIds.filterPanel(modelTableId));
    if (!(await panel.count())) {
      await filterButton.click();
      await panel.waitFor({ state: 'visible' });
    }

    const input = this.getFilterValueInput(page, modelTableId);
    if (doWait) {
      const [response] = await apiHelper.triggerAndWaitWithAction(page, input.fill(value), responsePattern);
      return response;
    }
    await input.fill(value);
    return undefined;
  }

  /** Clears the canonical value filter on the given table. */
  async clearFilter(
    page: Page,
    apiHelper: ApiHelper,
    modelTableId: string,
    filterButton: Locator,
    options: FilterOptions = {}
  ): Promise<Response | undefined> {
    return this.applyFilter(page, apiHelper, modelTableId, filterButton, '', options);
  }

  async selectRow(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    options?: ScrollOptions,
    index?: number
  ): Promise<void> {
    await this.revealRow(page, modelTableId, transfer, options, index);
    const checkbox = this.getSelectionCheckbox(page, modelTableId, transfer, index);
    const count = await checkbox.count();
    if (count !== 1) {
      throw new Error(`canonical row selection matched ${count} checkboxes`);
    }
    await checkbox.check();
  }

  async expectEmpty(page: Page, modelTableId: string): Promise<void> {
    const loading = this.getTable(page, modelTableId).getByRole('progressbar');
    if (await loading.count()) {
      await loading.waitFor({ state: 'hidden' });
    }

    const count = await this.getRows(page, modelTableId).count();
    if (count !== 0) {
      throw new Error(`expected an empty canonical table, found ${count} row(s)`);
    }
  }

  revealRow(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    options?: ScrollOptions,
    index?: number
  ): Promise<Locator> {
    return this.reveal(
      this.getTable(page, modelTableId),
      this.getRow(page, modelTableId, transfer, index),
      'vertical',
      options
    );
  }

  revealCell(
    page: Page,
    modelTableId: string,
    transfer: TransferData,
    column: string,
    options?: ScrollOptions,
    index?: number
  ): Promise<Locator> {
    return this.reveal(
      this.getTable(page, modelTableId),
      this.getCell(page, modelTableId, transfer, column, index),
      'both',
      options
    );
  }

  private async reveal(
    table: Locator,
    target: Locator,
    axis: 'vertical' | 'both',
    { maxScrolls = 20, step = 250 }: ScrollOptions = {}
  ): Promise<Locator> {
    const grid = table.getByRole('grid');
    if (await grid.count() !== 1) {
      throw new Error('canonical table must expose exactly one grid');
    }

    for (let attempt = 0; attempt <= maxScrolls; attempt += 1) {
      const count = await target.count();
      if (count > 1) {
        throw new Error(`canonical selector matched ${count} elements`);
      }
      if (count === 1) {
        await target.scrollIntoViewIfNeeded();
        return target;
      }
      if (attempt === maxScrolls) {
        break;
      }

      const moved = await grid.evaluate((root, scroll) => {
        const elements = [root, ...root.querySelectorAll<HTMLElement>('*')];
        const canScroll = (element: HTMLElement, direction: 'horizontal' | 'vertical') => {
          const style = getComputedStyle(element);
          const overflow = direction === 'horizontal' ? style.overflowX : style.overflowY;
          const permitsScroll = overflow === 'auto' || overflow === 'scroll' || overflow === 'hidden';
          return direction === 'horizontal'
            ? permitsScroll && element.scrollWidth > element.clientWidth
            : permitsScroll && element.scrollHeight > element.clientHeight;
        };
        let changed = false;

        for (const direction of scroll.axis === 'both'
          ? (['horizontal', 'vertical'] as const)
          : (['vertical'] as const)) {
          const element = elements.find(candidate => canScroll(candidate, direction));
          if (!element) {
            continue;
          }
          const before = direction === 'horizontal' ? element.scrollLeft : element.scrollTop;
          if (direction === 'horizontal') {
            element.scrollLeft += scroll.step;
          } else {
            element.scrollTop += scroll.step;
          }
          const after = direction === 'horizontal' ? element.scrollLeft : element.scrollTop;
          changed ||= after !== before;
        }

        return new Promise<boolean>(resolve => requestAnimationFrame(() => resolve(changed)));
      }, { axis, step });

      if (!moved) {
        break;
      }
    }

    throw new Error(`canonical selector did not attach after ${maxScrolls} bounded scroll(s)`);
  }
}
