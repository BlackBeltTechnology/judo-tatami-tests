part of actor.ui.pages.actor.bank_accounts.table;

class ActorBankAccountsTableConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  ActorBankAccountsTablePageBackAction backAction;
  ActorBankAccountsTablePageExtendActions extendActions;
}
