//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_accounts.update;

typedef ActorEAccountsUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorEAccountsUpdatePageStore pageStore,
});

typedef ActorEAccountsUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorEAccountsUpdatePageStore pageStore,
  BankAccountStore targetStore,
});

typedef ActorEAccountsUpdatePostNumberChanged = Function(dynamic value, {ActorEAccountsUpdatePageStore pageStore, BankAccountStore targetStore});

typedef ActorEAccountsUpdatePostDepositChanged = Function(dynamic value, {ActorEAccountsUpdatePageStore pageStore, BankAccountStore targetStore});

typedef ActorEAccountsUpdatePostWithdrawalChanged = Function(dynamic value, {ActorEAccountsUpdatePageStore pageStore, BankAccountStore targetStore});

typedef ActorEAccountsUpdatePostCreditChanged = Function(dynamic value, {ActorEAccountsUpdatePageStore pageStore, BankAccountStore targetStore});
