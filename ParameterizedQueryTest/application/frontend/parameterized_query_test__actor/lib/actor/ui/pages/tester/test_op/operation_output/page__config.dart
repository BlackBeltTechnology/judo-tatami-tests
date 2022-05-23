part of actor.ui.pages.tester.test_op.operation_output;

class TesterTestOpOperationOutputConfig {
  TesterTestOpOperationOutputQueryResultMappedQueryContainersTableConfig mappedQueryContainersTableConfig =
      TesterTestOpOperationOutputQueryResultMappedQueryContainersTableConfig(
    shownRowActions: 1,
    sortColumnIndex: 0,
    sortColumnName: 'attribute',
    sortAsc: true,
  );
  TesterTestOpOperationOutputQueryResultQueryContainersTableConfig queryContainersTableConfig =
      TesterTestOpOperationOutputQueryResultQueryContainersTableConfig(
    shownRowActions: 1,
    sortColumnIndex: 0,
    sortColumnName: 'attribute',
    sortAsc: true,
  );
  TesterTestOpOperationOutputQueryResultStaticQueryContainersTableConfig staticQueryContainersTableConfig =
      TesterTestOpOperationOutputQueryResultStaticQueryContainersTableConfig(
    shownRowActions: 1,
    sortColumnIndex: 0,
    sortColumnName: 'attribute',
    sortAsc: true,
  );

  TesterTestOpOperationOutputPageBackAction backAction;
  TesterTestOpOperationOutputPageExtendActions extendActions;
  TesterTestOpOperationOutputPageTitleGenerator titleGenerator;
}
