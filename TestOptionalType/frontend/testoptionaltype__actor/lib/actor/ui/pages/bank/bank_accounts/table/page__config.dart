part of actor.ui.pages.bank.bank_accounts.table;

class BankBankAccountsTableConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'number',
  );
  BankBankAccountsTablePageBackAction backAction;
  BankBankAccountsTablePageExtendActions extendActions;
}
