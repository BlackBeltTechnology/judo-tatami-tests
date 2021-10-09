//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.bank_info.bank_accounts.create;

typedef BankInfoBankAccountsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  BankInfoBankAccountsCreatePageStore pageStore,
});

typedef BankInfoBankAccountsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BankInfoBankAccountsCreatePageStore pageStore,
  BankInfoStore ownerStore,
  BankAccountInfoStore targetStore,
});

typedef BankInfoBankAccountsCreatePostCreditChanged = Function(dynamic value,
    {BankInfoBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});

typedef BankInfoBankAccountsCreatePostNumberChanged = Function(dynamic value,
    {BankInfoBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});

typedef BankInfoBankAccountsCreatePostWithdrawalChanged = Function(dynamic value,
    {BankInfoBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});

typedef BankInfoBankAccountsCreatePostDepositChanged = Function(dynamic value,
    {BankInfoBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});
