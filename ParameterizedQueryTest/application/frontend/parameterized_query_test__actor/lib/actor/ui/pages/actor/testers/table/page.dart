//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.actor.testers.table;

class ActorTestersTablePageStore extends _ActorTestersTablePageStore with _$ActorTestersTablePageStore {}

abstract class _ActorTestersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorTestersTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  TesterStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'attribute', attributeLabel: 'Attribute', filterType: FilterType.string),
  ];

  final String mask = '{attribute}';

  bool filtersHorizontalOrientation = true;

  void setFiltersHorizontalOrientation(bool horizontal) {
    filtersHorizontalOrientation = horizontal;
  }

  @observable
  int pageMaxCol = 12;

  @action
  void setPageMaxCol(int maxCol) {
    pageMaxCol = maxCol;
  }

  @computed
  int get getPlusRowSize {
    if (availableFilterList.isEmpty) {
      return 0;
    }

    if (!filtersHorizontalOrientation) {
      return availableFilterList.length;
    }

    if (availableFilterList.length % (pageMaxCol / 4) == 0) {
      return (availableFilterList.length / (pageMaxCol / 4)).round();
    } else {
      return (availableFilterList.length / (pageMaxCol / 4)).truncate() + 1;
    }
  }

  @observable
  ObservableList<FilterStore> availableFilterList = <FilterStore>[].asObservable();

  @action
  void addNewFilter(FilterStore newFilterStore) => availableFilterList.add(FilterStore.clone(newFilterStore));

  int testersQueryLimit = (12.0 - 2).round();

  @observable
  List<TesterStore> testersStoreList = ObservableList<TesterStore>();

  @observable
  bool nextButtonEnable = false;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * testersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  int testersSortColumnIndex;

  @observable
  String testersSortColumnName;

  @observable
  bool testersSortAsc;

  @action
  void testersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (testersSortColumnIndex != sortColumnIndex) {
      testersSortAsc = true;
    } else {
      testersSortAsc = !testersSortAsc;
    }

    testersSortColumnIndex = sortColumnIndex;
    testersSortColumnName = sortColumnName;
    tableService.storeSorting(
      'ParameterizedQueryTestActorTestersTableTesters',
      sortColumnIndex: testersSortColumnIndex,
      sortColumnName: testersSortColumnName,
      sortAsc: testersSortAsc,
    );
    getTesters();
  }

  @observable
  ObservableFuture actorTestersStoreFuture;

  @action
  Future<List<TesterStore>> getTesters({int queryLimit, bool isNext}) async {
    /// Get +1 element to determine if we open initial page, or navigate forward
    int effectiveQueryLimit = (queryLimit ?? testersQueryLimit) + (isNext == null || isNext ? 1 : 0);
    if (isNext == null) {
      nextPageCounter = 0;
    }

    actorTestersStoreFuture = ObservableFuture(_actorRepository.parameterizedQueryTestActorTestersList(
      sortColumn: testersSortColumnName,
      sortAscending: testersSortAsc,
      filterStoreList: availableFilterList,
      queryLimit: effectiveQueryLimit,
      mask: mask,
      lastItem: isNext != null ? (isNext ? testersStoreList.last : testersStoreList.first) : null,
      reverse: isNext != null ? !isNext : null,
    ));

    List<TesterStore> nextItemsList = await actorTestersStoreFuture;
    nextButtonEnable = nextItemsList.length == effectiveQueryLimit;

    if (nextButtonEnable && (isNext == null || isNext)) {
      nextItemsList.removeLast();
    }

    if (isNext != null) {
      if (isNext) {
        nextPageCounter++;
      } else {
        nextPageCounter--;
      }
    }

    testersStoreList.clear();
    testersStoreList.addAll(nextItemsList);

    return testersStoreList;
  }

  // Testers range actions

  @action
  Future<void> deleteTester(TesterStore targetStore) async {
    await _actorRepository.parameterizedQueryTestTesterDelete(targetStore);
    getTesters();
  }

  @action
  Future<void> updateTester(TesterStore newTargetStore) async {
    await _actorRepository.parameterizedQueryTestTesterUpdate(newTargetStore);
    await getTesters();
  }

  @action
  Future<void> downloadFile(String downloadToken) async {
    final file = await _actorRepository.downloadFile(downloadToken);
    await Downloader().downloadFile(file);
  }

  //OPERATIONS
  @action
  Future<QueryResultStore> parameterizedQueryTestTesterTestOp(TesterStore ownerStore) async {
    return await _actorRepository.parameterizedQueryTestTesterTestOp(ownerStore);
  }
}

class ActorTestersTablePage extends StatefulWidget {
  static const String title = 'Entity Table';

  @override
  State<StatefulWidget> createState() => _ActorTestersTablePageState();
}

class _ActorTestersTablePageState extends State<ActorTestersTablePage> {
  final tableService = locator<TableService>();
  final ActorTestersTablePageStore pageStore = ActorTestersTablePageStore();
  final ActorTestersTableConfig pageConfig = ActorTestersTableConfig();
  ActorTestersTablePageActions pageActions;

  _ActorTestersTablePageState() {
    if (pageConfig.testersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.testersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.testersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.testersTableConfig.selectableFilters);
    }
    pageStore.tableService.updateAvailableFiltersIfStoredPresent('ParameterizedQueryTestActorTestersTableTesters', pageStore.availableFilterList);
    pageStore.setFiltersHorizontalOrientation(pageConfig.testersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings testersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'ParameterizedQueryTestActorTestersTableTesters',
      sortColumnIndex: pageConfig.testersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.testersTableConfig.sortColumnName,
      sortAsc: pageConfig.testersTableConfig.sortAsc,
    );

    pageStore.testersSortColumnIndex = testersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.testersSortColumnName = testersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.testersSortAsc = testersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorTestersTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore)
          : AppLocalizations.of(context).lookUpValue(context, ActorTestersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getTesters();
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorTestersTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorTestersTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorTestersTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorTestersTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
