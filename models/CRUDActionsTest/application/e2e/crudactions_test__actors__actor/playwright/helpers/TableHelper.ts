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
  /** Modeled attribute to filter; required by `applyFilter`. */
  column?: string;
};

/**
 * One row of the filter panel.
 *
 * `operation` names the backend operator (`like`, `equal`, …) rather than its
 * translated label, which differs per engine and per locale. `kind` selects
 * how the value is entered: a free-text editor is filled, an enum editor is
 * opened and its canonical option picked.
 */
type FilterSpec = {
  column: string;
  value: string;
  operation?: string;
  kind?: 'text' | 'enum';
};

export class TableHelper {
  getTable(page: Page, modelTableId: string): Locator {
    return byTestId(page, testIds.table(modelTableId));
  }

  getRows(page: Page, modelTableId: string): Locator {
    // A row is the canonical `::row::<id>` id itself, not one of its `::cell::`
    // or `::action::` descendants, which share the prefix.
    const prefix = `${testIds.table(modelTableId)}::row::`;
    return this.getTable(page, modelTableId)
      .locator(`[data-testid^="${prefix}"]:not([data-testid*="::cell::"]):not([data-testid*="::action::"])`);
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
    return byTestId(page, testIds.selection(modelTableId, transfer, index)).locator('input[type="checkbox"]');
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

    // The value must identify exactly one rendered row; an ambiguous value is a
    // test-data defect, not something to resolve by position.
    await cell.waitFor({ state: 'attached' });
    const cellTestId = await cell.getAttribute('data-testid');
    if (!cellTestId) {
      throw new Error(`no canonical ${column} cell rendered for value ${value}`);
    }
    return cellTestId.slice(0, cellTestId.length - suffix.length);
  }

  getFilterValueInput(page: Page, modelTableId: string): Locator {
    // The canonical value testid may sit on the input itself or on a wrapper
    // around it, depending on the field editor the column type renders.
    const id = testIds.filterValue(modelTableId);
    return page.locator(`input[data-testid="${id}"], [data-testid="${id}"] input`);
  }

  /**
   * Applies a single canonical value filter on the given table.
   *
   * The filter panel is a modal dialog: it holds explicitly added rows and
   * commits them on its own confirm control. Committing closes the panel, so
   * it never floats over the grid and a subsequent `selectRow` addresses
   * unobstructed rows. The panel is closed by its canonical confirm/cancel
   * control rather than by Escape or a click-away, which would also dismiss a
   * host selector dialog.
   *
   * `column` names the modeled attribute to filter.
   */
  async applyFilter(
    page: Page,
    apiHelper: ApiHelper,
    modelTableId: string,
    filterButton: Locator,
    value: string,
    { doWait = true, responsePattern = /.*(list|range)$/, column }: FilterOptions = {}
  ): Promise<Response | undefined> {
    const panel = byTestId(page, testIds.filterPanel(modelTableId));
    if (!(await panel.isVisible())) {
      await filterButton.click();
      await panel.waitFor({ state: 'visible' });
    }

    const row = byTestId(page, testIds.filterRow(modelTableId, 0));
    if (!(await row.count())) {
      if (!column) {
        throw new Error('applyFilter needs an explicit column; a positional default is not part of the contract');
      }
      await byTestId(page, testIds.filterAdd(modelTableId)).click();
      await byTestId(page, testIds.filterColumn(modelTableId, column)).click();
      await row.waitFor({ state: 'visible' });
    }

    await this.getFilterValueInput(page, modelTableId).fill(value);

    const commit = byTestId(page, testIds.filterConfirm(modelTableId)).click();
    if (doWait) {
      const [response] = await apiHelper.triggerAndWaitWithAction(page, commit, responsePattern);
      await panel.waitFor({ state: 'hidden' });
      return response;
    }
    await commit;
    await panel.waitFor({ state: 'hidden' });
    return undefined;
  }

  /**
   * Applies several canonical filter rows on the given table in one commit.
   *
   * Each spec adds its own row and addresses that row by index, so the panel's
   * rows never depend on rendering order beyond the order they were added in.
   * Existing rows are removed first, making the resulting filter set exactly
   * the requested one regardless of what the panel held before.
   */
  async applyFilters(
    page: Page,
    apiHelper: ApiHelper,
    modelTableId: string,
    filterButton: Locator,
    filters: FilterSpec[],
    { doWait = true, responsePattern = /.*(list|range)$/ }: FilterOptions = {}
  ): Promise<Response | undefined> {
    if (!filters.length) {
      throw new Error('applyFilters needs at least one filter');
    }

    const panel = byTestId(page, testIds.filterPanel(modelTableId));
    if (!(await panel.isVisible())) {
      await filterButton.click();
      await panel.waitFor({ state: 'visible' });
    }

    const stale = byTestId(page, testIds.filterRemove(modelTableId, 0));
    while (await stale.count()) {
      await stale.click();
    }

    for (const [index, filter] of filters.entries()) {
      await byTestId(page, testIds.filterAdd(modelTableId)).click();
      await byTestId(page, testIds.filterColumn(modelTableId, filter.column)).click();
      const row = byTestId(page, testIds.filterRow(modelTableId, index));
      await row.waitFor({ state: 'visible' });

      if (filter.operation) {
        await byTestId(page, testIds.filterOperator(modelTableId, index)).click();
        await byTestId(
          page,
          testIds.filterOperatorOption(modelTableId, index, filter.operation)
        ).click();
      }

      const valueId = testIds.filterValue(modelTableId, index);
      if (filter.kind === 'enum') {
        await byTestId(page, valueId).click();
        await byTestId(page, `${valueId}::option::${filter.value}`).click();
      } else {
        await page
          .locator(`input[data-testid="${valueId}"], [data-testid="${valueId}"] input`)
          .fill(filter.value);
      }
    }

    const commit = byTestId(page, testIds.filterConfirm(modelTableId)).click();
    if (doWait) {
      const [response] = await apiHelper.triggerAndWaitWithAction(page, commit, responsePattern);
      await panel.waitFor({ state: 'hidden' });
      return response;
    }
    await commit;
    await panel.waitFor({ state: 'hidden' });
    return undefined;
  }

  /**
   * Clears the canonical value filter on the given table by removing its row
   * and committing the emptied panel.
   */
  async clearFilter(
    page: Page,
    apiHelper: ApiHelper,
    modelTableId: string,
    filterButton: Locator,
    { doWait = true, responsePattern = /.*(list|range)$/ }: FilterOptions = {}
  ): Promise<Response | undefined> {
    const panel = byTestId(page, testIds.filterPanel(modelTableId));
    if (!(await panel.isVisible())) {
      await filterButton.click();
      await panel.waitFor({ state: 'visible' });
    }

    const remove = byTestId(page, testIds.filterRemove(modelTableId, 0));
    while (await remove.count()) {
      await remove.click();
    }

    const commit = byTestId(page, testIds.filterConfirm(modelTableId)).click();
    if (doWait) {
      const [response] = await apiHelper.triggerAndWaitWithAction(page, commit, responsePattern);
      await panel.waitFor({ state: 'hidden' });
      return response;
    }
    await commit;
    await panel.waitFor({ state: 'hidden' });
    return undefined;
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
    // ponytail: structural selector under the canonical table root (D8) until
    // both engines emit table::<id>::loading (task 4.9).
    const loading = this.getTable(page, modelTableId).locator('[role="progressbar"]');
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
    // ponytail: structural selector under the canonical table root (D8) until
    // the React template emits table::<id>::grid (task 4.9).
    const grid = table.locator('[role="grid"]');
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
