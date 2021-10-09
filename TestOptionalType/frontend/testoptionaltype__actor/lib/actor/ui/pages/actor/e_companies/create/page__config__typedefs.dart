//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_companies.create;

typedef ActorECompaniesCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorECompaniesCreatePageStore pageStore,
});

typedef ActorECompaniesCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorECompaniesCreatePageStore pageStore,
  CompanyStore targetStore,
});

typedef ActorECompaniesCreatePostNameChanged = Function(dynamic value, {ActorECompaniesCreatePageStore pageStore, CompanyStore targetStore});

typedef ActorECompaniesCreatePostAddressChanged = Function(dynamic value, {ActorECompaniesCreatePageStore pageStore, CompanyStore targetStore});

typedef ActorECompaniesCreatePostRegNumberChanged = Function(dynamic value, {ActorECompaniesCreatePageStore pageStore, CompanyStore targetStore});
