import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, pl } from '@faker-js/faker';
import { assertRows, createCollectionRelationElement, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewPlanetForm, ViewStarForm } from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test the operations on Planet', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string): Promise<void> => {
          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');
          await createOnAccesList(page);
          await fillPrimitiveField(page, "Name *", galaxyName);
          await fillPrimitiveCheckBox(page, "Real", true);
          await fillPrimitiveField(page, "Constellation *", 'Aries');
          await fillPrimitiveField(page, "OriginOfName", 'Origin...');
          await fillPrimitiveCheckBox(page, "Naked Eye", true);
          await fillPrimitiveField(page, "Magnitude", '2.34', true);
          await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
          await submitOnAccesListCreate(page);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);
          await page.waitForTimeout(200);

          // Galaxy view stays mounted behind the Star sub-form modal. The label-based locator
          // would match both Name * inputs; testid-on-DebouncedTextField fills the DOM but
          // the React onChange doesn't fire (verified via trace - stars[0] stays empty in the
          // ~validate body). The createCollectionRelationElement helper goes through the
          // dialog-scoped getByLabel(/^Name\s\*$/) chain, which fires React events correctly.
          await createCollectionRelationElement(page, page, [
              { type: 'string', name: /^Name\s\*$/, value: starName },
          ]);
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);

          await page.getByText(starName).click();
          await page.waitForTimeout(200);

          // Planet form's Name field has no accessible 'Name' label - the i18n key
          // View.Planet.Form.name resolves to defaultValue: '' in this build, so
          // page.getByLabel('Name', exact: true) matches an unrelated element behind the
          // modal and .fill() types into the wrong place, leaving Planet name empty and
          // the form submitting stars[0].planets[0] = {} (server 400 + cascade).
          // Target via the wrapper's stable data-testid scoped to the topmost stacked
          // dialog (Planet modal opens on top of Star modal; getByRole('dialog').last()
          // returns the most recently mounted dialog).
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          const planetDialog = page.getByRole('dialog').last();
          const planetNameInput = planetDialog.getByTestId('God/(esm/_QKK8wE7vEeycO-gUAWxcVg)/StringTypeTextInput').locator('input');
          await planetNameInput.fill(planetName);
          // Tab fires blur (DebouncedTextField onBlur flush per JNG-6391); 200ms wait
          // gives React time to commit setData before the Ok click reads data from closure.
          await planetNameInput.press('Tab');
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
          await page.waitForTimeout(200);

          await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await page.getByText(starName).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: planetName }), /.*get$/);
          await page.waitForTimeout(200);

     };

     test('Operation without input and output (createLife, destroyLife, startWar, endWar)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(creature0Name);

          await expect(page.getByRole('button', { name: '󰜃 Start War' })).toBeDisabled();

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('End War').click();

          await expect(page.getByRole('button', { name: '󰜃 Start War' })).toBeEnabled();

          await page.getByRole('button', { name: '󰼱 Destroy Life' }).click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(page.getByRole('button', { name: '󰅂 createCreature' })).toBeHidden();
          await expect(page.getByRole('button', { name: '󰖚 Play God 󰅀' })).toBeDisabled();

    });


    test('Operation with mapped input (punishCreature, rewardCreature (required input 1..1), sendASign (optional input 0..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(creature0Name);

          await page.getByRole('button', { name: '󰅂 punishCreature' }).click();
          await expect(page.getByRole('button', { name: '󱓞 Submit' })).toBeDisabled();

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await expect(page.getByLabel('Punished')).toHaveValue('1');
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰅂 rewardCreature' }).click();

          await expect(page.getByRole('button', { name: '󱓞 Submit' })).toBeDisabled();

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await expect(page.getByLabel('Rewarded')).toHaveValue('1');
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Send a Sign'), /.*range$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'talking animals', type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: 'talking animals' }).click();

          await openClearAndApplyFilters(page, apiHelper, 1);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'ghost', type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: 'ghost' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Send a Sign'), /.*range$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

    });

    test('Operation with mapped output (chooseTheMessiah (optional 0..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await page.getByRole('button', { name: '󰅂 chooseTheMessiah' }).click();

          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue(creature0Name);
          await expect(page.getByLabel('ID *')).toHaveValue(formatNumber(creatureID));
          await expect(page.getByLabel('Rewarded')).toHaveValue('0');
          await expect(page.getByLabel('Punished')).toHaveValue('0');

    });

    test('Creatures operations (mapped input 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);

          await page.getByText(creature0Name).click();
          await page.getByRole('button', { name: '󱌹 HateGod' }).click();

          await expect(page.getByText('I hate you, God!')).toBeVisible();

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󱍃 LoveGod' }).click();

          await expect(page.getByText('I love you, God!')).toBeVisible();

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󱍋 TalkToGod' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'Like', option: 'Like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Select row Message1' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰼱 Destroy Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(0);

   });

});
