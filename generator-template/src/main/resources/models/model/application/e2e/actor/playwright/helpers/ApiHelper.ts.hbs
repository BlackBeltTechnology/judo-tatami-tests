import { type Locator, type Page, type Response } from '@playwright/test';
import { resolveTransferId, type TransferData } from '@judo/test-ids';
import { E2E_TARGET } from './E2ETarget.js';

export class ApiHelper {
  private isActorApiResponse(page: Page, response: Response): boolean {
    const pageOrigin = new URL(page.url()).origin;
    const responseUrl = new URL(response.url());
    return responseUrl.origin === pageOrigin && responseUrl.pathname.startsWith(E2E_TARGET.apiPath);
  }

  triggerAndWait(page: Page, locator: Locator): Promise<[Response, void]> {
    return Promise.all([
      page.waitForResponse(response => this.isActorApiResponse(page, response)),
      locator.click()
    ]);
  }

  triggerAndWaitWithRegex(page: Page, locator: Locator, regex: RegExp): Promise<[Response, void]> {
    return Promise.all([
      page.waitForResponse(response =>
        this.isActorApiResponse(page, response) && regex.test(response.url())
      ),
      locator.click()
    ]);
  }

  triggerAndWaitWithAction(page: Page, action: Promise<void>, regex: RegExp): Promise<[Response, void]> {
    return Promise.all([
      page.waitForResponse(response =>
        this.isActorApiResponse(page, response) && regex.test(response.url())
      ),
      action
    ]);
  }

  gotoWithWait(page: Page, url = ''): Promise<Response | null> {
    return page.goto(url, { waitUntil: 'networkidle' });
  }

  async getTransfer(response: Response, field: string, value: unknown): Promise<TransferData> {
    const body: unknown = await response.json();
    if (!Array.isArray(body) || body.some(item => !item || typeof item !== 'object')) {
      throw new Error('expected a transfer array response');
    }

    const matches = (body as TransferData[]).filter(transfer => transfer[field] === value);
    if (matches.length !== 1) {
      const seen = (body as TransferData[]).map(transfer => String(transfer[field])).join(', ');
      throw new Error(
        `expected one transfer with ${field}=${String(value)}, found ${matches.length} ` +
        `in ${response.url()} [${body.length} row(s): ${seen}]`
      );
    }
    if (!resolveTransferId(matches[0])) {
      throw new Error('matched transfer has no canonical identity');
    }
    return matches[0];
  }
}
