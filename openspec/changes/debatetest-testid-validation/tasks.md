## 1. Setup

- [x] 1.1 Create `DataTestIdValidation.spec.ts` in `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/` with imports for `DebateTOTransferObject_Table`, `DebateTOTransferObject_Form`, `DebateTOTransferObject_View`, `ProTOTransferObject_View`, `ConTOTransferObject_View`, `CreateArgumentInputCreateArgumentInput_Form` from VisualElementIds, plus test helpers (`TableHelper`, `ApiHelper`, `faker`, `utils`)
- [x] 1.2 Create `test-reports/testreport.md` with initial header (model: DebateTest, actor: Actor, test file, date)

## 2. DebateTO Access Table

- [x] 2.1 Add test: navigate to "DebateTO" access table and assert page container, table visual element, inner table, and toolbar buttons (filter, refresh, export, create) have testids
- [x] 2.2 Add test: assert table columns (`title`, `description`) have testids
- [x] 2.3 Add test: open filter dialog via filter button testid, assert `${filterButtonId}-dialog-title` and `-action-apply` testids
- [x] 2.4 Add test: create a DebateTO row, then assert row actions (view, delete) have testids
- [ ] 2.5 Run tests, update testreport.md

## 3. DebateTO Create Form

- [x] 3.1 Add test: open create form and assert form container, visual element, group, `title` input, `description` input, and action buttons (back, create) have testids
- [x] 3.2 Add test: fill title and description and submit using testid selectors, verify record appears in filtered table
- [ ] 3.3 Run tests, update testreport.md

## 4. DebateTO View Page

- [x] 4.1 Add test: navigate to a DebateTO view page and assert page container, view element, group, `title` field, `description` field have testids
- [x] 4.2 Add test: assert view page actions (back, refresh, delete) have testids
- [x] 4.3 Add test: assert `createArgument` operation button has testid
- [x] 4.4 Add test: assert embedded `pros` and `cons` table containers and their toolbar buttons (filter, refresh) have testids
- [ ] 4.5 Run tests, update testreport.md

## 5. CreateArgumentInput Form (via operation)

- [x] 5.1 Add test: click createArgument on DebateTO view, assert CreateArgumentInput form container, visual element, group, fields (`title`, `type`, `description`), and buttons (`ok`, `cancel`) have testids
- [ ] 5.2 Run tests, update testreport.md

## 6. ProTO View Page

- [x] 6.1 Add test: create a PRO argument via createArgument operation, navigate into it, assert page container, view element, group, `title`, `description`, `createArgument` operation, `voteUp` operation, `voteDown` operation, `voteUpCount`, `voteDownCount` have testids
- [ ] 6.2 Run tests, update testreport.md

## 7. ConTO View Page

- [x] 7.1 Add test: create a CON argument via createArgument operation, navigate into it, assert page container, view element, group, `title`, `description`, `createArgument` operation, `voteUp` operation, `voteDown` operation, `voteUpCount`, `voteDownCount` have testids
- [ ] 7.2 Run tests, update testreport.md

## 8. Final Validation

- [ ] 8.1 Run full test suite 20 times to confirm stability
- [ ] 8.2 Finalize testreport.md with summary, pass rates, and any discovered bugs
