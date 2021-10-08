//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_tos.table;

class TestTestActorOtherTOsTablePageStore extends _TestTestActorOtherTOsTablePageStore with _$TestTestActorOtherTOsTablePageStore {}

abstract class _TestTestActorOtherTOsTablePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _TestTestActorOtherTOsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  TestOtherTOStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'attr1', attributeLabel: 'attr1', filterType: FilterType.string),
    FilterStore(attributeName: 'attr2', attributeLabel: 'attr2', filterType: FilterType.numeric),
  ];

  final String mask = '{attr1,attr2}';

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
  int otherTOsQueryLimit = (12.0 - 2).round();

  @action
  void setOtherTOsQueryLimit(double queryLimit) {
    otherTOsQueryLimit = queryLimit.round();
  }

  @observable
  List<TestOtherTOStore> otherTOsStoreList = ObservableList<TestOtherTOStore>();

  @computed
  bool get nextButtonEnable => otherTOsStoreList.length == otherTOsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * otherTOsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int otherTOsSortColumnIndex;

  @observable
  String otherTOsSortColumnName;

  @observable
  bool otherTOsSortAsc;

  @action
  void otherTOsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (otherTOsSortColumnIndex != sortColumnIndex) {
      otherTOsSortAsc = true;
    } else {
      otherTOsSortAsc = !otherTOsSortAsc;
    }

    otherTOsSortColumnIndex = sortColumnIndex;
    otherTOsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'FormsTestTestTestActorOtherTOsTableOtherTOs',
      sortColumnIndex: otherTOsSortColumnIndex,
      sortColumnName: otherTOsSortColumnName,
      sortAsc: otherTOsSortAsc,
    );
    getOtherTOs().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture testActorOtherTOsStoreFuture;

  @action
  Future<TestOtherTOStore> createOtherTOs(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.formsTestTestTestActorOtherTOsCreate(targetStore);
      getOtherTOs();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create otherTOs";
      throw error;
    }
  }

  @action
  Future<List<TestOtherTOStore>> getOtherTOs({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      testActorOtherTOsStoreFuture = ObservableFuture(_actorRepository.formsTestTestTestActorOtherTOsList(
        sortColumn: otherTOsSortColumnName,
        sortAscending: otherTOsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? otherTOsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? otherTOsStoreList.last : otherTOsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<TestOtherTOStore> nextItemsList = await testActorOtherTOsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return otherTOsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      otherTOsStoreList.clear();
      otherTOsStoreList.addAll(nextItemsList);

      return otherTOsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load otherTOs";
      throw error;
    }
  }

  // OtherTOs range actions

  @action
  Future<void> deleteOtherTO(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherTODelete(targetStore);
      getOtherTOs();
    } on ApiException catch (error) {
      errorMessage = "Could not delete FormsTest::test::OtherTO";
      throw error;
    }
  }

  @action
  Future<void> updateOtherTO(TestOtherTOStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherTOUpdate(newTargetStore);
      await getOtherTOs();
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::OtherTO";
      throw error;
    }
  }
}

class TestTestActorOtherTOsTablePage extends StatefulWidget {
  static const String title = 'Table - Other T Os';

  @override
  State<StatefulWidget> createState() => _TestTestActorOtherTOsTablePageState();
}

class _TestTestActorOtherTOsTablePageState extends State<TestTestActorOtherTOsTablePage> {
  final tableService = locator<TableService>();
  final TestTestActorOtherTOsTablePageStore pageStore = TestTestActorOtherTOsTablePageStore();
  final TestTestActorOtherTOsTableConfig pageConfig = TestTestActorOtherTOsTableConfig();
  TestTestActorOtherTOsTablePageActions pageActions;

  _TestTestActorOtherTOsTablePageState() {
    if (pageConfig.otherTOsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.otherTOsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.otherTOsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.otherTOsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.otherTOsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings otherTOsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestActorOtherTOsTableOtherTOs',
      sortColumnIndex: pageConfig.otherTOsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.otherTOsTableConfig.sortColumnName,
      sortAsc: pageConfig.otherTOsTableConfig.sortAsc,
    );

    pageStore.otherTOsSortColumnIndex = otherTOsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.otherTOsSortColumnName = otherTOsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.otherTOsSortAsc = otherTOsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorOtherTOsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherTOsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getOtherTOs().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getTestTestActorOtherTOsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getTestTestActorOtherTOsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getTestTestActorOtherTOsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getTestTestActorOtherTOsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
