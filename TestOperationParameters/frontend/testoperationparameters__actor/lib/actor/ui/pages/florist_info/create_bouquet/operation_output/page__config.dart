part of actor.ui.pages.florist_info.create_bouquet.operation_output;

class FloristInfoCreateBouquetOperationOutputConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig decorationTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  FloristInfoCreateBouquetOperationOutputPageBackAction backAction;
  FloristInfoCreateBouquetOperationOutputPageExtendActions extendActions;
}
