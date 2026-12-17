import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
  ConTOTransferObject_View,
  CreateArgumentInputCreateArgumentInput_Form,
  DebateTOTransferObject_Form,
  DebateTOTransferObject_Table,
  DebateTOTransferObject_View,
  NavigationItems,
  ProTOTransferObject_View,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the recursive argument tree: a debate holds arguments, and every
 * argument (Pro or Con) holds arguments of its own through the same
 * `createArgument` operation. `pros`/`cons` are derived from `arguments`, so a
 * created argument must show up in the derived table matching its type, at
 * every level of the tree. Votes are instance operations on each argument.
 *
 * Migrated from the legacy spec, which drove every control through icon glyphs
 * ('󰅂 createArgument', '󰁍 Back'), labels and grid cells by text, and checked
 * the tree through the page's whole text. Every affordance here is addressed
 * through its generated id, and each child is asserted in its own derived table.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table;
const debateForm = DebateTOTransferObject_Form.transferObject_Form.group;
const input = CreateArgumentInputCreateArgumentInput_Form.createArgumentInput_Form.group;
const inputActions = CreateArgumentInputCreateArgumentInput_Form.actions;

type Kind = "PRO" | "CON";

/** A page that holds arguments: the debate, a Pro or a Con. */
const DEBATE = {
  group: DebateTOTransferObject_View.transferObject_View.group,
  actions: DebateTOTransferObject_View.actions,
  submit: inputActions.debateTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton,
};
const ARGUMENT = {
  PRO: {
    group: ProTOTransferObject_View.transferObject_View.group,
    actions: ProTOTransferObject_View.actions,
    submit: inputActions.proTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton,
  },
  CON: {
    group: ConTOTransferObject_View.transferObject_View.group,
    actions: ConTOTransferObject_View.actions,
    submit: inputActions.conTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton,
  },
} as const;

type Holder = typeof DEBATE | (typeof ARGUMENT)[Kind];

function derivedTable(holder: Holder, kind: Kind): string {
  return kind === "PRO" ? holder.group.pros._id : holder.group.cons._id;
}

async function expectArgumentRow(page: Page, tableId: string, title: string): Promise<void> {
  const rowId = await tables.resolveRenderedRowId(page, tableId, "title", title);
  await expect(byTestId(page, testIds.cellOf(rowId, "title"))).toContainText(title);
}

/** Runs `createArgument` on the open holder and checks the derived table it lands in. */
async function createArgument(
  page: Page,
  holder: Holder,
  kind: Kind,
  title: string,
  description: string,
): Promise<void> {
  await byTestId(page, testIds.button(holder.group.createArgument)).click();
  await expect(byTestId(page, testIds.field(input.title.id))).toHaveCount(1);
  await forms.setValue(page, input.title.id, title);
  await forms.selectEnum(page, input.type.id, kind);
  await forms.setValue(page, input.description.id, description);
  await byTestId(page, testIds.button(holder.submit)).click();
  await expect(byTestId(page, testIds.field(input.title.id))).toHaveCount(0);
  await expectArgumentRow(page, derivedTable(holder, kind), title);
}

/**
 * Opens a child argument from the holder's derived table by clicking its title
 * cell, as the legacy spec did. The row id embeds a signed identifier that is
 * re-issued on every read, so it is resolved inside the retry.
 */
async function openArgument(
  page: Page,
  holder: Holder,
  kind: Kind,
  title: string,
  description?: string,
): Promise<void> {
  const tableId = derivedTable(holder, kind);
  await expect(async () => {
    const rowId = await tables.resolveRenderedRowId(page, tableId, "title", title);
    await byTestId(page, testIds.cellOf(rowId, "title")).click({ timeout: 2_000 });
  }).toPass({ timeout: 15_000 });
  const opened = ARGUMENT[kind].group;
  await expect(forms.getInput(page, opened.title.id)).toHaveValue(title);
  if (description !== undefined) {
    await expect(forms.getInput(page, opened.description.id)).toHaveValue(description);
  }
}

/** Leaves the open argument and waits until the holder page shows `title` again. */
async function back(page: Page, from: Kind, to: Holder, title: string): Promise<void> {
  await byTestId(page, testIds.button(ARGUMENT[from].actions.back)).click();
  await expect(forms.getInput(page, to.group.title.id)).toHaveValue(title);
}

async function expectVotes(page: Page, kind: Kind, up: number, down: number): Promise<void> {
  const votes = ARGUMENT[kind].group.group;
  await expect(forms.getInput(page, votes.voteUpCount.id)).toHaveValue(String(up));
  await expect(forms.getInput(page, votes.voteDownCount.id)).toHaveValue(String(down));
}

/**
 * Casts the votes one by one on the open argument. Each vote is awaited through
 * its refreshed counter, so a vote is never sent before the previous one landed.
 */
