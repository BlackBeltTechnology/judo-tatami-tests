import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import { BoxSingleRelationsView } from '../helpers/visualElementIds/VisualElementIds';


test.describe('Test CRUD actions on single relations', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Check values', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/)

        await expect(page.getByLabel('Colour')).toHaveValue(color);
        await expect(page.getByLabel('Size')).toHaveValue('huge');
    });

    test('Test Update on Derived Derived/Aggregation (RedLid)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        await expect(page.getByLabel('Colour')).toHaveValue(color);
        await expect(page.getByLabel('Size')).toHaveValue('huge');

        const lidLocator = page.getByTestId(BoxSingleRelationsView.view.storedAssociationRelations.lid.id).first();
        await lidLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Colour' }).fill('Red');
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);

        const redLidLocator = page.getByTestId(BoxSingleRelationsView.view.derivedRelations.redLid.id).first();
        await redLidLocator.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByLabel('Colour')).toHaveValue('Red');
        await expect(page.getByLabel('Size')).toHaveValue('big');

        await page.getByLabel('Colour').click();

        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Silver');
        await page.getByLabel('Size').click();
        await page.waitForTimeout(200); 
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        // JNG-5625 ////////////////////////////////////////////////////
        await expect(page.getByLabel('Colour')).toHaveValue('Silver');
        await expect(page.getByLabel('Size')).toHaveValue('medium');
        ////////////////////////////////////////////////////////////////

        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Red');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'big' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });
    

    test('Test Update on Derived Derived/Association (RedLining)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        const liningLocator = page.getByTestId(BoxSingleRelationsView.view.storedContainmentRelations.lining.id).first();
        await liningLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Colour' }).fill('Red');
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: 'Open' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);

        await page.getByRole('button', { name: '󰠷 RedLining' }).click();

        await expect(page.getByLabel('Colour')).toHaveValue('Red');
        await expect(page.getByLabel('Size')).toHaveValue('tiny');

        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Silver');
        await page.getByLabel('Size').click();
        await page.waitForTimeout(200); 
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        // JNG-5625 ////////////////////////////////////////////////////
        await expect(page.getByLabel('Colour')).toHaveValue('Silver');
        await expect(page.getByLabel('Size')).toHaveValue('medium');
        ////////////////////////////////////////////////////////////////

        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Red');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });

    test('Test Update on Derived Composition/Aggregation (Lining)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color1 = TEST_DATA_PREFIX + faker.string.alpha(10);

        const componentLocator = page.getByTestId(BoxSingleRelationsView.view.storedContainmentRelations.lining.id).first();

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByRole('button', { name: '󱪝' }).first().click();

        await page.getByRole('textbox', { name: 'Colour' }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.waitForTimeout(200); 
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);

        await componentLocator.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByLabel('Colour')).toHaveValue(color);
        await expect(page.getByLabel('Size')).toHaveValue('medium');

        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'small' }).click();

        await expect(page.getByLabel('Size')).toHaveValue('small');

        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').press('Meta+Shift+ArrowRight');
        await page.getByLabel('Colour').fill(color1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Colour')).toHaveValue(color1);
        await expect(page.getByLabel('Size')).toHaveValue('small');

    });

    test('Test Update on Derived Association/Aggregation (Lid)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color1_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const color2 = TEST_DATA_PREFIX + faker.string.alpha(10);

        const componentLocator = page.getByTestId(BoxSingleRelationsView.view.storedAssociationRelations.lid.id).first();

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: color }), /.*get$/);

        await componentLocator.getByRole('button', { name: '󰌷' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: 'Gray', type: 'text' },
        ]);

        await page.getByRole('row', { name: 'Select row Gray tiny' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Set' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await page.waitForTimeout(200);
        await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toHaveValue('Gray');
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: 'Gold', type: 'text' },
        ]);

        await page.getByRole('row', { name: 'Select row Gold small' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Set' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);
        await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toHaveValue('Gold');
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toBeEmpty();

        await componentLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Colour' }).fill(color2);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();        

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await componentLocator.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Colour' }).fill(color1);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);
        await componentLocator.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByLabel('Colour')).toHaveValue(color1);
        await expect(page.getByLabel('Size')).toHaveValue('tiny');

        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'big' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Colour')).toHaveValue(color1);
        await expect(page.getByLabel('Size')).toHaveValue('big');

        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').fill(color1_update);
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'small' }).click();
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await expect(page.getByLabel('Colour')).toHaveValue(color1_update);
        await expect(page.getByLabel('Size')).toHaveValue('small');

        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.waitForTimeout(200);
        await componentLocator.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toBeEmpty();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color2, type: 'text' },
        ]);
        await page.getByRole('gridcell', { name: color2 }).click();

        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);
        await componentLocator.getByRole('button', { name: '󰈈' }).click();
        await page.getByLabel('Size').click();
        await page.waitForTimeout(200); 
        await page.getByRole('option', { name: 'medium' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Size')).toHaveValue('medium');
        await expect(page.getByLabel('Colour')).toHaveValue(color2);

        await page.getByRole('button', { name: '󰁍 Back' }).click();

    });
});