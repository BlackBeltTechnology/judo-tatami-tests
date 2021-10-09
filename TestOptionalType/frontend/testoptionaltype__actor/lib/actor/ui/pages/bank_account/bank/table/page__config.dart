part of actor.ui.pages.bank_account.bank.table;

class BankAccountBankTableConfig {
  TableConfig bankTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  BankAccountBankTablePageBackAction backAction;
  BankAccountBankTablePageExtendActions extendActions;
}
