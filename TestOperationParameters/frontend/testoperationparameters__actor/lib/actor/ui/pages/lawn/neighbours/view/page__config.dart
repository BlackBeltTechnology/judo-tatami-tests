part of actor.ui.pages.lawn.neighbours.view;

class LawnNeighboursViewConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  LawnNeighboursViewPageBackAction backAction;
  LawnNeighboursViewPageExtendActions extendActions;
}
