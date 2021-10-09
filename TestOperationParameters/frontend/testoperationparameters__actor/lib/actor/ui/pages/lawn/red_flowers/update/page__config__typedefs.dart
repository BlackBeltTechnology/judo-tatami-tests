//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.lawn.red_flowers.update;

typedef LawnRedFlowersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  LawnRedFlowersUpdatePageStore pageStore,
});

typedef LawnRedFlowersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  LawnRedFlowersUpdatePageStore pageStore,
  FlowerStore targetStore,
});

typedef LawnRedFlowersUpdatePostColourChanged = Function(dynamic value, {LawnRedFlowersUpdatePageStore pageStore, FlowerStore targetStore});

typedef LawnRedFlowersUpdatePostTypeChanged = Function(dynamic value, {LawnRedFlowersUpdatePageStore pageStore, FlowerStore targetStore});
