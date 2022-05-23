//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.query_result.static_query_containers.view;

typedef QueryResultStaticQueryContainersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  QueryResultStaticQueryContainersViewPageStore pageStore,
});

typedef QueryResultStaticQueryContainersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  QueryResultStaticQueryContainersViewPageStore pageStore,
  QueryResultStore ownerStore,
  QueryContainerStore targetStore,
});

typedef QueryResultStaticQueryContainersViewPageTitleGenerator = String Function(
  BuildContext context,
  QueryResultStaticQueryContainersViewPageStore pageStore,
  QueryContainerStore targetStore,
);
