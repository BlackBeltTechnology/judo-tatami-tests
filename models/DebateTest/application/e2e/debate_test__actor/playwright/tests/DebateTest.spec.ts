import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters } from '../helpers/utils';
import {
    DebateTOTransferObject_Table,
    DebateTOTransferObject_Form,
    DebateTOTransferObject_View,
    ProTOTransferObject_View,
    ConTOTransferObject_View,
    CreateArgumentInputCreateArgumentInput_Form,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test CRUD on recursive Aggregation', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const debateTableToolbar = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions;
    const debateFormGroup    = DebateTOTransferObject_Form.transferObject_Form.group;
    const debateFormActions  = DebateTOTransferObject_Form.actions;
    const debateView         = DebateTOTransferObject_View.transferObject_View;
    const debateViewActions  = DebateTOTransferObject_View.actions;
    const proView            = ProTOTransferObject_View.transferObject_View;
    const proViewActions     = ProTOTransferObject_View.actions;
    const proVoteGroup       = ProTOTransferObject_View.transferObject_View.group.group;
    const conView            = ConTOTransferObject_View.transferObject_View;
    const conViewActions     = ConTOTransferObject_View.actions;
    const conVoteGroup       = ConTOTransferObject_View.transferObject_View.group.group;
    const argFormGroup       = CreateArgumentInputCreateArgumentInput_Form.createArgumentInput_Form.group;
    const argFormActions     = CreateArgumentInputCreateArgumentInput_Form.actions;
    // Three Submit testids for CreateArgumentInput — one per parent-view context (DebateTO / Pro / Con).
    const argSubmitFromDebate = argFormActions.debateTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton.id;
    const argSubmitFromPro    = argFormActions.proTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton.id;
    const argSubmitFromCon    = argFormActions.conTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton.id;

    test('Test Create, Update, Delete on recursive derived aggregation relations', async ({ page }) => {
        const title0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description5 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description6 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description7 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description8 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description9 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle5 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle6 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle7 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle8 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle9 = TEST_DATA_PREFIX + faker.string.alpha(10);

        // ── Phase A: navigate and create root DebateTO ──
        await page.goto('');
        await page.getByTestId(Sidebar.navItems.accessTablePage.id).click();
        await page.getByTestId(debateTableToolbar.create.id).click();
        await page.getByTestId(debateFormGroup.title.id).locator('input').fill(title0);
        await page.waitForTimeout(800);
        await page.getByTestId(debateFormGroup.description.id).locator('input').click();
        await page.getByTestId(debateFormGroup.description.id).locator('input').fill(description0);
        await page.waitForTimeout(800);
        await page.getByTestId(debateFormActions.create.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Title', startOption: 'Like', option: 'Equal', value: title0, type: 'text' },
        ]);

        // ── Phase B: open root DebateTO view (DataGrid cell selected by content) ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: title0 }), /.*get$/)

        // ── Phase C: create argument0 (PRO) from DebateTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(debateView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle0);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(argumentTitle0);
        await page.waitForTimeout(800);
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description0);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(argSubmitFromDebate), /.*get$/);

        // ── Phase D: create argument1 (CON) from DebateTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(debateView.group.createArgument.id), /.*~template$/);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByTestId(argFormGroup.title.id).locator('input').click();
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle1);
        await page.waitForTimeout(800);
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description1);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argSubmitFromDebate), /.*get$/);

        // ── Phase E/F: open arg0 ProTOView; vote on it ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle0, exact: true }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(proVoteGroup.voteUpCount.id).locator('input')).toHaveValue('0');
        await expect(page.getByTestId(proVoteGroup.voteDownCount.id).locator('input')).toHaveValue('0');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteDown.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteUp.id), /.*~get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(proVoteGroup.voteUpCount.id).locator('input')).toHaveValue('3');
        await expect(page.getByTestId(proVoteGroup.voteDownCount.id).locator('input')).toHaveValue('1');

        // ── Phase G: create args 2 (PRO), 3 (PRO), 4 (CON), 5 (CON) from arg0 ProTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle2);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argSubmitFromPro), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle3);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argSubmitFromPro), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle4);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description4);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argSubmitFromPro), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle5);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description5);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(argSubmitFromPro), /.*get$/);
        await page.waitForTimeout(200);

        // ── Phase H: open arg2 ProTOView, then Back ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle2, exact: true }), /.*get$/)

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(proViewActions.back.id), /.*get$/);
        await page.waitForTimeout(200);

        // Assertions: arg0 ProTOView shows args 2-5 as children
        await expect(page.getByTestId(ProTOTransferObject_View._id)).toContainText(argumentTitle2);
        await expect(page.getByTestId(ProTOTransferObject_View._id)).toContainText(argumentTitle3);
        await expect(page.getByTestId(ProTOTransferObject_View._id)).toContainText(argumentTitle4);
        await expect(page.getByTestId(ProTOTransferObject_View._id)).toContainText(argumentTitle5);

        // ── Phase L: re-open arg2 ProTOView; vote ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle2, exact: true }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteDown.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteDown.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteDown.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proVoteGroup.voteUp.id), /.*~get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(proVoteGroup.voteUpCount.id).locator('input')).toHaveValue('2');
        await expect(page.getByTestId(proVoteGroup.voteDownCount.id).locator('input')).toHaveValue('3');
        await expect(page.getByTestId(proView.group.title.id).locator('input')).toHaveValue(argumentTitle2);
        await expect(page.getByTestId(proView.group.description.id).locator('input')).toHaveValue(description2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proViewActions.back.id), /.*get$/);

        // ── Phase N: arg3 ProTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle3, exact: true }), /.*get$/);

        await expect(page.getByTestId(proView.group.title.id).locator('input')).toHaveValue(argumentTitle3);
        await expect(page.getByTestId(proView.group.description.id).locator('input')).toHaveValue(description3);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proViewActions.back.id), /.*get$/);

        // ── Phase O: arg4 ConTOView (CON) ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle4, exact: true }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(conView.group.title.id).locator('input')).toHaveValue(argumentTitle4);
        await expect(page.getByTestId(conView.group.description.id).locator('input')).toHaveValue(description4);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conVoteGroup.voteUp.id), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conVoteGroup.voteDown.id), /.*~get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(conVoteGroup.voteUpCount.id).locator('input')).toHaveValue('5');
        await expect(page.getByTestId(conVoteGroup.voteDownCount.id).locator('input')).toHaveValue('1');

        // ── Phase P: create arg6 (PRO), arg7 (CON) from arg4 ConTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle6);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description6);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argSubmitFromCon), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle7);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description7);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argSubmitFromCon), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(ConTOTransferObject_View._id)).toContainText(argumentTitle6);
        await expect(page.getByTestId(ConTOTransferObject_View._id)).toContainText(argumentTitle7);

        // ── Phase R: open arg6 ProTOView (arg6 is PRO nested under arg4) ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle6, exact: true }), /.*get$/);

        await expect(page.getByTestId(proView.group.title.id).locator('input')).toHaveValue(argumentTitle6);
        await expect(page.getByTestId(proView.group.description.id).locator('input')).toHaveValue(description6);
        await expect(page.getByTestId(proVoteGroup.voteUpCount.id).locator('input')).toHaveValue('0');
        await expect(page.getByTestId(proVoteGroup.voteDownCount.id).locator('input')).toHaveValue('0');

        // ── Phase S: Back from arg6 ProTOView → arg4 ConTOView → arg0 ProTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proViewActions.back.id), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(conViewActions.back.id), /.*get$/);

        // ── Phase T: re-open arg2 ProTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle2, exact: true }), /.*get$/)

        // ── Phase U: create arg8 (PRO), arg9 (CON) from arg2 ProTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle8);
        await page.waitForTimeout(800);
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description8);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(argSubmitFromPro), /.*get$/);

        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(proView.group.createArgument.id), /.*~template$/);
        await page.getByTestId(argFormGroup.title.id).locator('input').fill(argumentTitle9);
        await page.waitForTimeout(800);
        await page.waitForTimeout(200);
        await page.getByTestId(argFormGroup.type.id).click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().click();
        await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill(description9);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(argSubmitFromPro), /.*get$/);

        await page.waitForTimeout(200);

        await expect(page.getByTestId(ProTOTransferObject_View._id)).toContainText(argumentTitle8);
        await expect(page.getByTestId(ProTOTransferObject_View._id)).toContainText(argumentTitle9);

        // ── Phase W: Back from arg2 ProTOView → arg0 ProTOView → DebateTOView ──
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(proViewActions.back.id), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByTestId(proViewActions.back.id), /.*get$/);

        // ── Phase X: delete root DebateTO ──
        await page.getByTestId(debateViewActions.delete.id).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.deleteAction.confirm.id).click();
    });

});
