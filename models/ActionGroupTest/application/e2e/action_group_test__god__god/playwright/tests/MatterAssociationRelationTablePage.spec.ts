import { expect, test, type Locator, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { prepareGalaxy, selectRenderedRows } from "../helpers/GalaxyFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
  ViewGalaxyView,
  ViewMatterForm,
  ViewMatterTable,
  ViewMatterView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * The Galaxy's Matter association opened as its own relation table page:
 * loading, sorting, filtering, add/remove/clear and enum entry on the Matter
 * form and view. Migrated from the legacy spec, which addressed the page
 * through icon glyphs ('󰗣 Matter', '󱫄 Add'), MUI classes and translated labels.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const matterButton = ViewGalaxyView.view.group.group_3.matter;
const matterTable = ViewMatterTable.table.table;
const toolbar = matterTable.toolbarActions;
const createForm = ViewMatterForm.form;
const matterView = ViewMatterView.view;
const tableTestId = testIds.table(matterTable._id);

/** The shared confirmation dialog of bulk operations and of Clear. */
const CONFIRMATION = "confirmation";

const MATTER_TYPES = ["dark", "interstellarMedium", "intergalacticDust"];

type Matter = { type: string; mass: number };
type Filters = Parameters<TableHelper["applyFilters"]>[4];

const STANDARD: Matter[] = [
  { type: "dark", mass: 5678 },
  { type: "interstellarMedium", mass: 123 },
  { type: "intergalacticDust", mass: 85 },
];

/** Both engines render the measured mass with en-US grouping. */
const pairs = (matters: Matter[]): string[] =>
  matters.map((matter) => `${matter.type} ${matter.mass.toLocaleString("en-US")}`);

function uniqueMass(): number {
  return 1000 + Math.floor(Math.random() * 900_000);
}

async function openMatterTable(page: Page): Promise<void> {
  await byTestId(page, testIds.button(matterButton)).click();
  await expect(byTestId(page, tableTestId)).toHaveCount(1);
}

/** The enum options a combo field currently offers, in rendered order. */
function enumOptions(page: Page, fieldId: string): Locator {
  return page.locator(`[data-testid^="${testIds.field(fieldId)}::option::"]`);
}

/** Creates a matter through the relation table's own create form. */
async function createMatter(page: Page, matter: Matter): Promise<void> {
  await byTestId(page, testIds.button(toolbar.create)).click();
  await expect(byTestId(page, testIds.field(createForm.type.id))).toHaveCount(1);
  await forms.selectEnum(page, createForm.type.id, matter.type);
  await expect(forms.getInput(page, createForm.type.id)).toHaveValue(matter.type);
  await forms.setValue(page, createForm.mass.id, String(matter.mass));
  await byTestId(page, testIds.button(ViewMatterForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(createForm.type.id))).toHaveCount(0);
}

/** Opens a fresh galaxy's Matter page holding the given matters. */
async function prepareMatters(page: Page, matters: Matter[]): Promise<void> {
  await prepareGalaxy(page, `Matter-${Date.now().toString(36)}`);
  await openMatterTable(page);
  for (const matter of matters) {
    await createMatter(page, matter);
  }
  await expectMatters(page, matters);
}

/**
 * The rendered `type mass` pairs of the matter table inside `root`, in row
 * order. Read in one browser-side pass: a per-row round trip races the table
 * re-rendering after a refresh.
 */
async function renderedMatters(root: Page | Locator): Promise<string[]> {
  return root
    .locator(`[data-testid^="${tableTestId}::row::"][data-testid$="::cell::type"]`)
    .evaluateAll((types) =>
      types.map((type) => {
        const mass = type
          .closest("[role=row], tr")
          ?.querySelector(`[data-testid$="::cell::mass"]`);
        return `${type.textContent?.trim()} ${mass?.textContent?.trim()}`;
      }),
    );
}

/** Expects exactly these matters, in any order. */
async function expectMatters(root: Page | Locator, matters: Matter[]): Promise<void> {
  await expect
    .poll(async () => (await renderedMatters(root)).sort(), { timeout: 15_000 })
    .toEqual(pairs(matters).sort());
}

async function filterMatters(page: Page, filters: Filters): Promise<void> {
  await tables.applyFilters(
    page,
    api,
    matterTable._id,
    byTestId(page, testIds.button(toolbar.filter)),
    filters,
  );
}

async function confirmOperation(page: Page): Promise<void> {
  await byTestId(page, testIds.dialogConfirm(CONFIRMATION)).click();
  await expect(byTestId(page, testIds.dialog(CONFIRMATION))).toHaveCount(0, {
    timeout: 30_000,
  });
}

/** Checks the selection box of every rendered matter row inside `root`. */
async function checkRows(root: Page | Locator, types?: string[]): Promise<void> {
  const boxes = root.locator(
    `[data-testid^="${tableTestId}::row::"][data-testid$="::cell::__check__"]`,
  );
  for (const box of await boxes.all()) {
    const rowId = (await box.getAttribute("data-testid"))!.replace(/::cell::__check__$/, "");
    const type = (await root.getByTestId(`${rowId}::cell::type`).innerText()).trim();
    if (!types || types.includes(type)) {
      await box.locator('input[type="checkbox"]').check();
    }
  }
}

/** Removes the matters of the given types from the association. */
async function removeMatters(page: Page, types: string[]): Promise<void> {
  await checkRows(page, types);
  await byTestId(page, testIds.button(toolbar.bulkRemove)).click();
  await confirmOperation(page);
}

/**
 * Adds existing matters through the add selector. The selector renders the
 * same Matter table id as the page beneath it, so it is addressed as the
 * dialog that holds the selector's own Add button.
 */
async function addMatters(page: Page, filters: Filters, matters: Matter[]): Promise<void> {
  await byTestId(page, testIds.button(toolbar.add)).click();
  const selector = page.locator('[role="dialog"]', {
    has: page.getByTestId(testIds.button(ViewMatterTable.actions.add)),
  });
  await expect(selector).toHaveCount(1);
  await tables.applyFilters(
    page,
    api,
    matterTable._id,
    selector.getByTestId(testIds.button(toolbar.filter)),
    filters,
  );
  await expectMatters(selector, matters);
  await checkRows(selector);
  await selector.getByTestId(testIds.button(ViewMatterTable.actions.add)).click();
  await expect(selector).toHaveCount(0);
}

test("opens the matter page with the matters created on it", async ({ page }) => {
  test.setTimeout(180_000);
  await prepareGalaxy(page, `Matter-${Date.now().toString(36)}`);
  await openMatterTable(page);

  // The modeled enumeration is offered in full on the create form.
  await byTestId(page, testIds.button(toolbar.create)).click();
  await byTestId(page, testIds.field(createForm.type.id)).click();
  await expect(enumOptions(page, createForm.type.id)).toHaveText(MATTER_TYPES);
  await byTestId(page, testIds.button(ViewMatterForm.actions.back)).click();
  await expect(byTestId(page, testIds.field(createForm.type.id))).toHaveCount(0);

  for (const matter of STANDARD) {
    await createMatter(page, matter);
  }
  await expect(tables.getRows(page, matterTable._id)).toHaveCount(3);
  await expectMatters(page, STANDARD);
});

test("sorts matters by mass in both directions", async ({ page }) => {
  test.setTimeout(180_000);
  await prepareMatters(page, STANDARD);

  const ascending = pairs([...STANDARD].sort((a, b) => a.mass - b.mass));
  const header = byTestId(page, testIds.columnHeader(matterTable._id, "mass"));
  const rendered = () => renderedMatters(page);

  // The header cycles asc -> desc -> unsorted, and the starting point is
  // engine-specific, so it is clicked (at most one cycle) until ascending.
  let reachedAscending = false;
  for (let click = 0; click < 3 && !reachedAscending; click++) {
    await api.captureLastResponse(page, () => header.click(), /~list$/);
    reachedAscending = await expect
      .poll(rendered, { timeout: 5_000 })
      .toEqual(ascending)
      .then(
        () => true,
        () => false,
      );
  }
  expect(reachedAscending, "ascending order within one sort cycle").toBe(true);

  await api.captureLastResponse(page, () => header.click(), /~list$/);
  await expect.poll(rendered).toEqual([...ascending].reverse());
});

test("filters matters by type", async ({ page }) => {
  test.setTimeout(180_000);
  await prepareMatters(page, STANDARD);

  for (const matter of STANDARD) {
    await filterMatters(page, [{ column: "type", value: matter.type, kind: "enum" }]);
    await expectMatters(page, [matter]);
  }

  await filterMatters(page, [
    { column: "type", value: "dark", kind: "enum", operation: "notEquals" },
  ]);
  await expectMatters(
    page,
    STANDARD.filter((matter) => matter.type !== "dark"),
  );
});

test("filters matters by mass with every comparison", async ({ page }) => {
  test.setTimeout(240_000);
  await prepareMatters(page, STANDARD);
  const [dark, medium, dust] = STANDARD;

  for (const [operation, expected] of [
    ["equal", [medium]],
    ["notEqual", [dark, dust]],
    ["lessThan", [dust]],
    ["greaterThan", [dark]],
    ["lessOrEqual", [medium, dust]],
    ["greaterOrEqual", [dark, medium]],
  ] as const) {
    await filterMatters(page, [{ column: "mass", value: "123", operation }]);
    await expectMatters(page, [...expected]);
  }
});

test("adds, removes and clears matters of the association", async ({ page }) => {
  test.setTimeout(300_000);
  const base = uniqueMass();
  const [dark, dust, medium] = [
    { type: "dark", mass: base },
    { type: "intergalacticDust", mass: base + 1 },
    { type: "interstellarMedium", mass: base + 2 },
  ];
  const all = [dark, dust, medium];
  const equalTo = (matter: Matter): Filters => [
    { column: "mass", value: String(matter.mass), operation: "equal" },
  ];
  await prepareMatters(page, all);

  await removeMatters(page, ["dark"]);
  await expectMatters(page, [dust, medium]);

  await addMatters(page, equalTo(dark), [dark]);
  await expectMatters(page, all);

  await removeMatters(page, ["intergalacticDust", "interstellarMedium"]);
  await expectMatters(page, [dark]);

  await addMatters(page, equalTo(dust), [dust]);
  await addMatters(page, equalTo(medium), [medium]);
  await expectMatters(page, all);

  // Clearing empties the association without deleting the matters, so all
  // three are offered again and re-added through one range selection.
  await byTestId(page, testIds.button(toolbar.clear)).click();
  await confirmOperation(page);
  await expect(tables.getRows(page, matterTable._id)).toHaveCount(0);

  await addMatters(
    page,
    [
      { column: "mass", value: String(dark.mass), operation: "greaterOrEqual" },
      { column: "mass", value: String(medium.mass), operation: "lessOrEqual" },
    ],
    all,
  );
  await expectMatters(page, all);

  await selectRenderedRows(page, matterTable._id);
  await byTestId(page, testIds.button(toolbar.bulkDelete)).click();
  await confirmOperation(page);
  await expect(tables.getRows(page, matterTable._id)).toHaveCount(0);
});

test("offers and narrows the matter type on the form and the view", async ({ page }) => {
  test.setTimeout(180_000);
  await prepareGalaxy(page, `MatterEnum-${Date.now().toString(36)}`);
  await openMatterTable(page);

  const narrows = async (fieldId: string): Promise<void> => {
    await byTestId(page, testIds.field(fieldId)).click();
    await expect(enumOptions(page, fieldId)).toHaveText(MATTER_TYPES);
    for (const [typed, offered] of [
      ["dar", "dark"],
      ["interstell", "interstellarMedium"],
      ["intergal", "intergalacticDust"],
    ]) {
      await forms.getInput(page, fieldId).fill(typed);
      await expect(enumOptions(page, fieldId)).toHaveText([offered]);
    }
  };

  await byTestId(page, testIds.button(toolbar.create)).click();
  await narrows(createForm.type.id);
  await forms.getInput(page, createForm.type.id).fill("dar");
  await byTestId(page, testIds.enumOption(createForm.type.id, "dark")).click();
  await forms.setValue(page, createForm.mass.id, String(uniqueMass()));
  await byTestId(page, testIds.button(ViewMatterForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(createForm.type.id))).toHaveCount(0);

  const rowId = await tables.resolveRenderedRowId(page, matterTable._id, "type", "dark");
  await byTestId(page, `${rowId}::cell::type`).click();
  await expect(byTestId(page, testIds.field(matterView.type.id))).toHaveCount(1);

  await narrows(matterView.type.id);
  await byTestId(page, testIds.enumOption(matterView.type.id, "intergalacticDust")).click();
  const updated = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewMatterView.actions.update)).click(),
    /~update$/,
  );
  expect(updated.status()).toBe(200);
  await expect(forms.getInput(page, matterView.type.id)).toHaveValue("intergalacticDust");

  // Once saved, the full enumeration is offered again.
  await byTestId(page, testIds.field(matterView.type.id)).click();
  await expect(enumOptions(page, matterView.type.id)).toHaveText(MATTER_TYPES);
});

