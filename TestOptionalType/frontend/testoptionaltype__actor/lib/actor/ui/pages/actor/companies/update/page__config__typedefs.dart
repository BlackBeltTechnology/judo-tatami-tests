//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.companies.update;

typedef ActorCompaniesUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorCompaniesUpdatePageStore pageStore,
});

typedef ActorCompaniesUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorCompaniesUpdatePageStore pageStore,
  CompanyInfoStore targetStore,
});

typedef ActorCompaniesUpdatePostAddressChanged = Function(dynamic value, {ActorCompaniesUpdatePageStore pageStore, CompanyInfoStore targetStore});

typedef ActorCompaniesUpdatePostNameChanged = Function(dynamic value, {ActorCompaniesUpdatePageStore pageStore, CompanyInfoStore targetStore});
