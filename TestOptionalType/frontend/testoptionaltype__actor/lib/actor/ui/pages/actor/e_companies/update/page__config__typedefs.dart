//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_companies.update;

typedef ActorECompaniesUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorECompaniesUpdatePageStore pageStore,
});

typedef ActorECompaniesUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorECompaniesUpdatePageStore pageStore,
  CompanyStore targetStore,
});

typedef ActorECompaniesUpdatePostNameChanged = Function(dynamic value, {ActorECompaniesUpdatePageStore pageStore, CompanyStore targetStore});

typedef ActorECompaniesUpdatePostAddressChanged = Function(dynamic value, {ActorECompaniesUpdatePageStore pageStore, CompanyStore targetStore});

typedef ActorECompaniesUpdatePostRegNumberChanged = Function(dynamic value, {ActorECompaniesUpdatePageStore pageStore, CompanyStore targetStore});
