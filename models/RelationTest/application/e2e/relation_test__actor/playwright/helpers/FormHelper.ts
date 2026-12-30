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

  /**
   * Selects an enumeration member on a modeled combo field.
   *
   * MUI renders the option list into a portal, so the option is addressed by
   * its own canonical identity rather than through the field root. The combo
   * is opened through the field root because the opening control may sit on
   * the wrapper rather than on the inner input element.
   */
  async selectEnum(page: Page, fieldId: string, value: string): Promise<void> {
    const option = byTestId(page, testIds.enumOption(fieldId, value));
    if (!(await option.isVisible())) {
      await byTestId(page, testIds.field(fieldId)).click();
    }
    await option.click();
  }

  /** Fills a modeled field and waits until the debounced value is committed. */
  async setValue(page: Page, fieldId: string, value: string): Promise<void> {
    const input = this.getInput(page, fieldId);
    await input.fill(value);
    await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  }

  /**
   * Enters a date, datetime or time value from the keyboard through the field
   * root. Sectioned pickers expose `::input` only as a hidden value input, so
   * `fill()` does not work there. Select-all fixes the start section regardless
   * of where the click lands. An empty `display` clears the field.
   *
   * ponytail: digit order equals section order only under the pinned `en-US`
   * locale; add a locale-aware digit order when a non-English model gets specs.
   */
  async setTemporalValue(page: Page, fieldId: string, display: string): Promise<void> {
    await byTestId(page, testIds.field(fieldId)).click();
    await page.keyboard.press('ControlOrMeta+A');
    const digits = display.replace(/\D/g, '');
    if (digits) {
      await page.keyboard.type(digits);
    } else {
      await page.keyboard.press('Backspace');
    }
    await page.keyboard.press('Tab');
    await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  }
}
