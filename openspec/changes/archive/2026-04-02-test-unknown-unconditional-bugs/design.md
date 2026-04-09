## Context

The `DataTestIdValidation.spec.ts` test suite currently covers most unconditional `data-testid` attributes but missed four IDs on the Star form and Galaxy create form. These pages require navigation (clicking into a row or pressing Create) before the IDs become visible, which is why they were not covered in the initial pass. Six bugs have already been documented; this change tests the remaining unconditional IDs to either confirm they work or discover new bugs.

## Goals / Non-Goals

**Goals:**
- Test `ViewGalaxyForm.actions.back.id` (create form back button)
- Test `ViewStarForm._id`, `ViewStarForm.form._id`, `ViewStarForm.form.group._id`, `ViewStarForm.actions.back.id` (Star form page)
- Test `stars.toolbarActions.refresh.id` (Stars embedded table refresh button — confirmed unconditional with `hiddenBy: false`)
- Document any new bugs found in `test-reports/testreport.md`

**Non-Goals:**
- Testing IDs already known to be broken (Bugs #1-#6)
- Testing conditional IDs that depend on model flags (export, remove, delete buttons)
- Fixing any bugs found — this is discovery only

## Decisions

**Add a new test block for Star form IDs:** The existing test navigates to the Galaxy view page and tests embedded Stars table IDs but never clicks into a Star row. A new test will click into a Star to reach the ViewStarForm page. This follows the existing pattern of dedicated test blocks per page.

**Add Galaxy create form back button to the existing form test:** The existing `form fields and actions have testids` test already navigates to the Galaxy create form. The back button assertion can be added there rather than creating a separate test, keeping navigation minimal.

**Reuse existing navigation helpers:** The test file already has patterns for navigating to the create form (clicking Create button) and opening rows (clicking View). The new tests will follow these established patterns.

## Risks / Trade-offs

**[Risk] Star form IDs might hit unknown bugs** → If any assertion fails, document as a new bug and skip the assertion (mark with `test.fixme` or comment) so the test suite stays green for passing tests.

**[Risk] Navigation timing** → Opening a Star row requires the Stars table to be populated. The existing test flow already creates test data and waits for the table, so this is low risk. Use existing `waitForElementToBeVisible` patterns.
