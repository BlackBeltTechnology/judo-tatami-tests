//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.tester.test_op.operation_output;

class TesterTestOpOperationOutputPageStore extends _TesterTestOpOperationOutputPageStore with _$TesterTestOpOperationOutputPageStore {}

abstract class _TesterTestOpOperationOutputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;

  _TesterTestOpOperationOutputPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists(BuildContext context, TesterTestOpOperationOutputConfig pageConfig) {
    if (targetStore.mappedQueryContainers != null) {
      var dataInfo = ParameterizedQueryTestTesterTestOpOutputMappedQueryContainersMobileTable(context, this, pageConfig, disabled: false);
      targetStore.mappedQueryContainers.sort(TableUtility.getSortComparator(mappedQueryContainersSortColumnIndex, mappedQueryContainersSortAsc, dataInfo));
    }
    if (targetStore.queryContainers != null) {
      var dataInfo = ParameterizedQueryTestTesterTestOpOutputQueryContainersMobileTable(context, this, pageConfig, disabled: false);
      targetStore.queryContainers.sort(TableUtility.getSortComparator(queryContainersSortColumnIndex, queryContainersSortAsc, dataInfo));
    }
    if (targetStore.staticQueryContainers != null) {
      var dataInfo = ParameterizedQueryTestTesterTestOpOutputStaticQueryContainersMobileTable(context, this, pageConfig, disabled: false);
      targetStore.staticQueryContainers.sort(TableUtility.getSortComparator(staticQueryContainersSortColumnIndex, staticQueryContainersSortAsc, dataInfo));
    }
  }

  @observable
  QueryResultStore targetStore;

  @observable
  ObservableFuture outputStoreFuture;

  @action
  Future<String> uploadFile(String attributePath, PlatformFile file) async {
    return await _actorRepository.uploadFile(attributePath, file);
  }

  @action
  Future<void> downloadFile(String downloadToken) async {
    final file = await _actorRepository.downloadFile(downloadToken);
    await Downloader().downloadFile(file);
  }

  int mappedQueryContainersQueryLimit = (6.0 - 2).round();

  // MappedQueryContainers embedded table paging

  @computed
  int get mappedQueryContainersTableItemsRangeStart => mappedQueryContainersTablePageNumber * mappedQueryContainersQueryLimit + 1;

  @computed
  int get mappedQueryContainersTableItemsRangeEnd => mappedQueryContainersTableItemsRangeStart - 1 + mappedQueryContainersTablePagingList.length;

  @observable
  int mappedQueryContainersTablePageNumber = 0;

  @computed
  bool get mappedQueryContainersTablePreviousEnable => mappedQueryContainersTablePageNumber > 0;

  @computed
  bool get mappedQueryContainersTableNextEnable =>
      (mappedQueryContainersTablePageNumber * mappedQueryContainersQueryLimit + mappedQueryContainersQueryLimit) < targetStore.mappedQueryContainers.length;

  @action
  void mappedQueryContainersTableNextPage() {
    if (mappedQueryContainersTableNextEnable) {
      mappedQueryContainersTablePageNumber++;
    }
  }

  @action
  void mappedQueryContainersTablePreviousPage() {
    if (mappedQueryContainersTablePreviousEnable) {
      mappedQueryContainersTablePageNumber--;
    }
  }

  @computed
  List<MappedQueryContainerStore> get mappedQueryContainersTablePagingList {
    int subListStart = mappedQueryContainersTablePageNumber * mappedQueryContainersQueryLimit;
    int subListEnd;
    if (mappedQueryContainersTableNextEnable) {
      subListEnd = subListStart + mappedQueryContainersQueryLimit;
    } else {
      subListEnd = targetStore.mappedQueryContainers.length;
    }
    return targetStore.mappedQueryContainers.sublist(subListStart, subListEnd);
  }

  // MappedQueryContainers range actions

  int queryContainersQueryLimit = (6.0 - 2).round();

  // QueryContainers embedded table paging

  @computed
  int get queryContainersTableItemsRangeStart => queryContainersTablePageNumber * queryContainersQueryLimit + 1;

  @computed
  int get queryContainersTableItemsRangeEnd => queryContainersTableItemsRangeStart - 1 + queryContainersTablePagingList.length;

  @observable
  int queryContainersTablePageNumber = 0;

  @computed
  bool get queryContainersTablePreviousEnable => queryContainersTablePageNumber > 0;

  @computed
  bool get queryContainersTableNextEnable =>
      (queryContainersTablePageNumber * queryContainersQueryLimit + queryContainersQueryLimit) < targetStore.queryContainers.length;

  @action
  void queryContainersTableNextPage() {
    if (queryContainersTableNextEnable) {
      queryContainersTablePageNumber++;
    }
  }

  @action
  void queryContainersTablePreviousPage() {
    if (queryContainersTablePreviousEnable) {
      queryContainersTablePageNumber--;
    }
  }

  @computed
  List<QueryContainerStore> get queryContainersTablePagingList {
    int subListStart = queryContainersTablePageNumber * queryContainersQueryLimit;
    int subListEnd;
    if (queryContainersTableNextEnable) {
      subListEnd = subListStart + queryContainersQueryLimit;
    } else {
      subListEnd = targetStore.queryContainers.length;
    }
    return targetStore.queryContainers.sublist(subListStart, subListEnd);
  }

  // QueryContainers range actions

  int staticQueryContainersQueryLimit = (6.0 - 2).round();

  // StaticQueryContainers embedded table paging

  @computed
  int get staticQueryContainersTableItemsRangeStart => staticQueryContainersTablePageNumber * staticQueryContainersQueryLimit + 1;

  @computed
  int get staticQueryContainersTableItemsRangeEnd => staticQueryContainersTableItemsRangeStart - 1 + staticQueryContainersTablePagingList.length;

  @observable
  int staticQueryContainersTablePageNumber = 0;

  @computed
  bool get staticQueryContainersTablePreviousEnable => staticQueryContainersTablePageNumber > 0;

  @computed
  bool get staticQueryContainersTableNextEnable =>
      (staticQueryContainersTablePageNumber * staticQueryContainersQueryLimit + staticQueryContainersQueryLimit) < targetStore.staticQueryContainers.length;

  @action
  void staticQueryContainersTableNextPage() {
    if (staticQueryContainersTableNextEnable) {
      staticQueryContainersTablePageNumber++;
    }
  }

  @action
  void staticQueryContainersTablePreviousPage() {
    if (staticQueryContainersTablePreviousEnable) {
      staticQueryContainersTablePageNumber--;
    }
  }

  @computed
  List<QueryContainerStore> get staticQueryContainersTablePagingList {
    int subListStart = staticQueryContainersTablePageNumber * staticQueryContainersQueryLimit;
    int subListEnd;
    if (staticQueryContainersTableNextEnable) {
      subListEnd = subListStart + staticQueryContainersQueryLimit;
    } else {
      subListEnd = targetStore.staticQueryContainers.length;
    }
    return targetStore.staticQueryContainers.sublist(subListStart, subListEnd);
  }

  // StaticQueryContainers range actions

  // MappedQueryContainers embedded table order

  @observable
  int mappedQueryContainersSortColumnIndex;

  @observable
  String mappedQueryContainersSortColumnName;

  @observable
  bool mappedQueryContainersSortAsc;

  @observable
  Comparator mappedQueryContainersSortCompare;

  @action
  void mappedQueryContainersSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, QueryResultStore store) {
    if (mappedQueryContainersSortColumnIndex != sortColumnIndex) {
      mappedQueryContainersSortAsc = true;
    } else {
      mappedQueryContainersSortAsc = !mappedQueryContainersSortAsc;
    }
    mappedQueryContainersSortColumnIndex = sortColumnIndex;
    mappedQueryContainersSortColumnName = sortColumnName;
    mappedQueryContainersSortCompare = sortCompare;

    tableService.storeSorting(
      'ParameterizedQueryTestTesterTestOpOutputMappedQueryContainers',
      sortColumnIndex: mappedQueryContainersSortColumnIndex,
      sortColumnName: mappedQueryContainersSortColumnName,
      sortAsc: mappedQueryContainersSortAsc,
    );

    store.mappedQueryContainers.sort(sortCompare);
  }

  // QueryContainers embedded table order

  @observable
  int queryContainersSortColumnIndex;

  @observable
  String queryContainersSortColumnName;

  @observable
  bool queryContainersSortAsc;

  @observable
  Comparator queryContainersSortCompare;

  @action
  void queryContainersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, QueryResultStore store) {
    if (queryContainersSortColumnIndex != sortColumnIndex) {
      queryContainersSortAsc = true;
    } else {
      queryContainersSortAsc = !queryContainersSortAsc;
    }
    queryContainersSortColumnIndex = sortColumnIndex;
    queryContainersSortColumnName = sortColumnName;
    queryContainersSortCompare = sortCompare;

    tableService.storeSorting(
      'ParameterizedQueryTestTesterTestOpOutputQueryContainers',
      sortColumnIndex: queryContainersSortColumnIndex,
      sortColumnName: queryContainersSortColumnName,
      sortAsc: queryContainersSortAsc,
    );

    store.queryContainers.sort(sortCompare);
  }

  // StaticQueryContainers embedded table order

  @observable
  int staticQueryContainersSortColumnIndex;

  @observable
  String staticQueryContainersSortColumnName;

  @observable
  bool staticQueryContainersSortAsc;

  @observable
  Comparator staticQueryContainersSortCompare;

  @action
  void staticQueryContainersSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, QueryResultStore store) {
    if (staticQueryContainersSortColumnIndex != sortColumnIndex) {
      staticQueryContainersSortAsc = true;
    } else {
      staticQueryContainersSortAsc = !staticQueryContainersSortAsc;
    }
    staticQueryContainersSortColumnIndex = sortColumnIndex;
    staticQueryContainersSortColumnName = sortColumnName;
    staticQueryContainersSortCompare = sortCompare;

    tableService.storeSorting(
      'ParameterizedQueryTestTesterTestOpOutputStaticQueryContainers',
      sortColumnIndex: staticQueryContainersSortColumnIndex,
      sortColumnName: staticQueryContainersSortColumnName,
      sortAsc: staticQueryContainersSortAsc,
    );

    store.staticQueryContainers.sort(sortCompare);
  }

  //OPERATIONS
}

