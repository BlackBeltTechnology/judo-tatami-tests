part of actor.ui.pages.bouquet.origin.view;

class BouquetOriginViewConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  BouquetOriginViewPageBackAction backAction;
  BouquetOriginViewPageExtendActions extendActions;
}
