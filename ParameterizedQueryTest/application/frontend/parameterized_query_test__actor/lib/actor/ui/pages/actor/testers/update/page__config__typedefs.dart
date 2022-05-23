//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.actor.testers.update;

typedef ActorTestersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorTestersUpdatePageStore pageStore,
});

typedef ActorTestersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorTestersUpdatePageStore pageStore,
  TesterStore targetStore,
});

typedef ActorTestersUpdatePostAttributeChanged = Function(dynamic value, {ActorTestersUpdatePageStore pageStore, TesterStore targetStore});

typedef ActorTestersUpdatePageTitleGenerator = String Function(
  BuildContext context,
  ActorTestersUpdatePageStore pageStore,
  TesterStore targetStore,
);
