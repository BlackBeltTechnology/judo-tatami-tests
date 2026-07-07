import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, pl } from '@faker-js/faker';
import { assertRows, createCollectionRelationElement, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewCreatureTable, ViewCreatureTemplateForm, ViewCreatureView, ViewGalaxyView, ViewMessageTable, ViewMessageView, ViewPlanetForm, ViewPlanetView, ViewSignTable, ViewStarForm, ViewStarView } from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test the operations on Planet', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string): Promise<void> => {
          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');
          await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
          await fillPrimitiveField(page, "Name *", galaxyName);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Real", true);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Constellation *", 'Aries');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "OriginOfName", 'Origin...');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Naked Eye", true);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Magnitude", '2.34', true);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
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
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*~get$/);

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
          await page.waitForTimeout(800); // F16
          // the form submitting stars[0].planets[0] = {} (server 400 + cascade).
          // Target via the wrapper's stable data-testid scoped to the topmost stacked
          // dialog (Planet modal opens on top of Star modal; getByRole('dialog').last()
          // returns the most recently mounted dialog).
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarView.view.planets.toolbarActions.create.id), /.*template$/);
          const planetDialog = page.getByRole('dialog').last();
          const planetNameInput = planetDialog.getByTestId(ViewPlanetForm.form.name.id).locator('input');
          await planetNameInput.fill(planetName);
          await page.waitForTimeout(800); // F16
          // Tab fires blur (DebouncedTextField onBlur flush per JNG-6391); 200ms wait
          // gives React time to commit setData before the Ok click reads data from closure.
          await planetNameInput.press('Tab');
          await page.waitForTimeout(200);
          // H8 testid resolves to right DOM element but click via getByTestId doesn't fire ~validate
          // here (label-based does). Likely JNG-6391 family: nested-form debounce/blur race. Keep label.
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
          await page.waitForTimeout(200);

          await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
          ]);

          // H8 nested-form Ok: testid resolves to right element but click doesn't fire ~validate (JNG-6391 family). Keep label.
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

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

          await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
          const _creatureNameInput = page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input');
          await _creatureNameInput.click();
          await _creatureNameInput.fill(creature0Name);
          await page.waitForTimeout(800); // F16
          const _creatureIdInput = page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input');
          await _creatureIdInput.click();
          await _creatureIdInput.fill(creatureID.toString());
          await page.waitForTimeout(800); // F16
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
          await page.getByTestId(ViewSignTable.actions.add.id).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(creature0Name);

          await expect(page.getByTestId(ViewPlanetView.view.group.actionGroup.startWar.id)).toBeDisabled();

          await page.getByTestId(ViewPlanetView.actions.createLife.id).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('End War').click();

          await expect(page.getByTestId(ViewPlanetView.view.group.actionGroup.startWar.id)).toBeEnabled();

          await page.getByTestId(ViewPlanetView.actions.destroyLife.id).click();
          await page.getByRole('button', { name: 'Yes' }).click(); // F2

          await expect(page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id)).toBeHidden();
          await expect(page.getByRole('button', { name: '󰖚 Play God 󰅀' })).toBeDisabled();

    });


    test('Operation with mapped input (punishCreature, rewardCreature (required input 1..1), sendASign (optional input 0..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
          const _creatureNameInput = page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input');
          await _creatureNameInput.click();
          await _creatureNameInput.fill(creature0Name);
          await page.waitForTimeout(800); // F16
          const _creatureIdInput = page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input');
          await _creatureIdInput.click();
          await _creatureIdInput.fill(creatureID.toString());
          await page.waitForTimeout(800); // F16
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
          await page.getByTestId(ViewSignTable.actions.add.id).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(creature0Name);

          await page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.punishCreature.id).click();
          await expect(page.getByTestId(ViewCreatureTable.actions.viewPlanetViewGroup_2RightCreaturesPunishCreatureCallOperation.id)).toBeDisabled();

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTable.actions.viewPlanetViewGroup_2RightCreaturesPunishCreatureCallOperation.id), /.*get$/);

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await expect(page.getByTestId(ViewCreatureView.view.punished.id).locator('input')).toHaveValue('1');
          await page.getByTestId(ViewCreatureView.actions.back.id).click();

          await page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.rewardCreature.id).click();

          await expect(page.getByTestId(ViewCreatureTable.actions.viewPlanetViewGroup_2RightCreaturesRewardCreatureCallOperation.id)).toBeDisabled();

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTable.actions.viewPlanetViewGroup_2RightCreaturesRewardCreatureCallOperation.id), /.*get$/);

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await expect(page.getByTestId(ViewCreatureView.view.rewarded.id).locator('input')).toHaveValue('1');
          await page.getByTestId(ViewCreatureView.actions.back.id).click();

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
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewSignTable.actions.viewPlanetViewGroupActionGroupSendASignCallOperation.id), /.*get$/);

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Send a Sign'), /.*range$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewSignTable.actions.viewPlanetViewGroupActionGroupSendASignCallOperation.id), /.*get$/);

    });

    test('Operation with mapped output (chooseTheMessiah (optional 0..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
          const _creatureNameInput = page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input');
          await _creatureNameInput.click();
          await _creatureNameInput.fill(creature0Name);
          await page.waitForTimeout(800); // F16
          const _creatureIdInput = page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input');
          await _creatureIdInput.click();
          await _creatureIdInput.fill(creatureID.toString());
          await page.waitForTimeout(800); // F16
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
          await page.getByTestId(ViewSignTable.actions.add.id).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

          await page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.chooseTheMessiah.id).click();

          await page.getByRole('button', { name: 'Yes' }).click(); // F2

          await expect(page.getByTestId(ViewCreatureView.view.name.id).locator('input')).toHaveValue(creature0Name);
          await expect(page.getByTestId(ViewCreatureView.view.id.id).locator('input')).toHaveValue(formatNumber(creatureID));
          await expect(page.getByTestId(ViewCreatureView.view.rewarded.id).locator('input')).toHaveValue('0');
          await expect(page.getByTestId(ViewCreatureView.view.punished.id).locator('input')).toHaveValue('0');

    });

    test('Creatures operations (mapped input 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
          const _creatureNameInput = page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input');
          await _creatureNameInput.click();
          await _creatureNameInput.fill(creature0Name);
          await page.waitForTimeout(800); // F16
          const _creatureIdInput = page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input');
          await _creatureIdInput.click();
          await _creatureIdInput.fill(creatureID.toString());
          await page.waitForTimeout(800); // F16
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
          await page.getByTestId(ViewSignTable.actions.add.id).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);

          await page.getByText(creature0Name).click();
          await page.getByTestId(ViewCreatureView.view.actionGroup.hateGod.id).click();

          await expect(page.getByText('I hate you, God!')).toBeVisible();

          // HateGod/LoveGod/TalkToGod operations navigate to ViewMessageView showing the returned Message.
          // Back goes from ViewMessageView -> ViewCreatureView (inline on PlanetView).
          await page.getByTestId(ViewMessageView.actions.back.id).click();
          await page.getByTestId(ViewCreatureView.view.actionGroup.loveGod.id).click();

          await expect(page.getByText('I love you, God!')).toBeVisible();

          await page.getByTestId(ViewMessageView.actions.back.id).click();

          await page.getByTestId(ViewCreatureView.view.actionGroup.talkToGod.id).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'Like', option: 'Like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Message1' }).locator('input[type="checkbox"]').check() /* F3 */;
          await page.getByTestId(ViewMessageTable.actions.viewCreatureViewActionGroupTalkToGodCallOperation.id).click();

          await page.getByTestId(ViewCreatureView.actions.back.id).click();
          await page.getByTestId(ViewPlanetView.actions.destroyLife.id).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*get$/); // F2

          await expect(tableHelper.getRows(page)).toHaveCount(0);

   });

});
