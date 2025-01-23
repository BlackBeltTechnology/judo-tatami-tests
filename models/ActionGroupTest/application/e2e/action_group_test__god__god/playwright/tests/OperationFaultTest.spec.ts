import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Operation Input Modal', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  test('Test operation faults', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const constellationName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);

    await apiHelper.gotoWithWait(page);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByLabel('Name *').click();
    await page.getByLabel('Name *').fill(galaxyName);
    await page.getByLabel('Constellation *').click();
    await page.getByLabel('Constellation *').fill(constellationName);
    await page.getByLabel('OriginOfName').click();
    await page.getByLabel('OriginOfName').fill('Origin...');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    await page.getByRole('gridcell', { name: galaxyName }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(starName);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

    await page.getByRole('gridcell', { name: starName }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox').fill(planetName);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    await page, page.getByRole('gridcell', { name: starName }).click();
    await page, page.getByRole('gridcell', { name: planetName }).click();

    await page.getByRole('button', { name: '󰖕 Create Life' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

    await page.getByText('Bang').click();

    await expect(page.locator('#fault-dialog-content')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('listitem')).toContainText('kickBack: Hit it hard');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByText('CreateChaosForInstance'), /.*template$/);
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰉁 Submit' }), /.*createChaosForInstance$/);

    await expect(page.getByRole('paragraph')).toContainText('Missing required attribute.');
    await page.getByLabel('Perform *').click();

    await page.getByRole('option', { name: 'StackOverflowInBingBang' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰉁 Submit' }), /.*createChaosForInstance$/);

    await expect(page.locator('#fault-dialog-content')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('list')).toContainText('gameOfLifeMessage: Test');
    await expect(page.getByRole('list')).toContainText('godExists: false');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByLabel('Perform *').click();

    await page.getByRole('option', { name: 'DivisionByZeroByThorHammer' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰉁 Submit' }), /.*createChaosForInstance$/);

    await expect(page.locator('#fault-dialog-content')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('listitem')).toContainText('kickBack: Test');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByRole('button', { name: '󰁍 Back' }).click();

    await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByText('CreateStaticChaos'), /.*template$/);
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰔎 Submit' }), /.*createStaticChaos$/);

    await expect(page.getByRole('paragraph')).toContainText('Missing required attribute.');

    await page.getByLabel('Perform *').click();

    await page.getByRole('option', { name: 'StackOverflowInBingBang' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰔎 Submit' }), /.*createStaticChaos$/);

    await expect(page.locator('#fault-dialog-content')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('list')).toContainText('gameOfLifeMessage: Test');
    await expect(page.getByRole('list')).toContainText('godExists: false');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByLabel('Perform *').click();

    await page.getByRole('option', { name: 'DivisionByZeroByThorHammer' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰔎 Submit' }), /.*createStaticChaos$/);

    await expect(page.locator('#fault-dialog-content')).toContainText('An error occurred while processing your request.');
    await expect(page.getByRole('listitem')).toContainText('kickBack: Test');

    await page.getByRole('button', { name: 'Close' }).click();

    await page.getByRole('button', { name: '󰁍 Back' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

    await page.getByRole('button', { name: '󰗨 Delete' }).first().click();

    await page.getByRole('button', { name: 'Yes' }).click();
  });
});