test("pages through the matters of a galaxy", async ({ page }) => {
  test.setTimeout(600_000);
  const base = uniqueMass();
  const total = 26;
  await prepareGalaxy(page, `MatterPaging-${Date.now().toString(36)}`);
  await openMatterTable(page);
  for (let i = 0; i < total; i++) {
    await createMatter(page, { type: "dark", mass: base + i });
  }

  const pagination = `${tableTestId}::pagination`;
  const next = byTestId(page, `${pagination}::next`);
  const previous = byTestId(page, `${pagination}::previous`);
  const rows = tables.getRows(page, matterTable._id);

  for (const size of [5, 10, 25, 50]) {
    await byTestId(page, `${pagination}::page-size`).click();
    await byTestId(page, `${pagination}::page-size::option::${size}`).click();
    await expect(rows).toHaveCount(Math.min(size, total));
    await expect(previous).toBeDisabled();

    // Walk to the last page; it holds the remainder and offers no next page.
    const pages = Math.ceil(total / size);
    for (let current = 2; current <= pages; current++) {
      await next.click();
      await expect(rows).toHaveCount(Math.min(size, total - (current - 1) * size));
    }
    await expect(next).toBeDisabled();
    if (pages > 1) {
      await expect(previous).toBeEnabled();
      await previous.click();
      await expect(rows).toHaveCount(size);
    }
  }
});
