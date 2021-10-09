part of actor.ui.pages.actor.banks.table;

class ActorBanksTableConfig {
  TableConfig banksTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorBanksTablePageBackAction backAction;
  ActorBanksTablePageExtendActions extendActions;
}
