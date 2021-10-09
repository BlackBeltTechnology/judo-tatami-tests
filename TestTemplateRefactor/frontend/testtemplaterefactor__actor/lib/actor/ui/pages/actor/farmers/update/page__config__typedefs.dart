//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.actor.farmers.update;

typedef ActorFarmersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorFarmersUpdatePageStore pageStore,
});

typedef ActorFarmersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorFarmersUpdatePageStore pageStore,
  FarmerStore targetStore,
});

typedef ActorFarmersUpdatePostNameChanged = Function(dynamic value, {ActorFarmersUpdatePageStore pageStore, FarmerStore targetStore});
