import type { Locator, Page } from '@playwright/test';
import { byTestId, testIds } from './TestIdHelper.js';

/**
 * Both frontend engines commit text input through a debounce timer. Neither
 * engine flushes the pending value on blur or on focus loss, so a value typed
 * immediately before an action is only part of the submitted payload once the
 * debounce window has elapsed. This is shared product behaviour, not an engine
 * divergence, so the wait is expressed once here instead of in every spec.
 */
export const DEBOUNCED_INPUT_COMMIT_MS = 1200;

export class FormHelper {
  getInput(page: Page, fieldId: string): Locator {
    return byTestId(page, testIds.input(fieldId));
  }

  /** Fills a modeled field and waits until the debounced value is committed. */
  async setValue(page: Page, fieldId: string, value: string): Promise<void> {
    const input = this.getInput(page, fieldId);
    await input.fill(value);
    await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  }
}
