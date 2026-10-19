import { test } from "@playwright/test";
import {
       SURFACES,
       expectBouquet,
       expectBouquetPlan,
       expectBouquetPlanUnboundPayload,
       expectDecoratedGarden,
       invokeFloristOperation,
       prepareFlorist,
       uniqueFloristName,
} from "../helpers/FloristFlows.js";

/**
 * The three Florist operations, each proven from both surfaces the model
 * offers: the record's view page and its row in the list.
 *
 * Migrated from the legacy `FloristsOperations` and `FloristsRowOperations`
 * specs, which stated the same three operations twice — once per surface —
 * with the assertions copied verbatim between them, and addressed every
 * affordance through icon glyphs (`'󱪝 Create'`, `'󰅂 CreateBouquetPlan'`,
 * `'󰁍 Back'`) and rendered labels. Here each operation's expected result is
 * written once and the surface is a parameter, so a divergence between the two
 * invocation paths fails rather than being encoded twice.
 *
 * What the three cases cover is the operation output type: an unmapped
 * transfer object, an entity, and a mapped transfer object.
 */
test.describe("Florist operations", () => {
       for (const surface of SURFACES) {
              test.describe(`invoked from the ${surface}`, () => {
                     test("Create Bouquet Plan — output is an unmapped transfer object 0..1", async ({
                            page,
                     }) => {
                            const name = uniqueFloristName();
                            await prepareFlorist(page, name);
                            await invokeFloristOperation(
                                   page,
                                   name,
                                   "createBouquetPlan",
                                   surface,
                            );
                            await expectBouquetPlan(page);
                     });

                     test.fixme("Create Bouquet Plan — the plan's unmapped payload reaches the screen", async ({
                            page,
                     }) => {
                            // Runtime gap: of the operation's payload only the
                            // eager `roses` relation is rendered. The wrapper
                            // colour and the lazy `flowers` relation are dropped,
                            // and an unmapped transfer object has no identity to
                            // re-fetch them with. See
                            // expectBouquetPlanUnboundPayload.
                            const name = uniqueFloristName();
                            await prepareFlorist(page, name);
                            await invokeFloristOperation(
                                   page,
                                   name,
                                   "createBouquetPlan",
                                   surface,
                            );
                            await expectBouquetPlanUnboundPayload(page);
                     });

                     test("Create Bouquet — output is an entity type 0..1", async ({
                            page,
                     }) => {
                            const name = uniqueFloristName();
                            await prepareFlorist(page, name);
                            await invokeFloristOperation(
                                   page,
                                   name,
                                   "createBouquet",
                                   surface,
                            );
                            await expectBouquet(page);
                     });

                     test("Decorate Garden — output is a mapped transfer object 0..1", async ({
                            page,
                     }) => {
                            const name = uniqueFloristName();
                            await prepareFlorist(page, name);
                            await invokeFloristOperation(
                                   page,
                                   name,
                                   "decorateGarden",
                                   surface,
                            );
                            await expectDecoratedGarden(page);
                     });
              });
       }
});
