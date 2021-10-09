//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.bank_accounts.create;

typedef ActorBankAccountsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorBankAccountsCreatePageStore pageStore,
});

typedef ActorBankAccountsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorBankAccountsCreatePageStore pageStore,
  BankAccountInfoStore targetStore,
});

typedef ActorBankAccountsCreatePostCreditChanged = Function(dynamic value, {ActorBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});

typedef ActorBankAccountsCreatePostNumberChanged = Function(dynamic value, {ActorBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});

typedef ActorBankAccountsCreatePostWithdrawalChanged = Function(dynamic value, {ActorBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});

typedef ActorBankAccountsCreatePostDepositChanged = Function(dynamic value, {ActorBankAccountsCreatePageStore pageStore, BankAccountInfoStore targetStore});
