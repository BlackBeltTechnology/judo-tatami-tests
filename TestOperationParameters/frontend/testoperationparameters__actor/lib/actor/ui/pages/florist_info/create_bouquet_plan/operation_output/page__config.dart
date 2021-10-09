part of actor.ui.pages.florist_info.create_bouquet_plan.operation_output;

class FloristInfoCreateBouquetPlanOperationOutputConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig rosesTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  FloristInfoCreateBouquetPlanOperationOutputPageBackAction backAction;
  FloristInfoCreateBouquetPlanOperationOutputPageExtendActions extendActions;
}
