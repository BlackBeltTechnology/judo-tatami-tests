import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, navigateToAccess, navigateToAnAccessListElement, openAddAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewMagicWandMagicWand_Form, ViewPlanetView } from '../helpers/visualElementIds/VisualElementIds';

test.describe('Operation Input Modal', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  test('Test operation faults', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const constellationName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);

    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await fillPrimitiveField(page, "Name *", galaxyName);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, "Constellation *", constellationName);
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await fillPrimitiveField(page, "OriginOfName", 'Origin...');
    await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
    await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
    await submitOnAccesListCreate(page);

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    await navigateToAnAccessListElement(page, page, galaxyName);

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox', { name: 'Name', exact: true }).fill(starName);
    await page.waitForTimeout(800); // F16
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

    await page.getByRole('gridcell', { name: starName }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox').fill(planetName);
    await page.waitForTimeout(800); // F16
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    await page, page.getByRole('gridcell', { name: starName }).click();
    await page, page.getByRole('gridcell', { name: planetName }).click();

    await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

    await page.getByText('Bang').click();

    await expect(page.getByRole('dialog')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('listitem')).toContainText('kickBack: Hit it hard');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByText('CreateChaosForInstance'), /.*template$/);
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ViewMagicWandMagicWand_Form.actions.viewPlanetViewGroupActionGroupCreateChaosForInstanceOperationFormCallButton.id), /.*createChaosForInstance$/);

    await expect(page.getByRole('paragraph')).toContainText('Missing required attribute.');
    await page.getByTestId(ViewMagicWandMagicWand_Form.magicWand_Form.perform.id).locator('input').click();

    await page.getByRole('option', { name: 'StackOverflowInBingBang' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ViewMagicWandMagicWand_Form.actions.viewPlanetViewGroupActionGroupCreateChaosForInstanceOperationFormCallButton.id), /.*createChaosForInstance$/);

    await expect(page.getByRole('dialog')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('list')).toContainText('gameOfLifeMessage: Test');
    await expect(page.getByRole('list')).toContainText('godExists: false');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByTestId(ViewMagicWandMagicWand_Form.magicWand_Form.perform.id).locator('input').click();

    await page.getByRole('option', { name: 'DivisionByZeroByThorHammer' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ViewMagicWandMagicWand_Form.actions.viewPlanetViewGroupActionGroupCreateChaosForInstanceOperationFormCallButton.id), /.*createChaosForInstance$/);

    await expect(page.getByRole('dialog')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('listitem')).toContainText('kickBack: Test');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByRole('button', { name: '󰁍 Back' }).click();

    await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByText('CreateStaticChaos'), /.*template$/);
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ViewMagicWandMagicWand_Form.actions.viewPlanetViewGroupActionGroupCreateStaticChaosOperationFormCallButton.id), /.*createStaticChaos$/);

    await expect(page.getByRole('paragraph')).toContainText('Missing required attribute.');

    await page.getByTestId(ViewMagicWandMagicWand_Form.magicWand_Form.perform.id).locator('input').click();

    await page.getByRole('option', { name: 'StackOverflowInBingBang' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ViewMagicWandMagicWand_Form.actions.viewPlanetViewGroupActionGroupCreateStaticChaosOperationFormCallButton.id), /.*createStaticChaos$/);

    await expect(page.getByRole('dialog')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('list')).toContainText('gameOfLifeMessage: Test');
    await expect(page.getByRole('list')).toContainText('godExists: false');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByTestId(ViewMagicWandMagicWand_Form.magicWand_Form.perform.id).locator('input').click();

    await page.getByRole('option', { name: 'DivisionByZeroByThorHammer' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ViewMagicWandMagicWand_Form.actions.viewPlanetViewGroupActionGroupCreateStaticChaosOperationFormCallButton.id), /.*createStaticChaos$/);

    await expect(page.getByRole('dialog')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('listitem')).toContainText('kickBack: Test');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByRole('button', { name: '󰁍 Back' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

    await page.getByRole('button', { name: '󰗨 Delete' }).first().click();

    await page.getByRole('button', { name: 'Yes' }).click(); // F2
  });
});
