## 1. Reproduce and root-cause

- [x] 1.1 Add failing unit coverage in `judo-frontend-runtime` for eager collection `Add` and single `Set`: selected transfers update the draft owner in `DataStore`, no REST mutation runs, and the selector closes. (runtime-e2e-execution: Collection-relation AddSelector/SetSelector commit)
- [x] 1.2 Confirm the concrete break point: live canonical row selection reaches `useAddActionHandler` as non-empty `selectedEntities`; the handler then throws `"Missing owner transfer identifier for add"` because an eager create-form owner has no persisted identifier. (runtime-e2e-execution: Collection-relation AddSelector/SetSelector commit)

## 2. Runtime fix (judo-frontend-runtime)

- [x] 2.1 Preserve `isEager`, `parentTransferId`, and `relationName` through `OpenAddSelector`/`OpenSetSelector` dialog parameters. Update eager `Add`/`Set` handlers to mutate the parent draft in `DataStore`; retain REST mutations for persisted owners. (`packages/actions/src/handlers/selector/selector-handlers.ts`, `packages/actions/src/handlers/relation/relation-handlers.ts`)
- [x] 2.2 Close the selector with `closeDialog({ type: "selected", ... })` after the eager draft mutation so control returns to the owning form. (runtime-e2e-execution: Collection-relation AddSelector/SetSelector commit)
- [x] 2.3 Make the failing tests from 1.1 pass; add the symmetric `Set` and empty-selection coverage; keep 90% per-file coverage. (runtime-e2e-execution: Collection-relation AddSelector/SetSelector commit)
- [x] 2.4 Run the runtime unit/component suite and type check clean.

## 3. Repack, redeploy, and accept (judo-tatami-tests)

- [x] 3.1 Rebuild + pack the homogeneous local `@judo/*@0.33.0` set with the fix; verify all 16 packs and the `addToRelation`/selector wiring are present. (runtime-e2e-execution: Collection-relation AddSelector/SetSelector commit)
- [x] 3.2 Rebuild and redeploy the RelationTest runtime actor; confirm the actor root is reachable. (runtime-e2e-execution: Frontend-runtime actor build and deployment)
- [ ] 3.3 Run the migrated `prepareOwner` collection-relation `Add` and single-relation `Set` steps against the runtime and confirm they commit and return to the owning form. (runtime-e2e-execution: Collection-relation AddSelector/SetSelector commit) — superseded by dual-engine-suite-migration (2.7)
- [ ] 3.4 Unblock `unified-testid-e2e-runtime` task 4.5: run the prepareOwner-dependent RelationTest scenarios against the runtime with retries disabled; keep the JNG-5777 skip unchanged. (runtime-e2e-execution: Runtime migration acceptance) — superseded by dual-engine-suite-migration (2.7)

## 4. Validate

- [x] 4.1 Run `openspec validate fix-runtime-addselector-commit --strict --no-interactive` and repair any failures.
- [x] 4.2 Record the acceptance evidence (before/after: dialog stays open + no `addToRelation` vs. commit + close) in `RuntimeE2ETests.md`.
