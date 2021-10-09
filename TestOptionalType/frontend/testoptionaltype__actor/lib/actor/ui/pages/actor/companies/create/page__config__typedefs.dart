//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.companies.create;

typedef ActorCompaniesCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorCompaniesCreatePageStore pageStore,
});

typedef ActorCompaniesCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorCompaniesCreatePageStore pageStore,
  CompanyInfoStore targetStore,
});

typedef ActorCompaniesCreatePostAddressChanged = Function(dynamic value, {ActorCompaniesCreatePageStore pageStore, CompanyInfoStore targetStore});

typedef ActorCompaniesCreatePostNameChanged = Function(dynamic value, {ActorCompaniesCreatePageStore pageStore, CompanyInfoStore targetStore});
