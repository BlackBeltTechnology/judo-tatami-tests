import { expect, test, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { testIds } from '../helpers/TestIdHelper';
import {
  FlowerInfoTable,
  FlowerInputFlowerInput_Form,
  GardenInfoTable,
  GardenInfoView
} from '../helpers/visualElementIds/VisualElementIds';
import { createGarden, type Flower } from './extraUtils';

const api = new ApiHelper();
const tables = new TableHelper();
const forms = new FormHelper();

const relations = GardenInfoView.view.rELATIONS;
const FLOWERS = relations.flowers._id;
const RED_FLOWERS = relations.redFlowers._id;
const SELECTOR = FlowerInfoTable.table.table._id;

// Row operations are addressed by the action type the model assigns them, which
// is what the runtime stamps on the opened overflow menu.
const CHANGE_COLOR = 'openoperationinputform';
const CHANGE_TYPE = 'openoperationinputselector';

/** Opens a row's overflow menu and triggers one of its modeled operations. */
async function openRowOperation(
  page: Page,
  rowId: string,
  actionType: string,
  responsePattern: RegExp
): Promise<void> {
  await page.getByTestId(`${rowId}::action::overflow`).click();
  await api.triggerAndWaitWithRegex(
    page,
    page.getByTestId(`${rowId}::action::${actionType}`),
    responsePattern
  );
}

test.describe('An operation used twice as a row operation on a view, in tables representing two different relations.', () => {
  test('runs the same row operation from both the redFlowers and the flowers relation table', async ({
    page
  }) => {
    const gardenId = faker.string.uuid();
    const address = faker.location.streetAddress();
    // Operation-input range contains the whole FlowerInfo corpus, not only this
    // garden's rows. Unique colours make identity resolution unambiguous without
    // positional selectors or relying on seeded data.
    const run = faker.string.uuid();
    const rose: Flower = { type: 'Rose', colour: `X_TEST_rose_${run}` };
    const tulip: Flower = { type: 'Tulip', colour: 'red' };
    const orchid: Flower = { type: 'Orchid', colour: `X_TEST_orchid_${run}` };

    await api.gotoWithWait(page);
    await createGarden(api, page, gardenId, address, [rose, tulip, orchid]);

    const gardens = GardenInfoTable.table.table._id;
    await tables.applyFilter(
      page,
      api,
      gardens,
      page.getByTestId(testIds.button(GardenInfoTable.table.table.toolbarActions.filter)),
      address,
      { column: 'address' }
    );
    const gardenRow = await tables.resolveRenderedRowId(page, gardens, 'address', address);
    await api.triggerAndWaitWithRegex(
      page,
      page.getByTestId(`${gardenRow}::cell::address`),
      /.*~get$/
    );

    // redFlowers is the derived subset: only the red tulip qualifies.
    await expect(tables.getRows(page, FLOWERS)).toHaveCount(3);
    await expect(tables.getRows(page, RED_FLOWERS)).toHaveCount(1);
    const redRow = await tables.resolveRenderedRowId(page, RED_FLOWERS, 'colour', tulip.colour);
    await expect(page.getByTestId(`${redRow}::cell::type`)).toContainText(tulip.type);

    // First use: Change Color, invoked from the redFlowers relation table.
    await openRowOperation(page, redRow, CHANGE_COLOR, /.*template$/);
    await forms.setValue(page, FlowerInputFlowerInput_Form.flowerInput_Form.colour.id, 'green');
    await api.triggerAndWaitWithRegex(
      page,
      page.getByTestId(
        testIds.button(
          FlowerInputFlowerInput_Form.actions
            .gardenInfoViewRELATIONSRedFlowersChangeColorOperationFormCallButton
        )
      ),
      /.*~get$/
    );

    // Recolouring the tulip drops it out of the derived subset.
    await expect(tables.getRows(page, RED_FLOWERS)).toHaveCount(0);
    await expect(tables.getRows(page, FLOWERS)).toHaveCount(3);
    const greenRow = await tables.resolveRenderedRowId(page, FLOWERS, 'colour', 'green');
    await expect(page.getByTestId(`${greenRow}::cell::type`)).toContainText(tulip.type);

    // Second use: the same operation family invoked from the flowers relation
    // table, this time through its selector variant.
    await openRowOperation(page, greenRow, CHANGE_TYPE, /.*range$/);
    const candidate = await tables.resolveRenderedRowId(page, SELECTOR, 'colour', orchid.colour);
    // The selector grid is virtualized, so the candidate row is brought into
    // view before its selection control is actionable.
    const selectionCell = page.getByTestId(`${candidate}::cell::__check__`);
    await selectionCell.scrollIntoViewIfNeeded();
    await selectionCell.getByRole('checkbox').check();
    await api.triggerAndWaitWithRegex(
      page,
      page.getByTestId(
        testIds.button(FlowerInfoTable.actions.gardenInfoViewRELATIONSFlowersChangeTypeCallOperation)
      ),
      /.*~get$/
    );

    // The operation retypes the row it was invoked on; its identity is re-signed,
    // so it is resolved again rather than reused.
    await expect(tables.getRows(page, FLOWERS)).toHaveCount(3);
    await expect(tables.getRows(page, RED_FLOWERS)).toHaveCount(0);
    const retyped = await tables.resolveRenderedRowId(page, FLOWERS, 'colour', 'green');
    await expect(page.getByTestId(`${retyped}::cell::type`)).toContainText(orchid.type);

    const roseRow = await tables.resolveRenderedRowId(page, FLOWERS, 'colour', rose.colour);
    await expect(page.getByTestId(`${roseRow}::cell::type`)).toContainText(rose.type);
  });
});
