//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_companies.view;

typedef ActorECompaniesViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorECompaniesViewPageStore pageStore,
});

typedef ActorECompaniesViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorECompaniesViewPageStore pageStore,
  CompanyStore targetStore,
});
