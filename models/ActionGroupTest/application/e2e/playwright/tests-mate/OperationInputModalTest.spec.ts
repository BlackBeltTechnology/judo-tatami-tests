import { test, expect, type Page } from '@playwright/test';


test.describe('Test Operation Input Modal', () => {
    test('Creature is succesfull', async ({ page }) => {
        await page.goto('http://localhost:5173/#/God/Galaxies/AccessTablePage');
        await page.getByRole('cell', { name: 'Acallaris' }).click();
        await page.getByRole('cell', { name: 'aaa' }).click();
        await page.getByRole('cell', { name: 'asd dfff' }).click();
        await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
        await expect(page.getByLabel('Id *')).toHaveValue('6');
        await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue('Creature');
        await page.getByLabel('Id *').click();
        await page.getByLabel('Id *').fill('5');
        await page.getByRole('button', { name: '󱗃 Submit' }).click();
        await expect(page.locator('#notistack-snackbar')).toContainText('An internal server error occurred.');
        await page.locator('.go703367398 > .MuiButtonBase-root').click();
        await page.getByLabel('Id *').click();
        await page.getByLabel('Id *').fill('6');
        await page.getByRole('button', { name: '󱗃 Submit' }).click();
        await page.getByText('Operation executed').click();
        await expect(page.locator('#notistack-snackbar')).toContainText('Operation executed successfully');
        await expect(page.getByRole('grid')).toContainText('Creature');
        await expect(page.getByRole('grid')).toContainText('6');
        await page.getByRole('grid').getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
    });
})



