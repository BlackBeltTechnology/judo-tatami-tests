import { expect, test, type Response } from '@playwright/test';
import { getButtonTestId } from '@judo/test-ids';
import {
  NavigationItems,
  TransferObjectATransferObject_Form,
  TransferObjectATransferObject_Table,
  TransferObjectATransferObject_View
} from '../helpers/visualElementIds/VisualElementIds';
import { ApiHelper } from '../helpers/ApiHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';

test('adapts generated model identities to runtime source IDs', () => {
  expect(testIds.table(TransferObjectATransferObject_Table._id)).not.toContain('Actor/(esm/');
  expect(testIds.input(TransferObjectATransferObject_View.transferObject_View.field.id)).not.toContain('Actor/(esm/');
  expect(() => testIds.table('')).toThrow('model element ID must not be empty');
});

test('delegates relation field descendant roles to the pinned contract', () => {
  const relationField = TransferObjectATransferObject_Form.transferObject_Form.singleAggregationAssociation.id;

  expect(testIds.fieldRole(relationField, 'autocomplete')).toBe('field::_UqHSgM-fEe27c5LD4UmIwA::autocomplete');
  expect(testIds.fieldRole(relationField, 'button', 'set')).toBe('field::_UqHSgM-fEe27c5LD4UmIwA::button::set');
});

test('addresses enumeration options by member value, never by position', () => {
  const enumField = TransferObjectATransferObject_Form.transferObject_Form.field.id;
  const root = testIds.field(enumField);

  expect(testIds.enumOption(enumField, 'ACTIVE')).toBe(`${root}::option::ACTIVE`);
  expect(() => testIds.enumOption(enumField, '')).toThrow('enumeration option value must not be empty');
});

test('runtime relation form exposes unique field descendants', async ({ page }) => {
  const form = TransferObjectATransferObject_Form.transferObject_Form;
  const table = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table;
  const primitiveRoot = byTestId(page, testIds.field(form.field.id));
  const primitiveInput = byTestId(page, testIds.input(form.field.id));
  const relationField = form.singleAggregationAssociation.id;
  const relationDescendants = [
    testIds.field(relationField),
    testIds.fieldRole(relationField, 'autocomplete'),
    testIds.fieldRole(relationField, 'input'),
    testIds.fieldRole(relationField, 'button', 'set')
  ];

  await page.setViewportSize({ width: 1920, height: 1080 });
  await new ApiHelper().gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click();
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  await expect(primitiveRoot).toHaveCount(1);
  await expect(primitiveInput).toHaveCount(1);
  expect(await primitiveRoot.elementHandle()).not.toBe(await primitiveInput.elementHandle());
  expect(new Set(relationDescendants).size).toBe(relationDescendants.length);

  for (const testId of relationDescendants) {
    await expect(byTestId(page, testId)).toHaveCount(1);
  }
});

test('allows a repeated field ID only through an owning region', async ({ page }) => {
  const fieldId = testIds.field('shared-field');

  await page.setContent(`
    <section data-testid="form"><input data-testid="${fieldId}"></section>
    <section data-testid="dialog"><input data-testid="${fieldId}"></section>
  `);

  await expect(byTestId(page, fieldId)).toHaveCount(2);
  await expect(byTestId(page, 'form').getByTestId(fieldId)).toHaveCount(1);
  await expect(byTestId(page, 'dialog').getByTestId(fieldId)).toHaveCount(1);
});

test('adapts generated table identities for canonical rows and cells', () => {
  const tableId = TransferObjectATransferObject_Table._id;
  const transfer = { __tempId: 'inline-0' };

  expect(testIds.row(tableId, transfer)).not.toContain('Actor/(esm/');
  expect(testIds.cell(tableId, transfer, 'field')).not.toContain('Actor/(esm/');
});

