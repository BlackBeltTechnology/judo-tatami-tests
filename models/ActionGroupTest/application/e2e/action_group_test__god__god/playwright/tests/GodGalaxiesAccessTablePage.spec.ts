import { test, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRowContent, assertRows, openAddAndApplyFilters, openClearAndApplyFilters } from './utils';

test.describe('The Galaxies Access Table Page loads, filters, and sorts data', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test.describe.configure({ retries : 2 });

    test('Loads data on Acces Table', async ({ page }) => {
        const galaxyName = 'AG-20';

        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText(galaxyName);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "real").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "nakedEye").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "darkMatter")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "intergalacticDust")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "interstellarMedium")).toBeEmpty();
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "discovered")).toBeEmpty();
    });

    test('String filters (eq, neq, like, matches) on Galaxies Access Table Page', async ({ page }) => {
        const galaxyName = 'Aris';

        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Aristaeus Cloud' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Dagger' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Crux Aristaeus' }, { cellName: 'constellation', textOperation: 'Have', value: 'Crimson Salmon' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'equal', value: 'AG-20', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'notEqual', value: 'AG-20', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(25);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'matches', value: 'AG-20', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'matches', value: 'AG-[20]+', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'matches', value: 'AG-[2]+', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'lessThan', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'greaterThan', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(25);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'constellation', textOperation: 'Have', value: 'Large Crown' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Andromeda Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Andromeda' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Antennae Galaxies' }, { cellName: 'constellation', textOperation: 'Have', value: 'Corvus' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'lessOrEqual', value: 'Adastreia Galaxy', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adastreia Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Choloepus Occidentalis' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'greaterOrEqual', value: 'Adastreia Galaxy', type: 'text' },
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
            { attributeName: 'magnitude', startOption: 'equal', option: 'equal', value: '4.1', type: 'numeric' },
            { attributeName: 'name', startOption: 'like', option: 'matches', value: '^(?!(T[0-9]+_)?TestGalaxy).*', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }],
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'equal', option: 'lessThan', value: '6.3', type: 'numeric' },
            { attributeName: 'name', startOption: 'like', option: 'matches', value: '^(?!(T[0-9]+_)?TestGalaxy).*', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(11);
        await assertRowContent(tableHelper, page, 1, [
            { cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }
        ]);
        await assertRowContent(tableHelper, page, 11, [
            { cellName: 'name', textOperation: 'Contain', value: 'Zeta Eusebeia' }, { cellName: 'magnitude', textOperation: 'Have', value: '5.7' }
        ]);

        await expect(page.getByRole('grid')).not.toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).not.toContainText('6.3');

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'equal', option: 'greaterThan', value: '6.3', type: 'numeric' },
            { attributeName: 'name', startOption: 'like', option: 'matches', value: '^(?!(T[0-9]+_)?TestGalaxy).*', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(5);
        await assertRowContent(tableHelper, page, 1, [
            { cellName: 'name', textOperation: 'Contain', value: 'BI-62' }, { cellName: 'magnitude', textOperation: 'Have', value: '7.4' }
        ]);
        await assertRowContent(tableHelper, page, 5, [
            { cellName: 'name', textOperation: 'Contain', value: 'Sculptor Galaxy' }, { cellName: 'magnitude', textOperation: 'Have', value: '7.2' }
        ]);

        await expect(page.getByRole('grid')).not.toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).not.toContainText('6.3');

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'equal', option: 'lessOrEqual', value: '6.3', type: 'numeric' },
            { attributeName: 'name', startOption: 'like', option: 'matches', value: '^(?!(T[0-9]+_)?TestGalaxy).*', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(12);
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
        await assertRowContent(tableHelper, page, 1, [
            { cellName: 'name', textOperation: 'Contain', value: 'Alcyoneus Nebula' }, { cellName: 'magnitude', textOperation: 'Have', value: '4.1' }
        ]);
        await assertRowContent(tableHelper, page, 12, [
            { cellName: 'name', textOperation: 'Contain', value: 'Zeta Eusebeia' }, { cellName: 'magnitude', textOperation: 'Have', value: '5.7' }
        ]);

        await openClearAndApplyFilters(page, apiHelper, 2);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'magnitude', startOption: 'equal', option: 'greaterOrEqual', value: '6.3', type: 'numeric' },
            { attributeName: 'name', startOption: 'like', option: 'matches', value: '^(?!(T[0-9]+_)?TestGalaxy).*', type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(6);
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
        await assertRowContent(tableHelper, page, 1, [
            { cellName: 'name', textOperation: 'Contain', value: 'Apus Euthenia' }, { cellName: 'magnitude', textOperation: 'Have', value: '6.3' }
        ]);
        await assertRowContent(tableHelper, page, 6, [
            { cellName: 'name', textOperation: 'Contain', value: 'Sculptor Galaxy' }, { cellName: 'magnitude', textOperation: 'Have', value: '7.2' }
        ]);
    });

    test('Sort on Galaxies Access Table Page', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await apiHelper.triggerAndWait(page, page.getByLabel("name"));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'AG-20' }, { cellName: 'constellation', textOperation: 'Have', value: 'Maia Borealis' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Acallaris' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Diamond' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adastreia Galaxy' }, { cellName: 'constellation', textOperation: 'Have', value: 'Choloepus Occidentalis' }],
        ]);

        await apiHelper.triggerAndWait(page, page.getByLabel("name"));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Zeta Proioxis' }, { cellName: 'constellation', textOperation: 'Have', value: 'Daubentonia' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Zeta Eusebeia' }, { cellName: 'constellation', textOperation: 'Have', value: 'Gopherus' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'ZC-999' }, { cellName: 'constellation', textOperation: 'Have', value: 'Eastern Lance' }],
        ]);

        await apiHelper.triggerAndWait(page, page.getByLabel("magnitude"));

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Milky Way' }, { cellName: 'magnitude', textOperation: 'Contain', value: '-6.5' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Large Magellanic Cloud' }, { cellName: 'magnitude', textOperation: 'Contain', value: '0.9' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'Omega Eioneus' }, { cellName: 'magnitude', textOperation: 'Contain', value: '1.1' }],
        ]);
    });
});
