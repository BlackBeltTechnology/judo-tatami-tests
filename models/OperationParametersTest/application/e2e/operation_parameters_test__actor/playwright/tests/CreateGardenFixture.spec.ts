import { expect, test } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';
import { testIds } from '../helpers/TestIdHelper';
import { GardenInfoTable, GardenInfoView } from '../helpers/visualElementIds/VisualElementIds';
import { createGarden, type Flower } from './extraUtils';

const api = new ApiHelper();
const tables = new TableHelper();

test('createGarden persists a garden with its eager flowers through the modeled flow', async ({
  page
}) => {
  const id = faker.string.uuid();
  const address = faker.location.streetAddress();
  const flowers: Flower[] = [
    { type: 'Rose', colour: 'pink' },
    { type: 'Tulip', colour: 'red' },
    { type: 'Orchid', colour: 'white' }
  ];

  await api.gotoWithWait(page);
  await createGarden(api, page, id, address, flowers);

  const gardens = GardenInfoTable.table.table._id;
  await tables.applyFilter(
    page,
    api,
    gardens,
    page.getByTestId(testIds.button(GardenInfoTable.table.table.toolbarActions.filter)),
    address,
    { column: 'address' }
  );

  // The garden list row carries no row action at all, so the modeled way into
  // the view is the cell itself.
  const gardenRow = await tables.resolveRenderedRowId(page, gardens, 'address', address);
  await api.triggerAndWaitWithRegex(
    page,
    page.getByTestId(testIds.cellOf(gardenRow, 'address')),
    /.*~get$/
  );

  // The eager flowers are staged locally during the create flow, so their
  // persistence is only observable here. Asserting the row count first turns an
  // intermittently empty relation into an explicit count mismatch rather than a
  // timeout inside identity resolution.
  const flowersTable = GardenInfoView.view.rELATIONS.flowers._id;
  await expect(tables.getRows(page, flowersTable)).toHaveCount(flowers.length);

  for (const flower of flowers) {
    const row = await tables.resolveRenderedRowId(page, flowersTable, 'colour', flower.colour);
    await expect(page.getByTestId(testIds.cellOf(row, 'type'))).toContainText(flower.type);
  }
});
