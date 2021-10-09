//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.bank_info.bank_accounts.update;

typedef BankInfoBankAccountsUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  BankInfoBankAccountsUpdatePageStore pageStore,
});

typedef BankInfoBankAccountsUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BankInfoBankAccountsUpdatePageStore pageStore,
  BankAccountInfoStore targetStore,
});

typedef BankInfoBankAccountsUpdatePostCreditChanged = Function(dynamic value,
    {BankInfoBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});

typedef BankInfoBankAccountsUpdatePostNumberChanged = Function(dynamic value,
    {BankInfoBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});

typedef BankInfoBankAccountsUpdatePostWithdrawalChanged = Function(dynamic value,
    {BankInfoBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});

typedef BankInfoBankAccountsUpdatePostDepositChanged = Function(dynamic value,
    {BankInfoBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});
