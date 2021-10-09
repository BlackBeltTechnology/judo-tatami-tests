//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_accounts.create;

typedef ActorEAccountsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorEAccountsCreatePageStore pageStore,
});

typedef ActorEAccountsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorEAccountsCreatePageStore pageStore,
  BankAccountStore targetStore,
});

typedef ActorEAccountsCreatePostNumberChanged = Function(dynamic value, {ActorEAccountsCreatePageStore pageStore, BankAccountStore targetStore});

typedef ActorEAccountsCreatePostDepositChanged = Function(dynamic value, {ActorEAccountsCreatePageStore pageStore, BankAccountStore targetStore});

typedef ActorEAccountsCreatePostWithdrawalChanged = Function(dynamic value, {ActorEAccountsCreatePageStore pageStore, BankAccountStore targetStore});

typedef ActorEAccountsCreatePostCreditChanged = Function(dynamic value, {ActorEAccountsCreatePageStore pageStore, BankAccountStore targetStore});
