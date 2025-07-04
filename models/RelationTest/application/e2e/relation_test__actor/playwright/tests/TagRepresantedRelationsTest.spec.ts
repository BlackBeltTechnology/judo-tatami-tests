import { test, expect, type Page } from '@playwright/test';
import { faker, tr } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';

test.describe('Test the collection relations as tag component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferAName: string, transferC1Name: string,  transferE1Name: string) => {

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferC1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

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
        
        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        await page.waitForTimeout(200);

        // create 
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name);


        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).toContainText(transferE2Name)

        // No clear all element in Aggregation Composition
        // clear all 
        // await page.getByRole('button', { name: '󰅖' }).first().click();

        // remove elements
        await page.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).not.toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);

        // remove element
        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name);
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name);
        await expect(page.getByRole('dialog')).toContainText(transferE3Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAggregationCompositionTagComponentId}"]`).first()).toContainText(transferE1Name)
        await expect(page.locator(`div[id="${manyAggregationCompositionTagComponentId}"]`).first()).not.toContainText(transferE2Name)
        await expect(page.locator(`div[id="${manyAggregationCompositionTagComponentId}"]`).first()).toContainText(transferE3Name)

    });

    const selectTagElement = async (page, number, name, waitForResponse = false) => {
        await page.getByRole('button', { name: '󰌷' }).nth(number).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: name }).click();
        if(waitForResponse) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*manyDerivedAssociationAssociation\/~list$/); 
            await page.waitForTimeout(200);
        } else {
            await page.getByRole('button', { name: '󱫄 Add' }).click(); 
            await page.waitForTimeout(200);
        }
    }

    test('Test Collection Aggregation Association Tag componenet (add, remove, removeAll) (TransferC)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        const manyAggregationAssociationTagComponentId = "Actor/(esm/_2vWG8IF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"
        
        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);

        await page.waitForTimeout(200);

        await selectTagElement(page, 0, transferC1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name);

        // automatic completion
        await Promise.all([page.waitForResponse(/.*range$/), page.getByRole('combobox').nth(1).fill(transferC2Name)])
        await page.getByRole('option', { name: transferC2Name }).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name);
        await expect(page.getByRole('dialog')).toContainText(transferC2Name);

        //clear all
        // await page.getByRole('button', { name: '󰅖' }).nth(1).click();
        await page.getByRole('button', { name: '󰅖' }).nth(0).click();

        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferC1Name);
        await expect(page.getByRole('dialog')).not.toContainText(transferC2Name);

        // seleciton dialog
        await selectTagElement(page, 0, transferC1Name);
        await page.waitForTimeout(200);

        // seleciton dialog
        await selectTagElement(page, 0, transferC2Name);
        await page.waitForTimeout(200);

        // seleciton dialog
        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);

        // remove one element
        await page.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name);
        await expect(page.getByRole('dialog')).not.toContainText(transferC2Name);
        await expect(page.getByRole('dialog')).toContainText(transferC3Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        // navigation
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAggregationAssociationTagComponentId}"]`).first()).toContainText(transferC1Name)
        await expect(page.locator(`div[id="${manyAggregationAssociationTagComponentId}"]`).first()).not.toContainText(transferC2Name)
        await expect(page.locator(`div[id="${manyAggregationAssociationTagComponentId}"]`).first()).toContainText(transferC3Name)

    });

    test('Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE) on Form', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        const manyAssociationAssociationTagComponentId = "Actor/(esm/_I-DdoIF5Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectE' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);
        await page.waitForTimeout(200);

        // selector dialog
        await selectTagElement(page, 1, transferE1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)

        // selector dialog
        await selectTagElement(page, 1, transferE2Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).toContainText(transferE2Name)

        // clear all button missing
        // await page.getByRole('button', { name: '󰅖' }).nth(2).click();
        await page.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)

        // selector dialog
        await selectTagElement(page, 1, transferE1Name);
        await page.waitForTimeout(200);

        // selector dialog
        await selectTagElement(page, 1, transferE2Name);
        await page.waitForTimeout(200);

        // selector dialog
        await selectTagElement(page, 1, transferE3Name);
        await page.waitForTimeout(200);


        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)
        await expect(page.getByRole('dialog')).toContainText(transferE3Name)

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferE1Name)
        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferE2Name)
        await expect(page.locator(`div[id="${manyAssociationAssociationTagComponentId}"]`).first()).not.toContainText(transferE3Name)

    });

    // https://blackbelt.atlassian.net/browse/JNG-5969
    test.skip('Test Collection Aggregation Composition Tag componenet (create, remove, removeAll) (TransferE) in Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const manyAggregationCompositionTagComponentId = 'div[id="Actor/(esm/_2vNkEIF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAggregationCompositionTagComponentId).first();

        const manyDerivedAggregationCompositionTagComponentId = 'div[id="Actor/(esm/_I-mQMIF5Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const derivedCompontenLocator = page.locator(manyAggregationCompositionTagComponentId).first();

        await expect(compontenLocator).toContainText(transferE1Name)

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE1Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE1Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);

        // clear all button missing
        //await compontenLocator.getByRole('button', { name: '󰅖' }).click();
        await compontenLocator.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE3Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // check
        await expect(compontenLocator).not.toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE3Name);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await page.waitForTimeout(200);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await page.waitForTimeout(200);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // //check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferE1Name , exact : true}), /.*get$/);
        await expect(page.getByRole('main')).toContainText(transferE1Name);

    });

    // Create is not enable in the tag component
    test('Test Collection Aggregation Association Tag componenet (create, remove, removeAll) (TransferC) in Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const manyAggregationAssociationTagComponentId = '[id="Actor/(esm/_2vWG8IF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAggregationAssociationTagComponentId).first();
        const componteInputLocator = page.locator('.MuiInputBase-root > ' + manyAggregationAssociationTagComponentId).first();

        const manyDerivedAggregationAssociationTagComponentId = '[id="Actor/(esm/_I-WYkIF5Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const derivedCompontenLocator = page.locator(manyDerivedAggregationAssociationTagComponentId).first();

        await expect(compontenLocator).toContainText(transferC1Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferC2Name)])
        await page.getByRole('option', { name: transferC2Name }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferC1Name);
        await expect(compontenLocator).toContainText(transferC2Name);
        await expect(derivedCompontenLocator).toContainText(transferC1Name);
        await expect(derivedCompontenLocator).toContainText(transferC2Name);

        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferC1Name);
        await expect(compontenLocator).toContainText(transferC2Name);
        await expect(compontenLocator).toContainText(transferC3Name);
        await expect(derivedCompontenLocator).toContainText(transferC1Name);
        await expect(derivedCompontenLocator).toContainText(transferC2Name);
        await expect(derivedCompontenLocator).toContainText(transferC3Name);

        // clear all
        // await compontenLocator.getByRole('button', { name: '󰅖' }).click();
        await compontenLocator.getByRole('button', { name: transferC1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferC3Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // check
        await expect(compontenLocator).not.toContainText(transferC1Name);
        await expect(compontenLocator).not.toContainText(transferC2Name);
        await expect(compontenLocator).not.toContainText(transferC3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC3Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferC1Name)])
        await page.getByRole('option', { name: transferC1Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferC2Name)])
        await page.getByRole('option', { name: transferC2Name }).click();
        await page.waitForTimeout(200);

        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // //check
        await expect(compontenLocator).toContainText(transferC1Name);
        await expect(compontenLocator).not.toContainText(transferC2Name);
        await expect(compontenLocator).toContainText(transferC3Name);
        await expect(derivedCompontenLocator).toContainText(transferC1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC2Name);
        await expect(derivedCompontenLocator).toContainText(transferC3Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferC1Name , exact : true}), /.*get$/);
        await expect(page.getByRole('main')).toContainText(transferC1Name);

    });

    test('Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE) on View Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectE' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        await page.waitForTimeout(200);

        const manyAggregationAssociationTagComponentId = '[id="Actor/(esm/_I-DdoIF5Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAggregationAssociationTagComponentId).first();
        const componteInputLocator = page.locator('.MuiInputBase-root > ' + manyAggregationAssociationTagComponentId).first();


        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE2Name)])
        await page.getByRole('option', { name: transferE2Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE1Name)])
        await page.getByRole('option', { name: transferE1Name }).click();
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);

        await selectTagElement(page, 2, transferE3Name);
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);

        // clear all
        // await compontenLocator.getByRole('button', { name: '󰅖' }).click();
        await compontenLocator.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE3Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).not.toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE1Name)])
        await page.getByRole('option', { name: transferE1Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE2Name)])
        await page.getByRole('option', { name: transferE2Name }).click();
        await page.waitForTimeout(200);

        await selectTagElement(page, 2, transferE3Name);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        
        // //check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*list$/); 
        
        await expect(compontenLocator).not.toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);
    });

    // Association Tag components
    test('Test Collection Association Composition Tag componenet (create, remove, removeAll) (TransferE) in Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE4Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const manyAggregationCompositionTagComponentId = 'div[id="Actor/(esm/_2vB94IF3Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAggregationCompositionTagComponentId).first();

        const manyDerivedAggregationCompositionTagComponentId = 'div[id="Actor/(esm/_I-e7cIF5Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const derivedCompontenLocator = page.locator(manyAggregationCompositionTagComponentId).first();

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/); 

        // check
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/); 

        // check
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);

        // clear all button missing
        //await compontenLocator.getByRole('button', { name: '󰅖' }).click();

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*manyAssociationComposition\/~list$/);

        await compontenLocator.getByRole('button', { name: transferE3Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*manyAssociationComposition\/~list$/);

        // check
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE3Name);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/);
        await page.waitForTimeout(200);
        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE4Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*manyAssociationComposition\/~list$/);

        await page.waitForTimeout(200);
        // check
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(compontenLocator).toContainText(transferE4Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE4Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferE3Name , exact : true}), /.*get$/);
        await expect(page.getByRole('main')).toContainText(transferE3Name);

    });

    test('Test Collection Association Association Tag componenet (create, remove, removeAll) (TransferB) in View Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await Promise.all([page.waitForResponse(/.*judo-color-logo.png$/), page.goto('')]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const manyAssociationAssociationTagComponentId = '[id="Actor/(esm/_XlpxEIYXEe-coskv_PjoTA)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAssociationAssociationTagComponentId).first();
        const componteInputLocator = page.locator('.MuiInputBase-root > ' + manyAssociationAssociationTagComponentId).first();

        const manyDerivedAssociationAssociationTagComponentId = '[id="Actor/(esm/_I-MnkIF5Ee-M3fhNedgt-g)/TabularReferenceFieldRelationDefinedTable"]'
        const derivedCompontenLocator = page.locator(manyDerivedAssociationAssociationTagComponentId).first();

        // await expect(compontenLocator).toContainText(transferB1Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferB1Name)])

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: transferB1Name }), /.*manyDerivedAssociationAssociation\/~list$/);
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferB1Name);
        await expect(derivedCompontenLocator).toContainText(transferB1Name);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyDerivedAssociationAssociation\/~list$/);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyDerivedAssociationAssociation\/~list$/); 
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferB1Name);
        await expect(compontenLocator).toContainText(transferB2Name);
        await expect(compontenLocator).toContainText(transferB3Name);
        await expect(derivedCompontenLocator).toContainText(transferB1Name);
        await expect(derivedCompontenLocator).toContainText(transferB2Name);
        await expect(derivedCompontenLocator).toContainText(transferB3Name);

        // cleare all        
        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: '󰅖' }), /.*manyDerivedAssociationAssociation\/~list$/); 
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).not.toContainText(transferB1Name);
        await expect(compontenLocator).not.toContainText(transferB2Name);
        await expect(compontenLocator).not.toContainText(transferB3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB3Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferB1Name)])
        await page.getByRole('option', { name: transferB1Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferB2Name)])
        await page.getByRole('option', { name: transferB2Name }).click();
        await page.waitForTimeout(200);

        await selectTagElement(page, 1, transferB3Name, true);
        await page.waitForTimeout(200);

        // Remove
        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferB2Name , exact : true}).locator(`> svg`), /.*manyDerivedAssociationAssociation\/~list$/); 
        await page.waitForTimeout(200);

        //check
        await expect(compontenLocator).toContainText(transferB1Name);
        await expect(compontenLocator).not.toContainText(transferB2Name);
        await expect(compontenLocator).toContainText(transferB3Name);
        await expect(derivedCompontenLocator).toContainText(transferB1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB2Name);
        await expect(derivedCompontenLocator).toContainText(transferB3Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferB1Name , exact : true}), /.get$/);
        await expect(page.getByRole('main')).toContainText(transferB1Name);

    });


});
