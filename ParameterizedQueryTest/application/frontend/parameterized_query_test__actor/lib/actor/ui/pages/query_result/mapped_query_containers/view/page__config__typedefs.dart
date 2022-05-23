//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.query_result.mapped_query_containers.view;

typedef QueryResultMappedQueryContainersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  QueryResultMappedQueryContainersViewPageStore pageStore,
});

typedef QueryResultMappedQueryContainersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  QueryResultMappedQueryContainersViewPageStore pageStore,
  QueryResultStore ownerStore,
  MappedQueryContainerStore targetStore,
});

typedef QueryResultMappedQueryContainersViewPageTitleGenerator = String Function(
  BuildContext context,
  QueryResultMappedQueryContainersViewPageStore pageStore,
  MappedQueryContainerStore targetStore,
);
