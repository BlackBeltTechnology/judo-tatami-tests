//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.company.bank_accounts.view;

typedef CompanyBankAccountsViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  CompanyBankAccountsViewPageStore pageStore,
});

typedef CompanyBankAccountsViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  CompanyBankAccountsViewPageStore pageStore,
  CompanyStore ownerStore,
  BankAccountStore targetStore,
});
