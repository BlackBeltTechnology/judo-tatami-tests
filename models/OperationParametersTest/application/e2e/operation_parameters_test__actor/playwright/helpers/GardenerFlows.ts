import { expect, type Page } from "@playwright/test";
import { faker } from "@faker-js/faker";
import { ApiHelper } from "./ApiHelper.js";
import { FormHelper } from "./FormHelper.js";
import { TableHelper } from "./TableHelper.js";
import { byTestId, testIds } from "./TestIdHelper.js";
import {
	createNamedRecord,
	filterToSingleRow,
	invokeRowOperation,
	openList,
	openRow,
	resolveRow,
} from "./RecordFlows.js";
import type { Surface } from "./FloristFlows.js";
import { TEST_DATA_PREFIX } from "./FloristFlows.js";
import {
	BouquetView,
	GardenInfoTable,
	GardenInfoView,
	GardenPlanForm,
	GardenTable,
	GardenerInfoForm,
	GardenerInfoTable,
	GardenerInfoView,
	LawnInfoView,
	LawnTable,
	NavigationItems,
} from "./visualElementIds/VisualElementIds.js";

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const gardenerTable = GardenerInfoTable.table.table._id;
const gardenTable = GardenInfoTable.table.table._id;
const lawnTable = LawnTable.table.table._id;

/**
 * The Gardener operations, each modeled on both the record's view page and its
 * row in the list. Unlike the Florist operations these take input: one through
 * an operation form, three through a selector.
 */
export type GardenerOperation =
	| "createGarden"
	| "mownTheLawn"
	| "growFlowers"
	| "pickFlowers";

/**
 * The button that commits an operation is modeled per invocation surface, so
 * the dialog reached from a view page and the one reached from a row are told
 * apart by which call button they carry. Picking the wrong one addresses a
 * control that is not on screen.
 */
const CALL_BUTTONS = {
	createGarden: {
		view:
			GardenPlanForm.actions.gardenerInfoViewCreateGardenOperationFormCallButton,
		row: GardenPlanForm.actions
			.gardenerInfoTableCreateGardenOperationFormCallButton,
	},
	growFlowers: {
		view: GardenInfoTable.actions.gardenerInfoViewGrowFlowersCallOperation,
		row: GardenInfoTable.actions.gardenerInfoTableGrowFlowersCallOperation,
	},
	pickFlowers: {
		view: GardenInfoTable.actions.gardenerInfoViewPickFlowersCallOperation,
		row: GardenInfoTable.actions.gardenerInfoTablePickFlowersCallOperation,
	},
	mownTheLawn: {
		view: LawnTable.actions.gardenerInfoViewMownTheLawnCallOperation,
		row: LawnTable.actions.gardenerInfoTableMownTheLawnCallOperation,
	},
} as const;

const VIEW_BUTTONS = {
	createGarden: GardenerInfoView.view.createGarden,
	mownTheLawn: GardenerInfoView.view.mownTheLawn,
	growFlowers: GardenerInfoView.view.growFlowers,
	pickFlowers: GardenerInfoView.view.pickFlowers,
} as const;

export interface GardenerNames {
	gardener: string;
	garden: string;
	lawn: string;
}

/**
 * `nameStartsWithJ` gates a confirmation dialog on the gardener's name, which
 * is how the conditional-dialog cases select their branch.
 */
export function gardenerNames(startsWithJ = false): GardenerNames {
	const gardener = `${startsWithJ ? "J_" : ""}${TEST_DATA_PREFIX}${faker.string.alpha(10)}`;
	const garden = `${gardener}_Garden`;
	return { gardener, garden, lawn: `${garden}_Lawn` };
}

/**
 * Confirms the modeled confirmation dialog when the operation raises one.
 *
 * Only the `nameStartsWithJ` branch of growFlowers and the createGarden form
 * ask for confirmation, so its absence is a valid outcome rather than a
 * failure.
 */
async function confirmIfAsked(page: Page): Promise<void> {
	// The confirmation is raised by the runtime rather than declared in the
	// model, so it has no page-object entry to address it by. Its canonical
	// `::confirm` suffix is matched instead, and exactly one must be on screen
	// so this can never silently pick the wrong dialog.
	const confirm = page.locator('[data-testid$="::confirm"]:visible');
	const count = await confirm.count();
	if (count === 0) return;
	if (count > 1) {
		throw new Error(`expected one confirmation dialog, found ${count}`);
	}
	await confirm.click();
}