async function vote(page: Page, kind: Kind, votes: ("up" | "down")[]): Promise<void> {
  const group = ARGUMENT[kind].group.group;
  const up = forms.getInput(page, group.voteUpCount.id);
  const down = forms.getInput(page, group.voteDownCount.id);
  let ups = Number(await up.inputValue());
  let downs = Number(await down.inputValue());
  for (const direction of votes) {
    if (direction === "up") {
      await byTestId(page, testIds.button(group.voteUp)).click();
      await expect(up).toHaveValue(String(++ups));
    } else {
      await byTestId(page, testIds.button(group.voteDown)).click();
      await expect(down).toHaveValue(String(++downs));
    }
  }
}

async function createAndOpenDebate(page: Page, title: string, description: string): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.debates.id)).click();
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, debateForm.title.id, title);
  await forms.setValue(page, debateForm.description.id, description);
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(DebateTOTransferObject_Form.actions.create)).click(),
    /~create$/,
  );
  expect(created.status()).toBe(200);

  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
  await tables.applyFilter(
    page,
    api,
    listTable._id,
    byTestId(page, testIds.button(listTable.toolbarActions.filter)),
    title,
    { column: "title" },
  );
  await expect(async () => {
    const rowId = await tables.resolveRenderedRowId(page, listTable._id, "title", title);
    await byTestId(page, testIds.cellOf(rowId, "title")).click({ timeout: 2_000 });
  }).toPass({ timeout: 15_000 });
  await expect(forms.getInput(page, DEBATE.group.title.id)).toHaveValue(title);
}

test("creates, votes on and deletes a recursive argument tree", async ({ page }) => {
  // 26 debounced inputs (1.2 s each) alone take 31 s: the default 30 s budget
  // cannot hold this tree on either engine (measured 37-40 s on the runtime).
  test.setTimeout(120_000);
  const run = Date.now();
  const debate = `Debate-${run}`;
  const arg = (n: number) => `Arg${n}-${run}`;
  const desc = (n: number) => `Desc${n}-${run}`;

  await createAndOpenDebate(page, debate, desc(0));

  // Level 1: arguments of the debate.
  await createArgument(page, DEBATE, "PRO", arg(0), desc(0));
  await createArgument(page, DEBATE, "CON", arg(1), desc(1));

  await openArgument(page, DEBATE, "PRO", arg(0));
  await expectVotes(page, "PRO", 0, 0);
  await vote(page, "PRO", ["up", "up", "down", "up"]);
  await expectVotes(page, "PRO", 3, 1);

  // Level 2: arguments of a Pro.
  const pro = ARGUMENT.PRO;
  await createArgument(page, pro, "PRO", arg(2), desc(2));
  await createArgument(page, pro, "PRO", arg(3), desc(3));
  await createArgument(page, pro, "CON", arg(4), desc(4));
  await createArgument(page, pro, "CON", arg(5), desc(5));

  await openArgument(page, pro, "PRO", arg(2), desc(2));
  await back(page, "PRO", pro, arg(0));
  for (const n of [2, 3]) await expectArgumentRow(page, pro.group.pros._id, arg(n));
  for (const n of [4, 5]) await expectArgumentRow(page, pro.group.cons._id, arg(n));

  await openArgument(page, pro, "PRO", arg(2), desc(2));
  await vote(page, "PRO", ["up", "down", "down", "down", "up"]);
  await expectVotes(page, "PRO", 2, 3);
  await expect(forms.getInput(page, pro.group.title.id)).toHaveValue(arg(2));
  await expect(forms.getInput(page, pro.group.description.id)).toHaveValue(desc(2));
  await back(page, "PRO", pro, arg(0));

  await openArgument(page, pro, "PRO", arg(3), desc(3));
  await back(page, "PRO", pro, arg(0));

  // Level 3: arguments of a Con.
  const con = ARGUMENT.CON;
  await openArgument(page, pro, "CON", arg(4), desc(4));
  await vote(page, "CON", ["up", "up", "up", "up", "up", "down"]);
  await expectVotes(page, "CON", 5, 1);
  await createArgument(page, con, "PRO", arg(6), desc(6));
  await createArgument(page, con, "CON", arg(7), desc(7));

  await openArgument(page, con, "PRO", arg(6), desc(6));
  await expectVotes(page, "PRO", 0, 0);
  await back(page, "PRO", con, arg(4));
  await back(page, "CON", pro, arg(0));

  // Level 3: arguments of a nested Pro.
  await openArgument(page, pro, "PRO", arg(2), desc(2));
  await createArgument(page, pro, "PRO", arg(8), desc(8));
  await createArgument(page, pro, "CON", arg(9), desc(9));
  await back(page, "PRO", pro, arg(0));
  await back(page, "PRO", DEBATE, debate);

  await byTestId(page, testIds.button(DEBATE.actions.delete)).click();
  const confirm = byTestId(page, testIds.dialogConfirm("confirmation"));
  await confirm.click();
  await expect(confirm).toHaveCount(0);
  await expect(forms.getInput(page, DEBATE.group.title.id)).toHaveCount(0);
});
