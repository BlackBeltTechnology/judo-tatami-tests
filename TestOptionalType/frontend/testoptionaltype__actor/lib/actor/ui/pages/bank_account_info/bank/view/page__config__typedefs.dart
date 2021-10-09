//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.bank_account_info.bank.view;

typedef BankAccountInfoBankViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  BankAccountInfoBankViewPageStore pageStore,
});

typedef BankAccountInfoBankViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BankAccountInfoBankViewPageStore pageStore,
  BankAccountInfoStore ownerStore,
  BankInfoStore targetStore,
});
