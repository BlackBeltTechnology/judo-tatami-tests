import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import {
 checkExactRow,
 createCreature,
 planetCreatures,
} from "../helpers/CreatureFlows";
import { FormHelper } from "../helpers/FormHelper";
import { clickRow, preparePlanets } from "../helpers/GalaxyFlows";
import { confirmDialog } from "../helpers/RecordFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 ViewCreatureTable,
 ViewCreatureView,
 ViewMessageTable,
 ViewMessageView,
 ViewPlanetView,
 ViewSignTable,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the Planet's own operations: parameterless calls (`createLife`,
 * `destroyLife`, `startWar`, `endWar`), mapped-input selectors on the
 * creatures table (`punishCreature`, `rewardCreature`, 1..1) and in the
 * "Play God" group (`sendASign`, 0..1), a mapped output (`chooseTheMessiah`)
 * and the creature view's own operations (`hateGod`, `loveGod`, `talkToGod`).
 *
 * Migrated from the legacy spec, which reached every control through icon
 * glyph labels and every row through its rendered text. Operations, selector
 * rows, output fields and confirmations are addressed through their ids here.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const planet = ViewPlanetView.actions;
const playGod = ViewPlanetView.view.group.actionGroup;
const creatureOps = planetCreatures.toolbarActions;
const creatureView = ViewCreatureView.view;
const creatureSelector = ViewCreatureTable.table.table._id;
const signSelector = ViewSignTable.table.table;
const messageField = ViewMessageView.view.message.id;

type ButtonInput = Parameters<typeof testIds.button>[0];

const button = (page: Page, b: ButtonInput) => byTestId(page, testIds.button(b));

/** Builds a planet holding one creature and returns that creature's name and id. */
async function prepareCreature(
 page: Page,
 prefix: string,
): Promise<{ creature: string; id: number }> {
 const name = `${prefix}-${Date.now()}`;
 const creature = `${name}-creature`;
 const id = 1000 + (Date.now() % 900_000);
 await preparePlanets(page, name, [`${name}-planet`]);
 await createCreature(page, creature, id);
 return { creature, id };
}

/**
 * Runs a mapped-input selector operation of the creatures table on the
 * creature: Submit stays disabled until a creature is chosen.
 */
async function runCreatureSelector(
 page: Page,
 operation: ButtonInput,
 submit: ButtonInput,
 creature: string,
): Promise<void> {
 await button(page, operation).click();
 await expect(button(page, submit)).toBeDisabled();
 await checkExactRow(page, creatureSelector, "name", creature);
 await button(page, submit).click();
 await expect(button(page, submit)).toHaveCount(0);
}

/** Opens the creature's view page from the planet and reads a counter. */
async function expectCounter(
 page: Page,
 creature: string,
 fieldId: string,
 value: string,
): Promise<void> {
 await clickRow(page, planetCreatures._id, "name", creature);
 await expect(forms.getInput(page, fieldId)).toHaveValue(value);
 await button(page, ViewCreatureView.actions.back).click();
 await expect(byTestId(page, testIds.table(planetCreatures._id))).toHaveCount(1);
}

/** Opens `sendASign` from the "Play God" group. */
async function openSendASign(page: Page): Promise<void> {
 await byTestId(page, testIds.buttonGroupDropdown(playGod._id)).click();
 await button(page, playGod.sendASign).click();
 await expect(byTestId(page, testIds.table(signSelector._id))).toHaveCount(1);
}

/** Submits the open `sendASign` selector and waits for the call. */
async function submitSendASign(page: Page): Promise<void> {
 const submit = button(page, ViewSignTable.actions.callOperation);
 const response = await api.captureLastResponse(
  page,
  () => submit.click(),
  /sendASign$/,
 );
 expect(response.ok()).toBe(true);
 await expect(submit).toHaveCount(0);
}

/** Narrows the sign selector down to signs like `sign` and selects that one. */
async function chooseSign(page: Page, sign: string): Promise<void> {
 await tables.applyFilter(
  page,
  api,
  signSelector._id,
  button(page, signSelector.toolbarActions.filter),
  sign,
  { column: "sign" },
 );
 await checkExactRow(page, signSelector._id, "sign", sign);
}

