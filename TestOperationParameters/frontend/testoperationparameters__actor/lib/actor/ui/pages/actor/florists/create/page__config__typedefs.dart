//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.actor.florists.create;

typedef ActorFloristsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorFloristsCreatePageStore pageStore,
});

typedef ActorFloristsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorFloristsCreatePageStore pageStore,
  FloristInfoStore targetStore,
});

typedef ActorFloristsCreatePostNameChanged = Function(dynamic value, {ActorFloristsCreatePageStore pageStore, FloristInfoStore targetStore});
