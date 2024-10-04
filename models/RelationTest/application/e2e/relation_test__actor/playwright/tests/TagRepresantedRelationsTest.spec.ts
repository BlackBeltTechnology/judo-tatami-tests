import { test, expect, type Page } from '@playwright/test';
import { faker, tr } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from './utils';

test.describe('Test the collection relations as tag component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferAName: string, transferB1Name: string, transferC1Name: string,  transferE1Name: string) => {

        await page.goto('');
        await page.getByRole('button', { name: 'TransferObjectB' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TransferObjectC' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TransferObjectE' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);


        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferC1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.getByRole('button', { name: '󰌷' }).nth(1).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.getByRole('button', { name: '󰌷' }).nth(2).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferE1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferE1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
    };


    test('Test Collection Aggregation Composition Tag componenet (create, remove, removeAll) in Form Page (TransferE)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        const manyAggregationCompositionTagComponentId = "Actor/(esm/_2vNkEIF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"
        
        await page.goto('');

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        await page.waitForTimeout(200);

        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)

        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).toContainText(transferE2Name)

        await page.getByRole('button', { name: '󰅖' }).first().click();

        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)

        // check
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)
        await expect(page.getByRole('dialog')).toContainText(transferE3Name)

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAggregationCompositionTagComponentId}"]`).first()).toContainText(transferE1Name)
        await expect(page.locator(`div[id="${manyAggregationCompositionTagComponentId}"]`).first()).not.toContainText(transferE2Name)
        await expect(page.locator(`div[id="${manyAggregationCompositionTagComponentId}"]`).first()).toContainText(transferE3Name)

    });

    const selectTagElement = async (page, number, name) => {
        await page.getByRole('button', { name: '󰌷' }).nth(number).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 
    }

    test('Test Collection Aggregation Association Tag componenet (add, remove, removeAll) (TransferC)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3Name = TEST_DATA_PREFIX + faker.string.alpha(10);


        await page.goto('');

        const manyAggregationAssociationTagComponentId = "Actor/(esm/_2vWG8IF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"
        
        await page.goto('');

        await page.getByRole('button', { name: 'TransferObjectC' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TransferObjectC' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC2Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TransferObjectC' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC3Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        await page.waitForTimeout(200);

        await selectTagElement(page, 0, transferC1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name)

        await selectTagElement(page, 0, transferC2Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name)
        await expect(page.getByRole('dialog')).toContainText(transferC2Name)

        await page.getByRole('button', { name: '󰅖' }).nth(1).click();

        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferC1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferC2Name)

        // check
        await selectTagElement(page, 0, transferC1Name);
        await page.waitForTimeout(200);

        await selectTagElement(page, 0, transferC2Name);
        await page.waitForTimeout(200);

        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);

        await page.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferC2Name)
        await expect(page.getByRole('dialog')).toContainText(transferC3Name)

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAggregationAssociationTagComponentId}"]`).first()).toContainText(transferC1Name)
        await expect(page.locator(`div[id="${manyAggregationAssociationTagComponentId}"]`).first()).not.toContainText(transferC2Name)
        await expect(page.locator(`div[id="${manyAggregationAssociationTagComponentId}"]`).first()).toContainText(transferC3Name)

    });

    // Maybe this couldn't be a valid option in a form (Life cycle is different from the container)
    // Mixing created and not created element couse validation error (server error)
    test('Test Collection Association Association Tag componenet (add, create, remove, removeAll) (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);


        await page.goto('');

        const manyAssociationAssociationTagComponentId = "Actor/(esm/_2veCwIF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"
        
        await page.goto('');

        await page.getByRole('button', { name: 'TransferObjectB' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB2Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB3Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        await page.waitForTimeout(200);

        await selectTagElement(page, 1, transferB1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferB1Name)

        await selectTagElement(page, 1, transferB2Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferB1Name)
        await expect(page.getByRole('dialog')).toContainText(transferB2Name)

        await page.getByRole('button', { name: '󰅖' }).nth(2).click();

        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferB1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferB2Name)

        // check
        await selectTagElement(page, 1, transferB1Name);
        await page.waitForTimeout(200);

        await selectTagElement(page, 1, transferB2Name);
        await page.waitForTimeout(200);

        await selectTagElement(page, 1, transferB3Name);
        // instead of the add the create couse validation error
        // await page.getByRole('button', { name: '󱪝 Create' }).click();
        // await page.getByRole('textbox', { name: 'Field' }).fill(transferB3Name);
        // await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.waitForTimeout(200);


        await page.getByRole('button', { name: transferB2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferB1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferB2Name)
        await expect(page.getByRole('dialog')).toContainText(transferB3Name)

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).toContainText(transferB1Name)
        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferB2Name)
        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).toContainText(transferB3Name)

    });

    test('Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);


        await page.goto('');

        const manyAssociationAssociationTagComponentId = "Actor/(esm/_2veCwIF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"
        
        await page.goto('');

        await page.getByRole('button', { name: 'TransferObjectE' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        await page.waitForTimeout(200);

        await selectTagElement(page, 2, transferE1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)

        await selectTagElement(page, 2, transferE2Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).toContainText(transferE2Name)

        await page.getByRole('button', { name: '󰅖' }).nth(3).click();

        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)

        // check
        await selectTagElement(page, 2, transferE1Name);
        await page.waitForTimeout(200);

        await selectTagElement(page, 2, transferE2Name);
        await page.waitForTimeout(200);

        await selectTagElement(page, 2, transferE3Name);
        await page.waitForTimeout(200);


        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)
        await expect(page.getByRole('dialog')).toContainText(transferE3Name)

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferE1Name)
        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferE2Name)
        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferE3Name)

    });

});