test('uses canonical row identity precedence and rejects unknown identities', () => {
  const tableId = TransferObjectATransferObject_Table._id;

  expect(testIds.row(tableId, {
    __signedIdentifier: 'signed-row',
    __identifier: 'persisted-row',
    __tempId: 'inline-0',
    id: 'generic-row'
  })).toBe('table::_WfaFoM7uEe27c5LD4UmIwA::row::signed-row');
  expect(testIds.row(tableId, { __identifier: 'persisted-row' })).toBe(
    'table::_WfaFoM7uEe27c5LD4UmIwA::row::persisted-row'
  );
  expect(testIds.row(tableId, { __tempId: 'inline-0' })).toBe(
    'table::_WfaFoM7uEe27c5LD4UmIwA::row::inline-0'
  );
  expect(testIds.row(tableId, { id: 'generic-row' })).toBe(
    'table::_WfaFoM7uEe27c5LD4UmIwA::row::generic-row'
  );
  expect(testIds.row(tableId, {}, 2)).toBe('table::_WfaFoM7uEe27c5LD4UmIwA::row::idx-2');
  expect(() => testIds.row(tableId, { id: '' })).toThrow('table row requires a transfer identity');
  expect(() => testIds.row(tableId, {})).toThrow('table row requires a transfer identity');
});

test('resolves one canonical transfer from an API response', async () => {
  const api = new ApiHelper();
  const response = {
    json: async () => [
      { field: 'Other', __signedIdentifier: 'signed-other' },
      { field: 'Wanted', __signedIdentifier: 'signed-wanted' }
    ]
  } as Response;

  await expect(api.getTransfer(response, 'field', 'Wanted')).resolves.toEqual({
    field: 'Wanted',
    __signedIdentifier: 'signed-wanted'
  });
  await expect(api.getTransfer({ json: async () => [], url: () => 'http://localhost/empty' } as Response, 'field', 'Missing')).rejects.toThrow(
    'expected one transfer with field=Missing, found 0'
  );
  await expect(
    api.getTransfer({ json: async () => [{ field: 'No ID' }] } as Response, 'field', 'No ID')
  ).rejects.toThrow('matched transfer has no canonical identity');
});

test('reports duplicate canonical row IDs as a contract violation', async ({ page }) => {
  const rowId = testIds.row(TransferObjectATransferObject_Table._id, { __identifier: 'duplicate-row' });

  await page.setContent(`<div data-testid="${rowId}"></div><div data-testid="${rowId}"></div>`);

  await expect(byTestId(page, rowId)).toHaveCount(2);
  await expect(byTestId(page, rowId)).not.toHaveCount(1);
});

test('preserves the opaque navigation model path', () => {
  const navigationId = 'Actor/(esm/_navigation)/AccessMenuNavigationItemTable';

  expect(testIds.navigation(navigationId)).toBe(`nav::item::${navigationId}`);
});

test('delegates platform dialog descendants to the pinned contract', () => {
  expect(testIds.dialog('confirmation')).toBe('dialog::confirmation');
  expect(testIds.dialogConfirm('confirmation')).toBe('dialog::confirmation::confirm');
  expect(testIds.dialogCancel('confirmation')).toBe('dialog::confirmation::cancel');
});

test('adapts generated button identities without rebuilding the selector grammar', () => {
  const generatedButton = {
    id: 'Actor/(esm/_button)/InlineCreateButton',
    actionType: 'InlineCreateRowActionDefinition'
  };
  const actionDefinition = { '@type': 'InlineCreateRowActionDefinition' };

  expect(testIds.button(generatedButton)).toBe(
    getButtonTestId({ 'xmi:id': generatedButton.id, actionDefinition } as Parameters<typeof getButtonTestId>[0])
  );
});

test('loads the configured runtime actor root', async ({ page }) => {
  await page.setViewportSize({ width: 1920, height: 1080 });
  const response = await new ApiHelper().gotoWithWait(page);
  expect(response?.status()).toBe(200);
  expect(page.url()).toBe(new URL(process.env.PLAYWRIGHT_BASE_URL!).toString());
});
