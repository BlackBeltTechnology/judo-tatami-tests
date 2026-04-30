import { Locator, expect, type Page } from '@playwright/test';

export class ApiHelper {
    regex : RegExp = new RegExp(".*"+ (process.env.APP_URL || 'http://localhost:8181' ) + "/api/ActionGroupTest/God/God" + ".*");

    triggerAndWait(page : Page, locator: Locator ) : Promise<any> {
        return Promise.all([page.waitForResponse(this.regex), locator.click()]);
    }

    triggerAndWaitWithRegex(page : Page, locator : Locator, regex : RegExp) : Promise<any> {
        return Promise.all([page.waitForResponse(regex), locator.click()])
    }

    /**
     * Tolerant variant of triggerAndWaitWithRegex.
     *
     * Some upstream React template versions (JNG-6393 chain) prefetch dialog
     * `~template` and selector `range` payloads when their parent route mounts.
     * In that case the click that previously triggered the request opens the
     * dialog WITHOUT a new network call, and waitForResponse times out.
     *
     * This helper waits for the response if it arrives within `timeoutMs` but
     * does NOT fail if it doesn't — the next test step's assertions become the
     * gate. Use only at sites where the response is a UX-readiness signal, not
     * a correctness signal.
     */
    async triggerAndWaitWithRegexTolerant(page : Page, locator : Locator, regex : RegExp, timeoutMs : number = 2000) : Promise<any> {
        const responsePromise = page.waitForResponse(regex, { timeout: timeoutMs }).catch(() => null);
        await locator.click();
        return responsePromise;
    }

    triggerAndWaitWithAction(page : Page, promise : Promise<void>, regex : RegExp) : Promise<any> {
        return Promise.all([page.waitForResponse(regex), promise]);
    }

    gotoWithWait(page: Page, url: string = ''): Promise<any> {
        return page.goto(url, { waitUntil: 'networkidle' });
    }
}