class TesterTestOpOperationOutputPage extends StatefulWidget {
  static const String title = 'TransferObject View';

  final QueryResultStore targetStore;

  const TesterTestOpOperationOutputPage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TesterTestOpOperationOutputPageState(targetStore: targetStore);
}

class _TesterTestOpOperationOutputPageState extends State<TesterTestOpOperationOutputPage> {
  final QueryResultStore targetStore;

  final tableService = locator<TableService>();
  final TesterTestOpOperationOutputPageStore pageStore = TesterTestOpOperationOutputPageStore();
  final TesterTestOpOperationOutputConfig pageConfig = TesterTestOpOperationOutputConfig();
  TesterTestOpOperationOutputPageActions pageActions;

  _TesterTestOpOperationOutputPageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Aggregate table sorting variables init with default values
    SortSettings mappedQueryContainersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'ParameterizedQueryTestTesterTestOpOutputMappedQueryContainers',
      sortColumnIndex: pageConfig.mappedQueryContainersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.mappedQueryContainersTableConfig.sortColumnName,
      sortAsc: pageConfig.mappedQueryContainersTableConfig.sortAsc,
    );

    pageStore.mappedQueryContainersSortColumnIndex = mappedQueryContainersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.mappedQueryContainersSortColumnName = mappedQueryContainersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.mappedQueryContainersSortAsc = mappedQueryContainersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings queryContainersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'ParameterizedQueryTestTesterTestOpOutputQueryContainers',
      sortColumnIndex: pageConfig.queryContainersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.queryContainersTableConfig.sortColumnName,
      sortAsc: pageConfig.queryContainersTableConfig.sortAsc,
    );

    pageStore.queryContainersSortColumnIndex = queryContainersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.queryContainersSortColumnName = queryContainersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.queryContainersSortAsc = queryContainersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings staticQueryContainersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'ParameterizedQueryTestTesterTestOpOutputStaticQueryContainers',
      sortColumnIndex: pageConfig.staticQueryContainersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.staticQueryContainersTableConfig.sortColumnName,
      sortAsc: pageConfig.staticQueryContainersTableConfig.sortAsc,
    );

    pageStore.staticQueryContainersSortColumnIndex = staticQueryContainersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.staticQueryContainersSortColumnName = staticQueryContainersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.staticQueryContainersSortAsc = staticQueryContainersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = TesterTestOpOperationOutputPageActions(navigation, targetStore, pageStore, pageConfig);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore, targetStore)
          : AppLocalizations.of(context).lookUpValue(context, TesterTestOpOperationOutputPage.title));
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists(context, pageConfig);
    });
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTesterTestOpOperationOutputMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTesterTestOpOperationOutputTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTesterTestOpOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getTesterTestOpOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
