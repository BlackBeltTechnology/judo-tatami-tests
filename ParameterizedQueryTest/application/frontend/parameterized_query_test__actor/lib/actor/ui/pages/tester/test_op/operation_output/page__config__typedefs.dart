//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.tester.test_op.operation_output;

typedef TesterTestOpOperationOutputPageBackAction = Future<void> Function({
  NavigationState navigation,
  TesterTestOpOperationOutputPageStore pageStore,
});

typedef TesterTestOpOperationOutputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  TesterTestOpOperationOutputPageStore pageStore,
  QueryResultStore targetStore,
});

typedef TesterTestOpOperationOutputPageQueryResultMappedQueryContainersTableDataCell = DataCell Function(
  MappedQueryContainerStore targetStore,
  BuildContext context,
);

typedef TesterTestOpOperationOutputPageQueryResultMappedQueryContainersTableDataCellOnTap = Future<void> Function(
  BuildContext context,
  MappedQueryContainerStore targetStore,
  TesterTestOpOperationOutputPageStore pageStore,
);
typedef TesterTestOpOperationOutputPageQueryResultQueryContainersTableDataCell = DataCell Function(
  QueryContainerStore targetStore,
  BuildContext context,
);

typedef TesterTestOpOperationOutputPageQueryResultQueryContainersTableDataCellOnTap = Future<void> Function(
  BuildContext context,
  QueryContainerStore targetStore,
  TesterTestOpOperationOutputPageStore pageStore,
);
typedef TesterTestOpOperationOutputPageQueryResultStaticQueryContainersTableDataCell = DataCell Function(
  QueryContainerStore targetStore,
  BuildContext context,
);

typedef TesterTestOpOperationOutputPageQueryResultStaticQueryContainersTableDataCellOnTap = Future<void> Function(
  BuildContext context,
  QueryContainerStore targetStore,
  TesterTestOpOperationOutputPageStore pageStore,
);

typedef TesterTestOpOperationOutputPageTitleGenerator = String Function(
  BuildContext context,
  TesterTestOpOperationOutputPageStore pageStore,
  QueryResultStore targetStore,
);
