part of actor.ui.pages.lawn.neighbours.table;

class LawnNeighboursTableConfig {
  TableConfig neighboursTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'address',
  );
  LawnNeighboursTablePageBackAction backAction;
  LawnNeighboursTablePageExtendActions extendActions;
}
