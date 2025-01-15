import { test, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRowContent, assertRows, openAddAndApplyFilters, openClearAndApplyFilters } from './utils';

test.describe('The Galaxies Access Table Page loads, filters, and sorts data', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Loads data on Access Table', async ({ page }) => {
        const galaxyName = 'AG-20';

        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);
        
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText(galaxyName);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "real").locator('> div span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "nakedEye").locator('> div span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "darkMatter")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "intergalacticDust")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "interstellarMedium")).toBeEmpty();  
        // await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "discovered")).toBeEmpty(); // if a table has many columns the last ones not rendered.
    });
    
    test('String filters (eq, neq, like, matches) on Galaxies Access Table Page', async ({ page }) => {
        const galaxyName = 'Aris';

        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Aristaeus Cloud' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Dagger' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Crux Aristaeus' }, { cellName: 'constellation', textOperation: 'Have', value: 'Crimson Salmon' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Equal', value: 'AG-20', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Not equal', value: 'AG-20', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(25);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: 'AG-20', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: 'AG-[20]+', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: 'AG-[2]+', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Less than', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Greater than', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(25);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'constellation', textOperation: 'Have', value: 'Large Crown' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Andromeda Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Andromeda' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Antennae Galaxies' }, { cellName: 'constellation', textOperation: 'Have', value: 'Corvus' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Less or equal', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adastreia Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Choloepus Occidentalis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Greater or equal', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(25);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adastreia Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Choloepus Occidentalis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'constellation', textOperation: 'Have', value: 'Large Crown' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Andromeda Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Andromeda' }],
        ]);
    });

    test('Number filters (eq, lt, gt, le, ge) on Galaxies Access Table Page', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'Equal', option: 'Equal', value: '4.1', type: 'numeric' },
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: '^Alcyo(.*)ula', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'Equal', option: 'Less than', value: '1', type: 'numeric' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Large Magellanic Cloud' }, { cellName: 'magnitude', textOperation: 'Have', value: '0.9' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Milky Way' }, { cellName: 'magnitude', textOperation: 'Have', value: '-6.5' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: '^Apus(.*)nia', type: 'text' },
            { attributeName: 'magnitude', startOption: 'Equal', option: 'Greater than', value: '6', type: 'numeric' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Apus Euthenia' }, { cellName: 'magnitude', textOperation: 'Have', value: '6.3' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'Equal', option: 'Less or equal', value: '7.2', type: 'numeric' },
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: '^[S|T](.*)Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRowContent(tableHelper, page, 1, [
            { cellName: 'name', textOperation: 'Contain', value: 'Sculptor Galaxy' }, { cellName: 'magnitude', textOperation: 'Have', value: '7.2' }
        ]);
        await assertRowContent(tableHelper, page, 2, [
            { cellName: 'name', textOperation: 'Contain', value: 'Triangulum Galaxy' }, { cellName: 'magnitude', textOperation: 'Have', value: '5.7' }
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'Equal', option: 'Greater or equal', value: '7.2', type: 'numeric' },
            { attributeName: 'name', startOption: 'Like', option: 'Matches', value: '^[S|T](.*)Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRowContent(tableHelper, page, 1, [
            { cellName: 'name', textOperation: 'Contain', value: 'Sculptor Galaxy' }, { cellName: 'magnitude', textOperation: 'Have', value: '7.2' }
        ]);
    });

    test('Sort on Galaxies Access Table Page', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: '^(?!X_TEST.*).*', type: 'text' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adastreia Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Choloepus Occidentalis' }],
        ]);

        await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'Name' }));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Zeta Proioxis' }, { cellName: 'constellation', textOperation: 'Have', value: 'Daubentonia' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Zeta Eusebeia' }, { cellName: 'constellation', textOperation: 'Have', value: 'Gopherus' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'ZC-999' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Lance' }],
        ]);

        await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'Magnitude' }));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Milky Way' }, { cellName: 'magnitude', textOperation: 'Contain', value: '-6.5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Large Magellanic Cloud' }, { cellName: 'magnitude', textOperation: 'Contain', value: '0.9' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Omega Eioneus' }, { cellName: 'magnitude', textOperation: 'Contain', value: '1.1' }],
        ]);
    });
});
