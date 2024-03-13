import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../../../action_group_test__god/playwright/helpers/TableHelper';
import { ApiHelper } from '../../../action_group_test__god/playwright/helpers/ApiHelper';


test.describe('The Galaxies Access Table Page loads, filters, and sorts data', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test.describe.configure({ retries : 2});

    test('Loads data on Acces Table', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(25)

        const firstRow = tableHelper.getRow(page, 1);
        const secondRow = tableHelper.getRow(page, 2);
        const thirdRow = tableHelper.getRow(page, 3);

        await expect(tableHelper.getCell(firstRow, "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(firstRow, "constellation")).toHaveText('Maia Borealis');
        await expect(tableHelper.getCell(firstRow, "real").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(firstRow, "magnitude")).toBeEmpty();
        await expect(tableHelper.getCell(firstRow, "nakedEye").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(firstRow, "darkMatter")).toBeEmpty();
        await expect(tableHelper.getCell(firstRow, "intergalacticDust")).toBeEmpty();
        await expect(tableHelper.getCell(firstRow, "interstellarMedium")).toBeEmpty();
        await expect(tableHelper.getCell(firstRow, "discovered")).toBeEmpty();
        await expect(tableHelper.getCell(secondRow, "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(secondRow, "constellation")).toHaveText('Eastern Diamond');
        await expect(tableHelper.getCell(secondRow, "real").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(secondRow, "magnitude")).toBeEmpty();
        await expect(tableHelper.getCell(secondRow, "nakedEye").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(secondRow, "darkMatter")).toBeEmpty();
        await expect(tableHelper.getCell(secondRow, "intergalacticDust")).toBeEmpty();
        await expect(tableHelper.getCell(secondRow, "interstellarMedium")).toBeEmpty();
        await expect(tableHelper.getCell(secondRow, "discovered")).toBeEmpty();
        await expect(tableHelper.getCell(thirdRow, "name")).toHaveText('Adastreia Galaxy');
        await expect(tableHelper.getCell(thirdRow, "constellation")).toHaveText('Choloepus Occidentalis');
        await expect(tableHelper.getCell(thirdRow, "real").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(thirdRow, "magnitude")).toBeEmpty();
        await expect(tableHelper.getCell(thirdRow, "nakedEye").locator('> span')).toHaveClass('mdi mdi-close-circle false');
        await expect(tableHelper.getCell(thirdRow, "darkMatter")).toBeEmpty();
        await expect(tableHelper.getCell(thirdRow, "intergalacticDust")).toBeEmpty();
        await expect(tableHelper.getCell(thirdRow, "interstellarMedium")).toBeEmpty();
        await expect(tableHelper.getCell(thirdRow, "discovered")).toBeEmpty();
    });


    test('String filters (eq, neq, like, matches) on Galaxies Access Table Page', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Filter' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menuitem', { name: 'Name' }).click();
        await page.getByLabel('like').click();
        await page.getByRole('option', { name: 'like' }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('Aris');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Eastern Diamond');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Aristaeus Cloud');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Eastern Dagger');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('Crux Aristaeus');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "constellation")).toHaveText('Crimson Salmon');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByLabel('like').click();
        await page.getByRole('option', { name: 'equal', exact: true }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('AG-20');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByLabel('equal').click();
        await page.getByRole('option', { name: 'notEqual' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(25);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Eastern Diamond');

        await page.getByRole('button', { name: '󰈲 Filter' }).click();
        await page.getByLabel('notEqual').click();
        await page.getByRole('option', { name: 'matches' }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('AG-20');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('AG-[20]+');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('AG-[2]+');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await page.getByRole('button', { name: '󰈲 Filter' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'lessThan' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('Adastreia Galaxy');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);


        await expect(tableHelper.getRows(page)).toHaveCount(2);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Eastern Diamond');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'greaterThan' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(25);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Large Crown');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Andromeda Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Andromeda');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('Antennae Galaxies');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "constellation")).toHaveText('Corvus');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'lessOrEqual' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Eastern Diamond');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('Adastreia Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "constellation")).toHaveText('Choloepus Occidentalis');

        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'greaterOrEqual' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(25);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Adastreia Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Choloepus Occidentalis');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Large Crown');

        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('Andromeda Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "constellation")).toHaveText('Andromeda');
    });

    test('Number filters (eq, lt, gt, le, ge) on Galaxies Access Table Page', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Filter' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Magnitude').click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).fill('4.1');
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menuitem', { name: 'Name' }).click();
        await page.getByLabel('like').click();
        await page.getByRole('option', { name: 'matches' }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('^(?!(T[0-9]+_)?TestGalaxy).*');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (2)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toHaveText('4.1');

        await page.getByRole('button', { name: '󰈲 Filter (2)' }).click();
        await page.getByLabel('Operation').first().click();
        await page.getByRole('option', { name: 'lessThan' }).click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).click();
        await page.getByRole('spinbutton', { name: 'Magnitude' }).fill('6.3');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (2)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(11);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toHaveText('4.1');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 11), "name")).toContainText('Zeta Eusebeia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 11), "magnitude")).toHaveText('5.7');
        await expect(page.getByRole('grid')).not.toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).not.toContainText('6.3');

        
        await page.getByRole('button', { name: '󰈲 Filter (2)' }).click();
        await page.getByLabel('Operation').first().click();
        await page.getByRole('option', { name: 'greaterThan' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (2)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(5);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('BI-62');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toHaveText('7.4');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 5), "name")).toContainText('Sculptor Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 5), "magnitude")).toHaveText('7.2');
        await expect(page.getByRole('grid')).not.toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).not.toContainText('6.3');

        await page.getByRole('button', { name: '󰈲 Filter (2)' }).click();
        await page.getByLabel('Operation').first().click();
        await page.getByRole('option', { name: 'lessOrEqual' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (2)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(12);
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Alcyoneus Nebula');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toHaveText('4.1');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 12), "name")).toContainText('Zeta Eusebeia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 12), "magnitude")).toHaveText('5.7');

        await page.getByRole('button', { name: '󰈲 Filter (2)' }).click();
        await page.getByLabel('Operation').first().click();
        await page.getByRole('option', { name: 'greaterOrEqual' }).click();
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (2)' }));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451 
        await page.waitForTimeout(500);

        await expect(tableHelper.getRows(page)).toHaveCount(6);
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Apus Euthenia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toHaveText('6.3');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 6), "name")).toContainText('Sculptor Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 6), "magnitude")).toHaveText('7.2');
        await expect(page.getByRole('grid')).toContainText('Apus Euthenia');
        await expect(page.getByRole('grid')).toContainText('6.3');
    });

    test('Sort on Galaxies Access Table Page', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await apiHelper.triggerAndWait(page, page.getByLabel("name"));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451
        await page.waitForTimeout(500);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('AG-20');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Maia Borealis');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Acallaris');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Eastern Diamond');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('Adastreia Galaxy');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "constellation")).toHaveText('Choloepus Occidentalis')
        await apiHelper.triggerAndWait(page, page.getByLabel("name"));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451
        await page.waitForTimeout(500);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Zeta Proioxis');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "constellation")).toHaveText('Daubentonia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Zeta Eusebeia');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "constellation")).toHaveText('Gopherus');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('ZC-999');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "constellation")).toHaveText('Eastern Lance')
        await apiHelper.triggerAndWait(page, page.getByLabel("magnitude"));
        // TODO https://blackbelt.atlassian.net/browse/JNG-5451
        await page.waitForTimeout(500);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Milky Way');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "magnitude")).toContainText('-6.5');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('Large Magellanic Cloud');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "magnitude")).toContainText('0.9');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('Omega Eioneus');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "magnitude")).toContainText('1.1');
    });


});
