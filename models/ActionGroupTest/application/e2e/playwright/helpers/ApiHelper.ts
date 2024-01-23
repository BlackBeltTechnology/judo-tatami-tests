import { Locator, type Page } from '@playwright/test';

export class ApiHelper {
    regx : RegExp = new RegExp(".*"+ (process.env.API_URL || "localhost:8181/api/ActionGroupTest/God") + ".*");

    waitJudoRequest(page : Page, locator : Locator) {
        return Promise.all([page.waitForResponse(this.regx), locator.click()])
    }

    waitJudoRequestWithSpecifixRegex(page : Page, locator : Locator, regx : RegExp) {
        return Promise.all([page.waitForResponse(regx), locator.click()])
    }
}