/** Runs a parameterless creature operation whose output is a Message view. */
async function expectMessage(
 page: Page,
 operation: ButtonInput,
 message: string,
): Promise<void> {
 await button(page, operation).click();
 await expect(byTestId(page, testIds.field(messageField))).toHaveText(message);
 await button(page, ViewMessageView.actions.back).click();
 await expect(byTestId(page, testIds.field(messageField))).toHaveCount(0);
 await expect(button(page, operation)).toHaveCount(1);
}

test.describe("Planet operations", () => {
 // A galaxy, a star, a planet and a creature are built before any operation.
 test.slow();

 test("operations without input and output (createLife, destroyLife, startWar, endWar)", async ({
  page,
 }) => {
  await prepareCreature(page, "PlanetOps");

  await expect(button(page, playGod.startWar)).toBeDisabled();

  await button(page, planet.createLife).click();
  await button(page, playGod.endWar).click();
  await expect(button(page, playGod.startWar)).toBeEnabled();

  await button(page, planet.destroyLife).click();
  await confirmDialog(page);
  await expect(button(page, creatureOps.createCreature)).toHaveCount(0);
  await expect(
   byTestId(page, testIds.buttonGroupDropdown(playGod._id)),
  ).toBeDisabled();
 });

 test("operations with mapped input (punishCreature, rewardCreature 1..1, sendASign 0..1)", async ({
  page,
 }) => {
  const { creature } = await prepareCreature(page, "PlanetInput");

  await runCreatureSelector(
   page,
   creatureOps.punishCreature,
   ViewCreatureTable.actions
    .viewPlanetViewGroup_2RightCreaturesPunishCreatureCallOperation,
   creature,
  );
  await expectCounter(page, creature, creatureView.punished.id, "1");

  await runCreatureSelector(
   page,
   creatureOps.rewardCreature,
   ViewCreatureTable.actions
    .viewPlanetViewGroup_2RightCreaturesRewardCreatureCallOperation,
   creature,
  );
  await expectCounter(page, creature, creatureView.rewarded.id, "1");

  // The sign input is single-valued: a second choice replaces the first.
  await openSendASign(page);
  await chooseSign(page, "talking animals");
  await chooseSign(page, "ghost 2");
  await submitSendASign(page);

  // The input is optional, so the operation also runs with none chosen.
  await openSendASign(page);
  await submitSendASign(page);
 });

 test("operation with mapped output (chooseTheMessiah 0..1)", async ({ page }) => {
  const { creature, id } = await prepareCreature(page, "PlanetOutput");

  await button(page, creatureOps.chooseTheMessiah).click();
  await confirmDialog(page);

  await expect(forms.getInput(page, creatureView.name.id)).toHaveValue(creature);
  await expect(forms.getInput(page, creatureView.id.id)).toHaveValue(
   id.toLocaleString("en-US"),
  );
  await expect(forms.getInput(page, creatureView.rewarded.id)).toHaveValue("0");
  await expect(forms.getInput(page, creatureView.punished.id)).toHaveValue("0");
 });

 test("creature view operations (hateGod, loveGod, talkToGod mapped input 1..1)", async ({
  page,
 }) => {
  const { creature } = await prepareCreature(page, "PlanetCreature");
  const ops = creatureView.actionGroup;

  await clickRow(page, planetCreatures._id, "name", creature);
  await expectMessage(page, ops.hateGod, "I hate you, God!");
  await expectMessage(page, ops.loveGod, "I love you, God!");

  await button(page, ops.talkToGod).click();
  const submit = button(
   page,
   ViewMessageTable.actions.viewCreatureViewActionGroupTalkToGodCallOperation,
  );
  await expect(submit).toBeDisabled();
  await checkExactRow(page, ViewMessageTable.table.table._id, "message", "Message1");
  const response = await api.captureLastResponse(
   page,
   () => submit.click(),
   /talkToGod$/,
  );
  expect(response.ok()).toBe(true);
  await expect(submit).toHaveCount(0);

  await button(page, ViewCreatureView.actions.back).click();
  await button(page, planet.destroyLife).click();
  await confirmDialog(page);
  await expect(tables.getRows(page, planetCreatures._id)).toHaveCount(0);
 });
});
