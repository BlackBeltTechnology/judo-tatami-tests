//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.bank_accounts.update;

typedef ActorBankAccountsUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorBankAccountsUpdatePageStore pageStore,
});

typedef ActorBankAccountsUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorBankAccountsUpdatePageStore pageStore,
  BankAccountInfoStore targetStore,
});

typedef ActorBankAccountsUpdatePostCreditChanged = Function(dynamic value, {ActorBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});

typedef ActorBankAccountsUpdatePostNumberChanged = Function(dynamic value, {ActorBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});

typedef ActorBankAccountsUpdatePostWithdrawalChanged = Function(dynamic value, {ActorBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});

typedef ActorBankAccountsUpdatePostDepositChanged = Function(dynamic value, {ActorBankAccountsUpdatePageStore pageStore, BankAccountInfoStore targetStore});
