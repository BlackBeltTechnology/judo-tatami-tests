import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';


test.describe('Test CRUD actions on single relations', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();
    test.describe.configure({ mode: 'serial' });

    test('Create instance (BoxSingleRelation)', async ({ page }) => {

        await page.goto('');
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill('Black');
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();
    });

    test('Check values', async ({ page }) => {
        await page.goto('');
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('cell', { name: 'Black' }), /.*get$/)
        await expect(page.getByLabel('Colour')).toHaveValue('Black');
        await expect(page.getByLabel('huge')).toContainText('huge');
    });

    test('Test Update on Derived Derived/Aggregation (RedLid)', async ({ page }) => {
        await page.goto('');
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('cell', { name: 'Black' }), /.*get$/);
        await expect(page.getByLabel('Colour')).toHaveValue('Black');
        await expect(page.getByLabel('huge')).toContainText('huge');
        await page.getByRole('button', { name: '󰈈' }).click();
        await expect(page.getByLabel('Colour')).toHaveValue('Red');
        await expect(page.getByLabel('big')).toContainText('big');
        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Silver');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        // JNG-5625 ////////////////////////////////////////////////////
        await expect(page.getByLabel('Colour')).toHaveValue('Silver');
        await expect(page.getByLabel('medium')).toContainText('medium');
        ////////////////////////////////////////////////////////////////
        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Red');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'big' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });
    

    test('Test Update on Derived Derived/Association (RedLid)', async ({ page }) => {
        await page.goto('');
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('cell', { name: 'Black' }), /.*get$/);
        await page.getByRole('button', { name: 'RedLining 󰁔' }).click();
        await expect(page.getByLabel('Colour')).toHaveValue('Red');
        await expect(page.getByLabel('tiny')).toContainText('tiny');
        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Silver');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        // JNG-5625 ////////////////////////////////////////////////////
        await expect(page.getByLabel('Colour')).toHaveValue('Silver');
        await expect(page.getByLabel('medium')).toContainText('medium');
        ////////////////////////////////////////////////////////////////
        await page.getByLabel('Colour').press('Alt+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Red');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });

    test('Test Update on Derived Composition/Aggregation (Lining)', async ({ page }) => {
        await page.goto('');
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('cell', { name: 'Black' }), /.*get$/);
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Colour' }).fill('Black');
        await page.getByLabel('​', { exact: true }).click();
        await page.getByRole('option', { name: 'medium' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await page.getByRole('button', { name: '󰈈' }).nth(1).click();
        await expect(page.getByLabel('Colour')).toHaveValue('Black');
        await expect(page.getByLabel('medium')).toContainText('medium');
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'small' }).click();
        await expect(page.getByLabel('small')).toContainText('small');
        await page.getByLabel('Colour').click();
        await page.getByLabel('Colour').press('Meta+Shift+ArrowRight');
        await page.getByLabel('Colour').fill('Silver');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Colour')).toHaveValue('Silver');
        await expect(page.getByLabel('small')).toContainText('small');
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByLabel('Lining')).toHaveValue('Silver');
    });



    test('Test Update on Derived Association/Aggregation (Lid)', async ({ page }) => {
          await page.goto('');
          await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Single' }), /.*list$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('cell', { name: 'Black' }), /.*get$/);
          await page.getByRole('button', { name: '󰌷' }).click();
          await page.getByRole('row', { name: 'Select row Gray tiny' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Set' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
          await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toHaveValue('Gray');
          await page.getByRole('button', { name: '󰅀' }).nth(2).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);
          await page.getByRole('row', { name: 'Select row Gold small' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Set' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
          await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toHaveValue('Gold');
          await page.getByRole('button', { name: '󰅀' }).nth(2).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
          await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toBeEmpty();
          await page.getByRole('button', { name: '󱪝' }).click();
          await page.getByRole('textbox', { name: 'Colour' }).fill('Blue');
          await page.getByLabel('​', { exact: true }).click();
          await page.getByRole('option', { name: 'tiny' }).click();
          await page.getByRole('button', { name: '󰆓 Create' }).click();
          await page.getByRole('button', { name: '󰈈' }).nth(2).click();
          await expect(page.getByLabel('Colour')).toHaveValue('Blue');
          await expect(page.getByLabel('tiny')).toContainText('tiny');
          await page.getByLabel('Size').click();
          await page.getByRole('option', { name: 'big' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
          await expect(page.getByLabel('Colour')).toHaveValue('Blue');
          await expect(page.getByLabel('big')).toContainText('big');
          await page.getByLabel('Colour').click();
          await page.getByLabel('Colour').press('Alt+ArrowRight');
          await page.getByLabel('Colour').fill('Bluee');
          await page.getByLabel('Size').click();
          await page.getByRole('option', { name: 'small' }).click();
          page.getByRole('button', { name: '󰆓 Update' }).click();
          await expect(page.getByLabel('Colour')).toHaveValue('Bluee');
          await expect(page.getByLabel('small')).toContainText('small');
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰅀' }).nth(2).click();
          await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
          await page.getByRole('button', { name: 'Yes' }).click();
          await expect(page.getByRole('combobox', { name: 'Lid', exact: true })).toBeEmpty();
          await page.getByLabel('Lid', { exact: true }).click();
          await page.getByRole('option', { name: 'Red' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 
          await page.getByRole('button', { name: '󰈈' }).nth(2).click();
          await page.getByLabel('Size').click();
          await page.getByRole('option', { name: 'medium' }).click();
          page.getByRole('button', { name: '󰆓 Update' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰈈' }).first().click();
          await expect(page.getByLabel('medium')).toContainText('medium');
          await expect(page.getByLabel('Colour')).toHaveValue('Red');
          await page.getByLabel('Size').click();
          await page.getByRole('option', { name: 'big' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('row', { name: 'Select row Black huge' }).getByRole('button').click();
          await page.getByRole('button', { name: 'Yes' }).click();
    });
});