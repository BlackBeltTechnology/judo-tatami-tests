//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.bank.bank_accounts.view;

typedef BankBankAccountsViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  BankBankAccountsViewPageStore pageStore,
});

typedef BankBankAccountsViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BankBankAccountsViewPageStore pageStore,
  BankStore ownerStore,
  BankAccountStore targetStore,
});
