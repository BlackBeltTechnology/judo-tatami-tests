//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.lawn.flowers.create;

typedef LawnFlowersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  LawnFlowersCreatePageStore pageStore,
});

typedef LawnFlowersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  LawnFlowersCreatePageStore pageStore,
  LawnStore ownerStore,
  FlowerStore targetStore,
});

typedef LawnFlowersCreatePostColourChanged = Function(dynamic value, {LawnFlowersCreatePageStore pageStore, FlowerStore targetStore});

typedef LawnFlowersCreatePostTypeChanged = Function(dynamic value, {LawnFlowersCreatePageStore pageStore, FlowerStore targetStore});
