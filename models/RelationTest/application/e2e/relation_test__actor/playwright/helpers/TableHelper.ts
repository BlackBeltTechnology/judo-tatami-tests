import { test, expect, type Page, Locator } from '@playwright/test';

export class TableHelper {
    getRow(locator: Page | Locator, nth: number) {
        return locator.getByRole('row').nth(nth);
    }

    getRows(page: Page) {
        return page.locator('div[role="row"][aria-selected="false"]');
    }

    getCell(locator: Locator, cellName: string) {
        return locator.locator(` > div[data-field="${cellName}"]`);
    }

    getCellInput(locator: Locator, cellName: string) {
        return locator.locator(` > div[data-field="${cellName}"] div input`);
    }

    getSortButton(page: Page, cellName: string) {
        return this.getRow(page, 0).locator(` > div[data-field="${cellName}"] button[aria-label="Sort"]`);
    }
}
