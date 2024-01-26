import { Locator, expect, type Page } from '@playwright/test';

export class ApiHelper {
    regex : RegExp = new RegExp(".*"+ (process.env.API_URL || "localhost:8181/api/ActionGroupTest/God") + ".*");

    waitJudoRequest(page : Page, locator : Locator) {
        return Promise.all([page.waitForResponse(this.regex), locator.click()])
    }

    waitJudoRequestWithSpecificRegex(page : Page, locator : Locator, regex : RegExp) {
        return Promise.all([page.waitForResponse(regex), locator.click()])
    }
}
