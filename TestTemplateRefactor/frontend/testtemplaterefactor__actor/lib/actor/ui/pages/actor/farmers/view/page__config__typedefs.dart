//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.farmers.view;

typedef ActorFarmersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorFarmersViewPageStore pageStore,
});

typedef ActorFarmersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorFarmersViewPageStore pageStore,
  FarmerStore targetStore,
});
