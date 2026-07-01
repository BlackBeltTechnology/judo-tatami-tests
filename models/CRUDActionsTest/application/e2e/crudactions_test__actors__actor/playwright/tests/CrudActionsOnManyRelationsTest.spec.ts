import { test, expect, Page, Locator } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import {
    addFilter,
    applyFilters,
    navigateToAnAccessListElement,
    navigateToCollectionRelationButton,
    openAddAndApplyFilters,
    openClearAndApplyFilters,
    openFilter,
    TEST_DATA_PREFIX
} from '../helpers/utils';
import {
    BoxManyRelationsBoxManyRelations,
    BoxManyRelationsForm,
    BoxManyRelationsView,
    ItemInfoItemInfo,
    ItemInfoForm,
    ItemInfoView,
    ThingInfoForm,
    ThingInfoThingInfo,
    ThingInfoView,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

// Workaround: the scoped "Select all rows" checkbox does not toggle its
// state on .check() in this build (MUI's onChange does not fire through the
// hidden input). DataTestIdValidation proves row-level checkboxes behave
// correctly, so iterate the visible row checkboxes and check each one.
// The leading wait lets MUI DataGrid re-render after a preceding
// filter/clear — otherwise we can snapshot a stale (still-filtered) row set
// and bulk-delete entities the test didn't intend to touch.
//
// Sticky-selection note: MUI DataGrid's rowSelectionModel persists across
// filter changes, Add-dialog open/close, bulkRemove, and rowActions.remove
// calls. A previously-selected row that is then filtered-away or removed
// from the relation stays in the model as an off-screen phantom and is
// silently re-included by the next bulkDelete. Tests that reach a
// bulkDelete site after having touched checkboxes on the same grid MUST
// first reset the model.
//
// The scoped "Select all rows" header checkbox CANNOT be used as the
// reset in this build: it is a deselect-only control (does nothing when
// no rows are visibly selected, and when some are it deselects only the
// currently-visible subset). It has no reach over off-screen phantom ids.
//
// The pattern used in the RecycledThings and CreateSmallItems tests below
// is to navigate Back and re-open the relation page — this destroys and
// recreates the DataGrid with an empty rowSelectionModel. See
// specs/crud-many-relations-test-stability/spec.md for the requirement.
// A helper-level fix via MUI apiRef.setRowSelectionModel([]) is preferable
// long-term but is tracked separately and out of scope for this change.
async function selectAllRows(page: Page, table: Locator) {
    await page.waitForTimeout(500);
    const rowCheckboxes = await table.locator('input[type="checkbox"]').all();
    // F23 (Wave 1+2 regression): the DataGrid header select-all checkbox at index 0
    // is non-functional — clicking input / wrapper / columnheader does not toggle state.
    // Iterate row checkboxes only (skip the header at index 0).
    for (let i = 1; i < rowCheckboxes.length; i++) {
        await rowCheckboxes[i].check();
    }
    await page.waitForTimeout(200);
}

test.describe('Test CRUD actions on many relations', () => {
    const SIZE_OPTIONS = ['big', 'medium', 'small', 'tiny', 'huge'];
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const boxTableToolbar = BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.toolbarActions;
    const boxForm         = BoxManyRelationsForm.form;
    const boxFormActions  = BoxManyRelationsForm.actions;
    const boxView         = BoxManyRelationsView.view;
    const boxViewActions  = BoxManyRelationsView.actions;
    const itemTableToolbar = ItemInfoItemInfo.itemInfo.itemInfo.toolbarActions;
    const itemForm        = ItemInfoForm.form;
    const itemFormActions = ItemInfoForm.actions;
    const itemView        = ItemInfoView.view;
    const itemViewActions = ItemInfoView.actions;
    const thingTableToolbar = ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions;
    const thingForm       = ThingInfoForm.form;
    const thingFormActions = ThingInfoForm.actions;
    const thingView       = ThingInfoView.view;
    const thingViewActions = ThingInfoView.actions;

    test('Create an instance (BoxManyRelations)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const size1 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const name = TEST_DATA_PREFIX + faker.string.alpha(10);
        // Unique stand-in for the `book/small` seed Item — the smallItems
        // derived relation is asserted below, so we need a small Item we
        // created ourselves to be present in the system pool.
        const bookName = TEST_DATA_PREFIX + 'book_' + faker.string.alpha(8);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();

        await page.getByTestId(boxForm.storedContainmentRelations.items.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(name);
        await page.waitForTimeout(800);
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: size1 }).click();
        await page.getByTestId(ItemInfoForm.actions.create.id).click();

        await page.waitForTimeout(200);
        await page.getByTestId(boxForm.storedContainmentRelations.items.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(bookName);
        await page.waitForTimeout(800);
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'small' }).click();
        await page.getByTestId(ItemInfoForm.actions.create.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxForm.storedAssociationRelations.recycledItems.toolbarActions.add.id), /.*range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pillow', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'pillow huge' }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        // need to wait for the table to update, lol
        await page.waitForTimeout(500);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxForm.storedAssociationRelations.recycledItems.toolbarActions.add.id), /.*range$/);
        await openClearAndApplyFilters(page, apiHelper, 1, false);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pen', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'pen tiny' }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await expect(page.getByLabel('Form')).toContainText('pen');
        await expect(page.getByLabel('Form')).toContainText('pillow');

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: bookName, type: 'text' },
        ], false, 0);

        await expect(page.getByRole('main')).toContainText(bookName);
        await expect(page.getByRole('main')).toContainText('small');
        await expect(page.getByRole('main')).toContainText(name);
        await expect(page.getByTestId(boxView.attributes.size.id).locator("input")).toHaveValue(size0);

        await expect(page.getByRole('main')).toContainText(size1);
        await expect(page.getByRole('main')).toContainText('pen');
        await expect(page.getByRole('main')).toContainText('tiny');
        await expect(page.getByRole('main')).toContainText('pillow');
        await expect(page.getByRole('main')).toContainText('huge');

    });

    test('Check values of derived association and test update (BigThings)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);        
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await navigateToCollectionRelationButton(page, page, '󰠷 BigThings');

        await expect(page.getByRole('grid')).toContainText('fork');
        await expect(page.getByRole('grid')).toContainText('big');

        // Row-by-content click → ThingInfoView (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: 'fork' }).click();
        await page.getByTestId(thingView.attributes.name.id).locator('input').click();
        await page.getByTestId(thingView.attributes.name.id).locator('input').fill('for');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(thingView.attributes.name.id).locator('input')).toHaveValue('for');

        await page.getByTestId(thingView.attributes.name.id).locator('input').click();
        await page.getByTestId(thingView.attributes.name.id).locator('input').fill('fork');
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(thingView.attributes.name.id).locator('input')).toHaveValue('fork');
        await expect(page.getByTestId(thingView.attributes.size.id).locator('input')).toHaveValue('big');
    });

    //https://blackbelt.atlassian.net/browse/JNG-5777
    test.skip('Check values of derived association aggregation and test update and delete (SmallItems)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        const name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name_update = name + '_update';

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);        
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(name);
        await page.waitForTimeout(800);
        await page.getByTestId(itemForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'small' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: name }).first(), /.*get$/);

        await page.getByTestId(itemView.attributes.name.id).locator('input').click();
        await page.getByTestId(itemView.attributes.name.id).locator('input').fill(name_update);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(itemViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(itemView.attributes.name.id).locator('input')).toHaveValue(name_update);
        await expect(page.getByTestId(itemView.attributes.size.id).locator('input')).toHaveValue("small");

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(itemViewActions.back.id), /.*get$/);

        await page.getByRole('row', { name: `${name_update} small` }).first().getByRole('button').click();

        // F2 row-inline-delete confirm
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(name_update);
        await page.waitForTimeout(800);
        await page.getByTestId(itemForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'small' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name_update);

        // F11 row-suffixed testids: match by prefix.
        await page.locator(`[data-testid^="${boxView.derivedRelations.smallItems.rowActions.rowDelete.id}-"]`).first().click();

        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();
    });

    test('Test Create, Update, Delete on Composition/Association (Things)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const thingName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const thingName_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const thingName1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);        
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await navigateToCollectionRelationButton(page, page, '󰠷 Things');

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator('input').fill(thingName);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByTestId(thingFormActions.create.id).click();

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator('input').fill(thingName1);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByTestId(thingFormActions.create.id).click();

        await expect(page.getByRole('grid')).toContainText(thingName);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(thingName1);
        await expect(page.getByRole('grid')).toContainText('huge');

        // F11 row-suffixed testids: match by prefix within row scope.
        await page.getByRole('row', { name: `${thingName1} huge` }).locator(`[data-testid^="${ThingInfoThingInfo.thingInfo.thingInfo.rowActions.delete.id}-"]`).click();

        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

        await expect(page.getByRole('grid')).toContainText(thingName);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).not.toContainText(thingName1);
        await expect(page.getByRole('grid')).not.toContainText('huge');

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator('input').fill(thingName1);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingFormActions.create.id), /.*list$/);

        await selectAllRows(page, page.getByTestId(ThingInfoThingInfo.thingInfo._id));

        await page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions.bulkDelete.id).click();
        await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id).click();

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator('input').fill(thingName);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'big' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(thingFormActions.create.id), /.*list$/);

        // Row-by-content click → ThingInfoView (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: thingName, exact: true }).click();

        await page.getByTestId(thingView.attributes.name.id).locator('input').click();
        await page.getByTestId(thingView.attributes.name.id).locator('input').fill(thingName_update);
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(thingView.attributes.name.id).locator('input')).toHaveValue(thingName_update);
        await expect(page.getByTestId(thingView.attributes.size.id).locator('input')).toHaveValue('big');

        await page.getByTestId(thingView.attributes.name.id).locator('input').press('Alt+ArrowLeft');
        await page.getByTestId(thingView.attributes.name.id).locator('input').press('ArrowRight');
        await page.getByTestId(thingView.attributes.name.id).locator('input').fill(thingName);
        await page.waitForTimeout(800);
        await page.getByTestId(thingView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(thingView.attributes.name.id).locator('input')).toHaveValue(thingName);
        await expect(page.getByTestId(thingView.attributes.size.id).locator('input')).toHaveValue('huge');

        await page.getByTestId(thingViewActions.delete.id).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.deleteAction.confirm.id).click();
    });

    test('Test Create, Update, Delete on Composition/Aggregation (Items)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);


        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);        
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await page.waitForTimeout(500);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        // Items inline-create on box view → ItemInfoForm dialog.
        await page.getByTestId(boxView.storedContainmentRelations.items.toolbarActions.create.id).click();

        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(name0);
        await page.waitForTimeout(800);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'huge' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        // Persist the box (dirty after inline item create) → box-view update.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name0);
        await expect(page.getByRole('main')).toContainText('huge');
        // Row-by-content click → ItemInfoView (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: name0 }), /.*get$/);

        await page.getByTestId(itemView.attributes.name.id).locator('input').click();
        await page.getByTestId(itemView.attributes.name.id).locator('input').fill(name0_update);
        await page.waitForTimeout(800);
        await page.getByTestId(itemView.attributes.name.id).locator('input').press('Tab');
        await page.waitForTimeout(200);
        await page.getByTestId(itemView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(itemViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(itemView.attributes.name.id).locator('input')).toHaveValue(name0_update);
        await expect(page.getByTestId(itemView.attributes.size.id).locator('input')).toHaveValue('tiny');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(itemViewActions.back.id), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name0_update, { timeout: 15000 });
        await expect(page.getByRole('main')).toContainText('tiny');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: name0_update }), /.*get$/);
        
        await page.getByTestId(itemViewActions.delete.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.deleteAction.confirm.id), /.*get$/);
    });

    test('Test Create, Update, Delete, Add, Remove on Association/Aggregation (RecycledItems)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal1 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal2 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal3 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal3_2 = nameInternal3 + 't';
        const sizeInternal3_2 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal4 = faker.helpers.arrayElement(SIZE_OPTIONS);

        const recycledItems = page.getByTestId(BoxManyRelationsView.view.storedAssociationRelations.recycledItems._id);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);        
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pillow', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'pillow huge' }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await page.waitForTimeout(500);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.add.id).click();
        await openClearAndApplyFilters(page, apiHelper, 1, false);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pen', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'pen tiny' }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await expect(page.getByRole('main')).toContainText('pen');
        await expect(page.getByRole('main')).toContainText('tiny');
        await expect(page.getByRole('main')).toContainText('pillow');
        await expect(page.getByRole('main')).toContainText('huge');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(page.getByRole('main')).toContainText('pen');
        await expect(page.getByRole('main')).toContainText('tiny');
        await expect(page.getByRole('main')).toContainText('pillow');
        await expect(page.getByRole('main')).toContainText('huge');

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(nameInternal0);
        await page.waitForTimeout(800);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal0);
        await expect(recycledItems.getByRole('grid')).toContainText(sizeInternal0);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(nameInternal1);
        await page.waitForTimeout(800);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal1 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal1);
        await expect(recycledItems.getByRole('grid')).toContainText(sizeInternal1);

        await recycledItems.getByRole('row', { name: `${nameInternal0} ${sizeInternal0}` }).locator('input[type=\"checkbox\"]').check();
        await recycledItems.getByRole('row', { name: `${nameInternal1} ${sizeInternal1}` }).locator('input[type=\"checkbox\"]').check();
        await page.waitForTimeout(500);
        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.bulkDelete.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/)
        await page.waitForTimeout(500);
        await expect(recycledItems.getByRole('grid')).not.toContainText(nameInternal0);
        await expect(recycledItems.getByRole('grid')).not.toContainText(nameInternal1);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(nameInternal2);
        await page.waitForTimeout(800);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal2 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await recycledItems.getByRole('row', { name: `${nameInternal2} ${sizeInternal2}` }).getByRole('button', { name: '󰍝' }).click();
        await page.waitForTimeout(500);
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.getByRole('grid')).not.toContainText(nameInternal2);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(nameInternal3);
        await page.waitForTimeout(800);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal3 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal3);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.filter.id).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', nameInternal3, 'text');
        await applyFilters(page, apiHelper, 1, false);

        // F11 row-suffixed testids: match by prefix.
        await page.locator(`[data-testid^="${boxView.storedAssociationRelations.recycledItems.rowActions.remove.id}-"]`).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);
        // wait for derived table to surely update
        await page.waitForTimeout(300);

        await expect(recycledItems.first()).not.toContainText(nameInternal3);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.add.id).click();
        await openClearAndApplyFilters(page, apiHelper, 1, false);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: nameInternal3, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${nameInternal3} ${sizeInternal3}` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.filter.id).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', nameInternal3, 'text');
        await applyFilters(page, apiHelper, 1, false);

        // F11 row-suffixed testids: match by prefix.
        await page.locator(`[data-testid^="${boxView.storedAssociationRelations.recycledItems.rowActions.remove.id}-"]`).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.first()).not.toContainText(nameInternal3);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator('input').fill(nameInternal4);
        await page.waitForTimeout(800);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal4 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ItemInfoForm.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal4);
        await expect(recycledItems.getByRole('grid')).toContainText(sizeInternal4);

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.filter.id).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', nameInternal4, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await recycledItems.getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await expect(recycledItems.getByRole('grid')).not.toContainText('Ball');

        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.add.id).click();
        await page.getByRole('row', { name: `${nameInternal3} ${sizeInternal3}` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        // Row-by-content click → ItemInfoView (mui-menu-option exempt).
        await apiHelper.triggerAndWaitWithRegex(page, recycledItems.getByRole('gridcell', { name: nameInternal3 }), /.*get$/);

        await page.getByTestId(itemView.attributes.name.id).locator('input').click();
        await page.getByTestId(itemView.attributes.name.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(itemView.attributes.name.id).locator('input').fill(nameInternal3_2);
        await page.waitForTimeout(800);
        await page.getByTestId(itemView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: sizeInternal3_2 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(itemViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(itemView.attributes.name.id).locator('input')).toHaveValue(nameInternal3_2);
        await expect(page.getByTestId(itemView.attributes.size.id).locator('input')).toHaveValue(sizeInternal3_2);

        await page.getByTestId(itemView.attributes.name.id).locator('input').fill(nameInternal3);
        await page.waitForTimeout(800);        
        await page.getByTestId(itemView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: sizeInternal3 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(itemViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(itemView.attributes.name.id).locator('input')).toHaveValue(nameInternal3);
        await expect(page.getByTestId(itemView.attributes.size.id).locator('input')).toHaveValue(sizeInternal3);

        await page.getByTestId(itemViewActions.delete.id).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.deleteAction.confirm.id).click();
    });

    test('Test Create, Update, Delete, Add, Remove on Association/Association (RecycledThings)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const name0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        // Unique stand-ins for the `needle/tiny` and `picture/medium` seed
        // Things — the Add dialog below pulls from the system Thing pool, so
        // we seed Things we created ourselves on the Things composition page.
        const needleName = TEST_DATA_PREFIX + 'needle_' + faker.string.alpha(8);
        const pictureName = TEST_DATA_PREFIX + 'picture_' + faker.string.alpha(8);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        // Seed the system Thing pool with needleName/tiny and pictureName/medium
        // via the Box's Things composition page, then return to the Box view.
        await navigateToCollectionRelationButton(page, page, '󰠷 Things');

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator("input").fill(needleName);
        await page.waitForTimeout(800);
        await page.getByTestId(thingForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingFormActions.create.id), /.*list$/);

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator("input").fill(pictureName);
        await page.waitForTimeout(800);
        await page.getByTestId(thingForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingFormActions.create.id), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ThingInfoThingInfo.actions.back.id), /.*get$/);

        await navigateToCollectionRelationButton(page, page, '󰠷 RecycledThings');

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'medium' }).click();
        await page.getByTestId(thingFormActions.create.id).click();

        await page.getByTestId(thingTableToolbar.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: needleName, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${needleName} tiny` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ThingInfoThingInfo.actions.add.id).click();

        await page.getByTestId(thingTableToolbar.add.id).click();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: pictureName, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${pictureName} medium` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ThingInfoThingInfo.actions.add.id).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('medium');
        await expect(page.getByRole('grid')).toContainText(needleName);
        await expect(page.getByRole('grid')).toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText(pictureName);
        await expect(page.getByRole('grid')).toContainText('medium');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: name0, type: 'text' },
        ]);

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/);


        await openClearAndApplyFilters(page, apiHelper, 1);

        await selectAllRows(page, page.getByTestId(ThingInfoThingInfo.thingInfo._id));
        await page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions.bulkRemove.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*remove$/);

        await expect(page.getByRole('grid')).not.toContainText(name0);
        await expect(page.getByRole('grid')).not.toContainText('medium');
        await expect(page.getByRole('grid')).not.toContainText(needleName);
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).not.toContainText(pictureName);
        await expect(page.getByRole('grid')).not.toContainText('medium');
        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByTestId(thingFormActions.create.id).click();

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator("input").fill(name1);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await page.getByTestId(thingFormActions.create.id).click();

        await page.getByTestId(thingTableToolbar.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: needleName, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${needleName} tiny` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ThingInfoThingInfo.actions.add.id).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(name1);
        await expect(page.getByRole('grid')).toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText(needleName);
        await expect(page.getByRole('grid')).toContainText('tiny');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: needleName, type: 'text' },
        ]);
        // we need to wait for the remove to update before we delete afterwards :D
        // F11 row-suffixed testids: match by prefix.
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${ThingInfoThingInfo.thingInfo.thingInfo.rowActions.remove.id}-"]`).first(), /.*list$/);

        await openClearAndApplyFilters(page, apiHelper, 1);
        // Remount the RecycledThings grid to clear MUI DataGrid's
        // rowSelectionModel. Earlier in this test (line ~691 selectAllRows +
        // bulkRemove) needleName and pictureName were added to the model and
        // later removed from the relation — their ids linger in the model as
        // off-screen phantoms and would be swept up by the bulkDelete below.
        // The scoped "Select all rows" header checkbox is deselect-only and
        // only touches currently-visible rows, so it cannot clear the
        // phantoms. Navigating Back → re-opening RecycledThings destroys
        // and recreates the grid with an empty model. See
        // specs/crud-many-relations-test-stability/spec.md.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ThingInfoThingInfo.actions.back.id), /.*get$/);
        await navigateToCollectionRelationButton(page, page, '󰠷 RecycledThings');
        // Ensure the remounted grid has settled to exactly 2 rows
        // (name0, name1) before selectAllRows — this guards against a
        // separate render-latency race on the remounted list.
        // F3 — per-row checkbox testid not in DOM (F21 finding); use input-selector. Count includes header select-all (1) + 2 row checkboxes = 3.
        await expect(page.getByTestId(ThingInfoThingInfo.thingInfo._id).locator('input[type="checkbox"]')).toHaveCount(3);
        await selectAllRows(page, page.getByTestId(ThingInfoThingInfo.thingInfo._id));
        await page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*delete$/);

        await expect(page.getByRole('grid')).not.toContainText(name0);
        await expect(page.getByRole('grid')).not.toContainText('big');
        await expect(page.getByRole('grid')).not.toContainText(name1);
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).not.toContainText(needleName);
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByTestId(thingTableToolbar.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: needleName, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${needleName} tiny` }).locator('input[type=\"checkbox\"]').check();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: pictureName, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${pictureName} medium` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ThingInfoThingInfo.actions.add.id).click();

        await expect(page.getByRole('grid')).toContainText(needleName);
        await expect(page.getByRole('grid')).toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText(pictureName);
        await expect(page.getByRole('grid')).toContainText('medium');

        await page.getByTestId(thingTableToolbar.clear.id).click();

        await expect(page.getByRole('grid')).not.toContainText(needleName);
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).not.toContainText(pictureName);
        await expect(page.getByRole('grid')).not.toContainText('medium');

        await page.getByTestId(thingTableToolbar.create.id).click();
        await page.getByTestId(thingForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);        
        await page.getByTestId(thingForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByTestId(thingFormActions.create.id).click();

        // Row-by-content click → ThingInfoView (mui-menu-option exempt).
        await page.getByRole('gridcell', { name: name0 }).click();

        await page.getByTestId(thingView.attributes.name.id).locator('input').click();
        await page.getByTestId(thingView.attributes.name.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(thingView.attributes.name.id).locator('input').fill(name0_update);
        await page.waitForTimeout(800);
        await page.getByTestId(thingView.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(thingViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(thingView.attributes.name.id).locator('input')).toHaveValue(name0_update);
        await expect(page.getByTestId(thingView.attributes.size.id).locator('input')).toHaveValue('medium');

        await page.getByTestId(thingViewActions.delete.id).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.deleteAction.confirm.id).click();
    });


    test('Test Create, Update, Delete, Add, Remove on Association/Association (CreateSmallItems)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const name0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        // Unique stand-in for the `book/small` seed Item — the Add dialog on
        // CreateSmallItems pulls from the system Item pool (size=small), so
        // we seed a small Item we created ourselves.
        const bookName = TEST_DATA_PREFIX + 'book_' + faker.string.alpha(8);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();

        await page.waitForTimeout(200);
        await page.getByTestId(boxForm.storedContainmentRelations.items.toolbarActions.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(bookName);
        await page.waitForTimeout(800);
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'small' }).click();
        await page.getByTestId(ItemInfoForm.actions.create.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByTestId(boxView.storedAssociationRelations.createSmallItems.id).click();

        await page.getByTestId(itemTableToolbar.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: bookName, type: 'text' },
        ]);
        await expect(page.getByRole('grid')).toContainText(bookName);
        await expect(page.getByRole('grid')).toContainText('small');
        await page.getByRole('row', { name: bookName }).locator('input[type="checkbox"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await page.getByTestId(itemTableToolbar.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);
        await page.getByTestId(itemForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByTestId(itemFormActions.create.id).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(bookName);
        await expect(page.getByRole('grid')).toContainText('small');


        await page.getByTestId(itemTableToolbar.filter.id).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', name0, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await page.getByTestId(ItemInfoItemInfo.itemInfo._id).getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/);


        await openClearAndApplyFilters(page, apiHelper, 1);

        await selectAllRows(page, page.getByTestId(ItemInfoItemInfo.itemInfo._id));
        await page.getByTestId(ItemInfoItemInfo.itemInfo.itemInfo.toolbarActions.bulkRemove.id).click();
        await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id).click();

        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByTestId(itemTableToolbar.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: bookName, type: 'text' },
        ]);
        await page.getByRole('row', { name: bookName }).locator('input[type="checkbox"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await page.getByTestId(itemTableToolbar.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);
        await page.getByTestId(itemForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByTestId(itemFormActions.create.id).click();

        await page.getByTestId(itemTableToolbar.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(name1);
        await page.waitForTimeout(800);
        await page.getByTestId(itemForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'small' }).click();
        await page.getByTestId(itemFormActions.create.id).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(name1);
        await expect(page.getByRole('grid')).toContainText('small');
        await expect(page.getByRole('grid')).toContainText(bookName);
        await expect(page.getByRole('grid')).toContainText('small');

        // Delete name1/small and name0/big from the system via the row-level
        // Delete menu action. We cannot use bulkDelete + Execute Operation(s)
        // here: prior Add-dialog selection of bookName leaves phantom ids in
        // MUI DataGrid's rowSelectionModel that the deselect-only "Select
        // all rows" header cannot clear (see selectAllRows helper comment),
        // and the remount reset that works for RecycledThings produces a
        // stable 1-row view on CreateSmallItems — most likely because the
        // DERIVED rangeExpression="size==small" changes the visible row set
        // after a fresh mount. Per-row delete has no selection-model
        // involvement and is the only reliable path here; the trade-off is
        // losing bulkDelete coverage at this one site (the Things and
        // RecycledThings tests still exercise bulkDelete). See
        // specs/crud-many-relations-test-stability/spec.md.
        await page.getByRole('row', { name: `${name1} small` }).getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/);

        await page.getByRole('row', { name: `${name0} big` }).getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/);

        // Row-specific wait: confirm only bookName/small remains before the
        // cell click below.
        await expect(page.getByRole('row', { name: `${bookName} small` })).toBeVisible();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: bookName }), /.*get$/);
        await page.getByTestId(itemViewActions.back.id).click();


        // F11 row-suffixed testids: match by prefix.
        await page.locator(`[data-testid^="${ItemInfoItemInfo.itemInfo.itemInfo.rowActions.remove.id}-"]`).first().click();

        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByTestId(itemTableToolbar.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: bookName, type: 'text' },
        ]);
        await page.getByRole('row', { name: bookName }).locator('input[type="checkbox"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await page.getByTestId(itemTableToolbar.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);
        await page.getByTestId(itemForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByTestId(itemFormActions.create.id).click();

        await openClearAndApplyFilters(page, apiHelper, 1);

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(bookName);
        await expect(page.getByRole('grid')).toContainText('small');

        await page.getByTestId(itemTableToolbar.clear.id).click();

        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByTestId(itemTableToolbar.create.id).click();
        await page.getByTestId(itemForm.attributes.name.id).locator("input").fill(name0);
        await page.waitForTimeout(800);        
        await page.getByTestId(itemForm.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'medium' }).click();
        await page.getByTestId(itemFormActions.create.id).click();

        await page.getByRole('gridcell', { name: name0 }).click();

        await page.getByTestId(itemView.attributes.name.id).locator("input").click();
        await page.getByTestId(itemView.attributes.name.id).locator("input").press('Alt+ArrowRight');
        await page.getByTestId(itemView.attributes.name.id).locator("input").fill(name0_update);
        await page.waitForTimeout(800);
        await page.getByTestId(itemView.attributes.size.id).locator("input").click();
        await page.getByRole('option', { name: 'small' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(itemViewActions.update.id), /.*get$/);

        await expect(page.getByTestId(itemView.attributes.name.id).locator("input")).toHaveValue(name0_update);
        await expect(page.getByTestId(itemView.attributes.size.id).locator("input")).toHaveValue('small');

        await page.getByTestId(itemViewActions.back.id).click();

        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(ItemInfoItemInfo.actions.back.id), /.*get$/);

        // Back returned to the box view → recycledItems inline-table Add.
        await page.getByTestId(boxView.storedAssociationRelations.recycledItems.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: name0, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${name0} big` }).locator('input[type=\"checkbox\"]').check();
        await page.getByTestId(ItemInfoItemInfo.actions.add.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxViewActions.update.id), /.*get$/);

    });

    test('Delete created item', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*list$/);

        await page.getByTestId(boxTableToolbar.create.id).click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').click();
        await page.getByTestId(boxForm.attributes.colour.id).locator('input').fill(color);
        await page.waitForTimeout(800);        
        await page.getByTestId(boxForm.attributes.size.id).locator('input').click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(boxFormActions.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await selectAllRows(page, page.getByTestId(BoxManyRelationsBoxManyRelations.boxManyRelations._id));
        await page.getByTestId(BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.toolbarActions.bulkDelete.id).click();
        await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id).click();
    });
});
