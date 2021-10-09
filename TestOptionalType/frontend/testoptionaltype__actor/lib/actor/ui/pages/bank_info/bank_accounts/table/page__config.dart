part of actor.ui.pages.bank_info.bank_accounts.table;

class BankInfoBankAccountsTableConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  BankInfoBankAccountsTablePageBackAction backAction;
  BankInfoBankAccountsTablePageExtendActions extendActions;
}
