//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.actor.testers.create;

typedef ActorTestersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorTestersCreatePageStore pageStore,
});

typedef ActorTestersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorTestersCreatePageStore pageStore,
  TesterStore targetStore,
});

typedef ActorTestersCreatePostAttributeChanged = Function(dynamic value, {ActorTestersCreatePageStore pageStore, TesterStore targetStore});

typedef ActorTestersCreateCreateCallSuccess = Future<void> Function({
  NavigationState navigation,
  ActorTestersCreatePageStore pageStore,
  TesterStore targetStore,
});

typedef ActorTestersCreatePageTitleGenerator = String Function(
  BuildContext context,
  ActorTestersCreatePageStore pageStore,
  TesterStore targetStore,
);