/**
 * Puts the gardener on screen for the requested surface, if an earlier
 * operation has not already left it there.
 *
 * Each surface has its own landing state: an operation launched from the view
 * page returns to that page, while one launched from a row returns to the
 * list. Re-navigating unconditionally would therefore fail for the first
 * surface and re-filtering unconditionally would waste a page load for the
 * second, so both are made conditional on what is actually rendered.
 */
async function ensureGardenerOnScreen(
	page: Page,
	names: GardenerNames,
	surface: Surface,
): Promise<void> {
	if (surface === "view") {
		const nameField = byTestId(
			page,
			testIds.field(GardenerInfoView.view.name.id),
		);
		if (await nameField.count()) return;
		await ensureGardenerOnScreen(page, names, "row");
		await openRow(page, gardenerTable, "name", names.gardener);
		await expect(nameField).toHaveCount(1);
		return;
	}

	if (await tables.getTable(page, gardenerTable).count()) return;
	await openList(page, NavigationItems.gardeners.id);
	await filterToSingleRow(
		page,
		gardenerTable,
		byTestId(
			page,
			testIds.button(GardenerInfoTable.table.table.toolbarActions.filter),
		),
		"name",
		names.gardener,
	);
}

/** Launches an operation from the requested surface, opening its dialog. */
async function launchOperation(
	page: Page,
	names: GardenerNames,
	operation: GardenerOperation,
	surface: Surface,
	response: RegExp,
): Promise<void> {
	await ensureGardenerOnScreen(page, names, surface);

	if (surface === "row") {
		await invokeRowOperation(
			page,
			gardenerTable,
			"name",
			names.gardener,
			operation,
			response,
		);
		return;
	}

	await api.triggerAndWaitWithRegex(
		page,
		byTestId(page, testIds.button(VIEW_BUTTONS[operation])),
		response,
	);
}

/**
 * Creates a Gardener and, through the `createGarden` operation form, the
 * Garden every other operation works on.
 *
 * The garden is created through the operation rather than seeded, because
 * `createGarden` taking an unmapped transfer as input is itself one of the
 * cases under test.
 */
export async function prepareGardener(
	page: Page,
	names: GardenerNames,
	surface: Surface,
): Promise<void> {
	await openList(page, NavigationItems.gardeners.id);
	await createNamedRecord(
		page,
		byTestId(
			page,
			testIds.button(GardenerInfoTable.table.table.toolbarActions.create),
		),
		GardenerInfoForm.form.name.id,
		byTestId(page, testIds.button(GardenerInfoForm.actions.create)),
		names.gardener,
	);
	await filterToSingleRow(
		page,
		gardenerTable,
		byTestId(
			page,
			testIds.button(GardenerInfoTable.table.table.toolbarActions.filter),
		),
		"name",
		names.gardener,
	);

	await launchOperation(page, names, "createGarden", surface, /~template$/);

	const attributes = GardenPlanForm.form.tabBar.group_2;
	await byTestId(
		page,
		testIds.tab(GardenPlanForm.form.tabBar._id, attributes._id, 1),
	).click();
	await forms.setValue(page, attributes.address.id, names.garden);
	await forms.setTemporalValue(page, attributes.lastMowingDate.id, "05/12/2024");
	await forms.selectEnum(page, attributes.type.id, "japanese");
	await forms.selectEnum(page, attributes.desiredType.id, "japanese");
	await forms.getInput(page, attributes.pretty.id).check();

	await commitOperation(page, CALL_BUTTONS.createGarden[surface]);
}

/**
 * Clicks an operation dialog's call button and waits until the dialog has
 * closed. An engine closes the dialog only once the call succeeded (a failed
 * call keeps it open with its messages), so the call button leaving the screen
 * is the completion signal. `networkidle` is not: it resolves at once when the
 * page already went idle since its last navigation.
 */
async function commitOperation(
	page: Page,
	callButton: Parameters<typeof testIds.button>[0],
): Promise<void> {
	const button = byTestId(page, testIds.button(callButton));
	await button.click();
	await confirmIfAsked(page);
	await expect(button).toHaveCount(0);
}

/**
 * Runs a selector-input operation: opens the selector, narrows it to one row,
 * picks that row and commits.
 */
