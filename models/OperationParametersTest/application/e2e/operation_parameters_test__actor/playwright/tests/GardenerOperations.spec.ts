import { test } from "@playwright/test";
import { SURFACES } from "../helpers/FloristFlows.js";
import {
	expectFlowersGrown,
	expectFlowersPicked,
	expectGardenCreated,
	expectLawnMowed,
	gardenerNames,
	invokeSelectorOperation,
	prepareGardener,
} from "../helpers/GardenerFlows.js";

/**
 * The Gardener operations, each proven from both surfaces the model offers:
 * the record's view page and its row in the list.
 *
 * Migrated from the legacy `GardenerOperations` and `GardenerRowOperations`
 * specs, which stated the same five operations twice — once per surface — with
 * the assertions copied between them, and addressed everything through icon
 * glyphs (`'󰎏 CreateGarden'`, `'󰍝'`, `'󱓞 Submit'`) and rendered labels.
 * Here each operation's expected result is written once and the surface is a
 * parameter.
 *
 * The surface is not cosmetic: the model discriminates the button that commits
 * each operation by the page it was launched from, so running both proves the
 * two dialogs really are equivalent.
 *
 * What the cases cover is the operation input type: an unmapped transfer
 * through an operation form, an entity and a mapped transfer through a
 * selector, and a conditional confirmation gated on the gardener's name.
 */
test.describe("Gardener operations", () => {
	// Every case builds a Gardener and, through an operation form, a Garden
	// before it can invoke the operation under test, and each debounced text
	// field costs a commit wait. That is well past the default per-test budget
	// without anything being wrong.
	test.slow();

	// Results are asserted on screen, except the grown-flower count. That one
	// is read from the Garden's response because the grid pages at ten rows and
	// the canonical test-id contract exposes no pagination control, so a
	// sixteen-row relation cannot be counted in the DOM; re-opening the Garden
	// to read it also proves the flowers were persisted rather than only echoed
	// back by the operation.

	for (const surface of SURFACES) {
		test.describe(`invoked from the ${surface}`, () => {
			test("Create Garden — input is an unmapped transfer object 0..1", async ({
				page,
			}) => {
				const names = gardenerNames();
				await prepareGardener(page, names, surface);
				await expectGardenCreated(page, names);
			});

			test("Mown the Lawn — input is an entity type 0..1", async ({ page }) => {
				const names = gardenerNames();
				await prepareGardener(page, names, surface);
				await invokeSelectorOperation(page, names, "mownTheLawn", surface);
				await expectLawnMowed(page, names);
			});

			test("Grow Flowers — input is a mapped transfer object 0..1, no confirmation", async ({
				page,
			}) => {
				const names = gardenerNames();
				await prepareGardener(page, names, surface);
				await invokeSelectorOperation(page, names, "growFlowers", surface);
				await expectFlowersGrown(page, names);
			});

			test("Grow Flowers — the same operation once its confirmation is required", async ({
				page,
			}) => {
				// `nameStartsWithJ` gates the confirmation dialog, so the only
				// difference from the case above is the gardener's name.
				const names = gardenerNames(true);
				await prepareGardener(page, names, surface);
				await invokeSelectorOperation(page, names, "growFlowers", surface);
				await expectFlowersGrown(page, names);
			});

			test("Pick Some Flowers — mapped transfer in, entity out", async ({
				page,
			}) => {
				const names = gardenerNames();
				await prepareGardener(page, names, surface);
				await invokeSelectorOperation(page, names, "pickFlowers", surface);
				await expectFlowersPicked(page, names);
			});
		});
	}
});
