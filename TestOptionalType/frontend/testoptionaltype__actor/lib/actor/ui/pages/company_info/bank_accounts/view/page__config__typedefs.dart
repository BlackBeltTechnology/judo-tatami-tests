//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.company_info.bank_accounts.view;

typedef CompanyInfoBankAccountsViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  CompanyInfoBankAccountsViewPageStore pageStore,
});

typedef CompanyInfoBankAccountsViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  CompanyInfoBankAccountsViewPageStore pageStore,
  CompanyInfoStore ownerStore,
  BankAccountInfoStore targetStore,
});
