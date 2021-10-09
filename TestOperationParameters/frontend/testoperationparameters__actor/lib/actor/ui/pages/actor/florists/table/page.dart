//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.florists.table;

class ActorFloristsTablePageStore extends _ActorFloristsTablePageStore with _$ActorFloristsTablePageStore {}

abstract class _ActorFloristsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorFloristsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  FloristInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
  ];

  final String mask = '{name}';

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

  @observable
  int floristsQueryLimit = (12.0 - 2).round();

  @action
  void setFloristsQueryLimit(double queryLimit) {
    floristsQueryLimit = queryLimit.round();
  }

  @observable
  List<FloristInfoStore> floristsStoreList = ObservableList<FloristInfoStore>();

  @computed
  bool get nextButtonEnable => floristsStoreList.length == floristsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * floristsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int floristsSortColumnIndex;

  @observable
  String floristsSortColumnName;

  @observable
  bool floristsSortAsc;

  @action
  void floristsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (floristsSortColumnIndex != sortColumnIndex) {
      floristsSortAsc = true;
    } else {
      floristsSortAsc = !floristsSortAsc;
    }

    floristsSortColumnIndex = sortColumnIndex;
    floristsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersActorFloristsTableFlorists',
      sortColumnIndex: floristsSortColumnIndex,
      sortColumnName: floristsSortColumnName,
      sortAsc: floristsSortAsc,
    );
    getFlorists().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorFloristsStoreFuture;

  @action
  Future<FloristInfoStore> createFlorists(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOperationParametersActorFloristsCreate(targetStore);
      getFlorists();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create florists";
      throw error;
    }
  }

  @action
  Future<List<FloristInfoStore>> getFlorists({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorFloristsStoreFuture = ObservableFuture(_actorRepository.testOperationParametersActorFloristsList(
        sortColumn: floristsSortColumnName,
        sortAscending: floristsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? floristsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? floristsStoreList.last : floristsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FloristInfoStore> nextItemsList = await actorFloristsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return floristsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      floristsStoreList.clear();
      floristsStoreList.addAll(nextItemsList);

      return floristsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load florists";
      throw error;
    }
  }

  // Florists range actions

  @action
  Future<void> deleteFloristInfo(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFloristInfoDelete(targetStore);
      getFlorists();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOperationParameters::FloristInfo";
      throw error;
    }
  }

  @action
  Future<void> updateFloristInfo(FloristInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFloristInfoUpdate(newTargetStore);
      await getFlorists();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::FloristInfo";
      throw error;
    }
  }
}

class ActorFloristsTablePage extends StatefulWidget {
  static const String title = 'Table - Florists';

  @override
  State<StatefulWidget> createState() => _ActorFloristsTablePageState();
}

class _ActorFloristsTablePageState extends State<ActorFloristsTablePage> {
  final tableService = locator<TableService>();
  final ActorFloristsTablePageStore pageStore = ActorFloristsTablePageStore();
  final ActorFloristsTableConfig pageConfig = ActorFloristsTableConfig();
  ActorFloristsTablePageActions pageActions;

  _ActorFloristsTablePageState() {
    if (pageConfig.floristsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.floristsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.floristsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.floristsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.floristsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings floristsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorFloristsTableFlorists',
      sortColumnIndex: pageConfig.floristsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.floristsTableConfig.sortColumnName,
      sortAsc: pageConfig.floristsTableConfig.sortAsc,
    );

    pageStore.floristsSortColumnIndex = floristsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.floristsSortColumnName = floristsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.floristsSortAsc = floristsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorFloristsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFloristsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getFlorists().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorFloristsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorFloristsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorFloristsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorFloristsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