export async function invokeSelectorOperation(
	page: Page,
	names: GardenerNames,
	operation: Exclude<GardenerOperation, "createGarden">,
	surface: Surface,
): Promise<void> {
	const onLawn = operation === "mownTheLawn";
	const selectorTable = onLawn ? lawnTable : gardenTable;
	const filterButton = onLawn
		? LawnTable.table.table.toolbarActions.filter
		: GardenInfoTable.table.table.toolbarActions.filter;
	// The lawn belongs to the garden and carries its address with a suffix, so
	// the garden's name narrows either selector to exactly one row.
	const value = onLawn ? names.lawn : names.garden;

	await launchOperation(page, names, operation, surface, /~range$/);
	await filterToSingleRow(
		page,
		selectorTable,
		byTestId(page, testIds.button(filterButton)),
		"address",
		value,
	);

	const rowId = await resolveRow(page, selectorTable, "address", value);
	await byTestId(page, `${rowId}::cell::address`).click();

	await commitOperation(page, CALL_BUTTONS[operation][surface]);
}

/** Opens the Garden the operations act on, returning its loaded payload. */
export async function openGarden(page: Page, names: GardenerNames) {
	await openList(page, NavigationItems.gardens.id);
	await filterToSingleRow(
		page,
		gardenTable,
		byTestId(
			page,
			testIds.button(GardenInfoTable.table.table.toolbarActions.filter),
		),
		"address",
		names.garden,
	);
	return api.captureLastResponse(
		page,
		() => openRow(page, gardenTable, "address", names.garden),
		/~get$/,
	);
}

/** The Garden the `createGarden` operation form produced. */
export async function expectGardenCreated(
	page: Page,
	names: GardenerNames,
): Promise<void> {
	await openList(page, NavigationItems.gardens.id);
	await filterToSingleRow(
		page,
		gardenTable,
		byTestId(
			page,
			testIds.button(GardenInfoTable.table.table.toolbarActions.filter),
		),
		"address",
		names.garden,
	);
	const rowId = await resolveRow(page, gardenTable, "address", names.garden);
	await expect(byTestId(page, `${rowId}::cell::address`)).toHaveText(
		names.garden,
	);
}

/** The Lawn `mownTheLawn` freshly mowed, reached from its Garden. */
export async function expectLawnMowed(
	page: Page,
	names: GardenerNames,
): Promise<void> {
	await openGarden(page, names);
	// The lawn is a link field on the Garden, and a link field carries its own
	// view button rather than a row action.
	await byTestId(
		page,
		testIds.fieldRole(GardenInfoView.view.rELATIONS.lawn.id, "button", "view"),
	).click();
	await expect(
		forms.getInput(page, LawnInfoView.view.freshlyMowed.id),
	).toBeChecked();
	await expect(forms.getInput(page, LawnInfoView.view.address.id)).toHaveValue(
		names.lawn,
	);
}

/**
 * The flowers `growFlowers` grew into the Garden.
 *
 * The count is read from the Garden the operation wrote to rather than from
 * rendered rows. Two things prevent reading it off the screen: the grid holds
 * ten rows per page and the canonical test-id contract exposes no pagination
 * control, and `GardenInfoView` does not render its relation tables at all.
 * Re-opening the Garden also proves the flowers were persisted, not merely
 * echoed back by the operation.
 */
export async function expectFlowersGrown(
	page: Page,
	names: GardenerNames,
): Promise<void> {
	const garden = await openGarden(page, names);
	const body = (await garden.json()) as {
		address?: string;
		flowers?: unknown[];
	};
	expect(body.address).toBe(names.garden);
	expect(body.flowers ?? []).toHaveLength(16);
}

/**
 * The Bouquet `pickFlowers` returned: an entity output built from a mapped
 * transfer input, carrying the flowers it picked and the Garden it picked them
 * from.
 */
export async function expectFlowersPicked(
	page: Page,
	names: GardenerNames,
): Promise<void> {
	await expect(
		forms.getInput(page, BouquetView.view.rELATIONS.decoration.id),
	).toHaveValue("");
	await expect(forms.getInput(page, BouquetView.view.pretty.id)).toBeChecked();
	await expect(
		tables.getRows(page, BouquetView.view.rELATIONS.flowers._id),
	).toHaveCount(8);

	// `origin` is the Garden the flowers were picked from. It is modeled as a
	// tabular reference whose button opens a Garden table page holding only
	// that Garden, so following it must list exactly that Garden.
	await byTestId(
		page,
		testIds.button(BouquetView.view.rELATIONS.origin),
	).click();
	const originRows = tables.getRows(page, GardenTable.table.table._id);
	await expect(originRows).toHaveCount(1);
	await expect(originRows).toContainText(names.garden);
}
