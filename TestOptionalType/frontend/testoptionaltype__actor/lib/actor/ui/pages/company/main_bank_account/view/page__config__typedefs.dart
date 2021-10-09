//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.company.main_bank_account.view;

typedef CompanyMainBankAccountViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  CompanyMainBankAccountViewPageStore pageStore,
});

typedef CompanyMainBankAccountViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  CompanyMainBankAccountViewPageStore pageStore,
  CompanyStore ownerStore,
  BankAccountStore targetStore,
});
