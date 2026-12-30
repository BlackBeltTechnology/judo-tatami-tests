import { expect, test } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import { NavigationItems, ViewPlanetView } from '../helpers/visualElementIds/VisualElementIds';

const api = new ApiHelper();
const planet = ViewPlanetView.view.group_2.left;

test('keeps derived Planet boolean fields visible and read-only', async ({ page }) => {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.earth.id)).click();

  for (const field of [planet.habitable, planet.inhabited, planet.peaceful]) {
    const input = byTestId(page, testIds.field(field.id)).locator('input');
    await expect(input).toBeVisible();
    await expect(input).toBeDisabled();
  }
});
