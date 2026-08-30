import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  FlowerInfoView,
  GardenPlanForm,
  GardenInfoTable,
  GardenerInfoForm,
  GardenerInfoView,
  GardenerInfoTable,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Testing static operations called from menu', () => {
  const apiHelper = new ApiHelper();
  const formHelper = new FormHelper();
  const tableHelper = new TableHelper();

  const menuOperation = (item: { id: string }) => testIds.navigation(item.id);

  test('Operation without input and output', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    // The menu click also issues non-operation requests on the same path, so
    // the operation's own POST is awaited rather than the first URL match.
    const [response] = await Promise.all([
      page.waitForResponse(
        r => r.request().method() === 'POST' && /.*createRandomGardener$/.test(r.url()),
      ),
      page.getByTestId(menuOperation(NavigationItems['menuItemOperation/createRandomGardener'])).click(),
    ]);

    expect(response.status()).toBe(204);
  });

  test('Operation with mapped output and without input', async ({ page }) => {
    const flowerType = 'Rose';
    const flowerColour = 'white static op';

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(menuOperation(NavigationItems['menuItemOperation/createRandomFlower'])),
      /.*createRandomFlower$/,
    );

    await expect(formHelper.getInput(page, FlowerInfoView.view.type.id)).toHaveValue(flowerType);
    await expect(formHelper.getInput(page, FlowerInfoView.view.colour.id)).toHaveValue(flowerColour);
  });

  test('Operation with unmapped input and mapped output', async ({ page }) => {
    const address = faker.string.alpha(10) + ' Street';

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(menuOperation(NavigationItems['menuItemOperation/createStaticGarden'])),
      /.*template$/,
    );

    await page
      .getByTestId(
        testIds.tab(
          GardenPlanForm.form.tabBar._id,
          GardenPlanForm.form.tabBar.group_2._id,
          1,
        ),
      )
      .click();
    await formHelper.setValue(page, GardenPlanForm.form.tabBar.group_2.address.id, address);
    await expect(
      formHelper.getInput(page, GardenPlanForm.form.tabBar.group_2.address.id),
    ).toHaveValue(address);

    // The dialog's own call button commits the operation; the form group's
    // custom action does not, and would leave the dialog covering the menu.
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(
        testIds.button(
          GardenPlanForm.actions.actorCreateStaticGardenCreateStaticGardenOperationFormCallButton,
        ),
      ),
      /.*createStaticGarden$/,
    );

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(testIds.navigation(NavigationItems.gardens.id)),
      /.*~list$/,
    );

    const gardenTable = GardenInfoTable.table.table._id;
    await tableHelper.applyFilter(
      page,
      apiHelper,
      gardenTable,
      page.getByTestId(testIds.button(GardenInfoTable.table.table.toolbarActions.filter)),
      address,
      { column: 'address' },
    );
    await expect(tableHelper.getRows(page, gardenTable)).toHaveCount(1);
  });

  test('Operation with mapped input and mapped output', async ({ page }) => {
    const gardenerName = faker.string.alpha(10);
    const gardenerNameAfterOP = gardenerName + ' Static Op';

    await apiHelper.gotoWithWait(page);

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(testIds.navigation(NavigationItems.gardeners.id)),
      /.*~list$/,
    );

    const gardenerTable = GardenerInfoTable.table.table._id;
    await page.getByTestId(testIds.button(GardenerInfoTable.table.table.toolbarActions.create)).click();
    await formHelper.setValue(page, GardenerInfoForm.form.name.id, gardenerName);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(testIds.button(GardenerInfoForm.actions.create)),
      /.*~list$/,
    );

    // The selector dialog renders the same modelled table as the Gardeners list,
    // so the list is left before opening it; the record stays in the backend.
    await apiHelper.gotoWithWait(page);
    await page
      .getByTestId(menuOperation(NavigationItems['menuItemOperation/createStaticGardener']))
      .click();

    // The operation input is a mapped selector: filter it down, then pick the row.
    await tableHelper.applyFilter(
      page,
      apiHelper,
      gardenerTable,
      page.getByTestId(testIds.button(GardenerInfoTable.table.table.toolbarActions.filter)),
      gardenerName,
      { column: 'name' },
    );
    await expect(tableHelper.getRows(page, gardenerTable)).toHaveCount(1);
    const selectedRowId = await tableHelper.resolveRenderedRowId(
      page,
      gardenerTable,
      'name',
      gardenerName,
    );
    // Selection re-signs the row identities, so the freshly resolved identity is
    // addressed directly rather than resolved a second time through selectRow.
    await page.getByTestId(`${selectedRowId}::cell::__check__`).click();
    await page.getByTestId(testIds.button(GardenerInfoTable.actions.callOperation)).click();

    await expect(formHelper.getInput(page, GardenerInfoView.view.name.id)).toHaveValue(
      gardenerNameAfterOP,
    );

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(testIds.navigation(NavigationItems.gardeners.id)),
      /.*~list$/,
    );
    await tableHelper.applyFilter(
      page,
      apiHelper,
      gardenerTable,
      page.getByTestId(testIds.button(GardenerInfoTable.table.table.toolbarActions.filter)),
      gardenerNameAfterOP,
      { column: 'name' },
    );
    await expect(tableHelper.getRows(page, gardenerTable)).toHaveCount(1);
  });
});
