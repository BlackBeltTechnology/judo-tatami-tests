//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.lawn.flowers.update;

typedef LawnFlowersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  LawnFlowersUpdatePageStore pageStore,
});

typedef LawnFlowersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  LawnFlowersUpdatePageStore pageStore,
  FlowerStore targetStore,
});

typedef LawnFlowersUpdatePostColourChanged = Function(dynamic value, {LawnFlowersUpdatePageStore pageStore, FlowerStore targetStore});

typedef LawnFlowersUpdatePostTypeChanged = Function(dynamic value, {LawnFlowersUpdatePageStore pageStore, FlowerStore targetStore});
