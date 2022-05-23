//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.query_result.query_containers.view;

typedef QueryResultQueryContainersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  QueryResultQueryContainersViewPageStore pageStore,
});

typedef QueryResultQueryContainersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  QueryResultQueryContainersViewPageStore pageStore,
  QueryResultStore ownerStore,
  QueryContainerStore targetStore,
});

typedef QueryResultQueryContainersViewPageTitleGenerator = String Function(
  BuildContext context,
  QueryResultQueryContainersViewPageStore pageStore,
  QueryContainerStore targetStore,
);
