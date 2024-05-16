import { test } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, openAddAndApplyFilters } from './utils';

test.describe('Test Single Association View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Can navigate from creature view page to planet view page', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󱗃 Creatures' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: 'Adam', type: 'text' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adam' }, { cellName: 'id', textOperation: 'Contain', value: '1' }],
        ]);

        await page.getByRole('gridcell', { name: 'Adam' }).click();
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);  

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: 'Adam', type: 'text' },
        ], false);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adam' }, { cellName: 'id', textOperation: 'Contain', value: '1' }],
        ]);
    });
});
