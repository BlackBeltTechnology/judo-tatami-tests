//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.table;

class TestTestActorTestsTablePageStore extends _TestTestActorTestsTablePageStore with _$TestTestActorTestsTablePageStore {}

abstract class _TestTestActorTestsTablePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _TestTestActorTestsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  TestTestFormTOStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'booleanAttribute', attributeLabel: 'booleanAttribute', filterType: FilterType.boolean),
    FilterStore(attributeName: 'dateAttribute', attributeLabel: 'dateAttribute', filterType: FilterType.date),
    FilterStore(attributeName: 'timeStampEnabler', attributeLabel: 'enabledByTextAttribute', filterType: FilterType.boolean),
    FilterStore(attributeName: 'integerAttribute', attributeLabel: 'integerAttribute', filterType: FilterType.numeric),
    FilterStore(attributeName: 'stringAttribute', attributeLabel: 'stringAttribute', filterType: FilterType.string),
    FilterStore(attributeName: 'textAttribute', attributeLabel: 'textAttribute', filterType: FilterType.string),
    FilterStore(attributeName: 'timestampAttribute', attributeLabel: 'timestampAttribute', filterType: FilterType.dateTime),
    FilterStore(attributeName: 'integerEnabler', attributeLabel: 'integerEnabler', filterType: FilterType.boolean),
  ];

  final String mask =
      '{booleanAttribute,dateAttribute,timeStampEnabler,integerAttribute,stringAttribute,testAttribute,textAttribute,timestampAttribute,integerEnabler}';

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
  int testsQueryLimit = (12.0 - 2).round();

  @action
  void setTestsQueryLimit(double queryLimit) {
    testsQueryLimit = queryLimit.round();
  }

  @observable
  List<TestTestFormTOStore> testsStoreList = ObservableList<TestTestFormTOStore>();

  @computed
  bool get nextButtonEnable => testsStoreList.length == testsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * testsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int testsSortColumnIndex;

  @observable
  String testsSortColumnName;

  @observable
  bool testsSortAsc;

  @action
  void testsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (testsSortColumnIndex != sortColumnIndex) {
      testsSortAsc = true;
    } else {
      testsSortAsc = !testsSortAsc;
    }

    testsSortColumnIndex = sortColumnIndex;
    testsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'FormsTestTestTestActorTestsTableTests',
      sortColumnIndex: testsSortColumnIndex,
      sortColumnName: testsSortColumnName,
      sortAsc: testsSortAsc,
    );
    getTests().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture testActorTestsStoreFuture;

  @action
  Future<TestTestFormTOStore> createTests(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.formsTestTestTestActorTestsCreate(targetStore);
      getTests();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create tests";
      throw error;
    }
  }

  @action
  Future<List<TestTestFormTOStore>> getTests({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      testActorTestsStoreFuture = ObservableFuture(_actorRepository.formsTestTestTestActorTestsList(
        sortColumn: testsSortColumnName,
        sortAscending: testsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? testsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? testsStoreList.last : testsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<TestTestFormTOStore> nextItemsList = await testActorTestsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return testsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      testsStoreList.clear();
      testsStoreList.addAll(nextItemsList);

      return testsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load tests";
      throw error;
    }
  }

  // Tests range actions

  @action
  Future<void> deleteTestFormTO(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTODelete(targetStore);
      getTests();
    } on ApiException catch (error) {
      errorMessage = "Could not delete FormsTest::test::TestFormTO";
      throw error;
    }
  }

  @action
  Future<void> updateTestFormTO(TestTestFormTOStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOUpdate(newTargetStore);
      await getTests();
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::TestFormTO";
      throw error;
    }
  }
}

class TestTestActorTestsTablePage extends StatefulWidget {
  static const String title = 'Table - Tests';

  @override
  State<StatefulWidget> createState() => _TestTestActorTestsTablePageState();
}

class _TestTestActorTestsTablePageState extends State<TestTestActorTestsTablePage> {
  final tableService = locator<TableService>();
  final TestTestActorTestsTablePageStore pageStore = TestTestActorTestsTablePageStore();
  final TestTestActorTestsTableConfig pageConfig = TestTestActorTestsTableConfig();
  TestTestActorTestsTablePageActions pageActions;

  _TestTestActorTestsTablePageState() {
    if (pageConfig.testsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.testsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.testsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.testsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.testsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings testsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestActorTestsTableTests',
      sortColumnIndex: pageConfig.testsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.testsTableConfig.sortColumnName,
      sortAsc: pageConfig.testsTableConfig.sortAsc,
    );

    pageStore.testsSortColumnIndex = testsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.testsSortColumnName = testsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.testsSortAsc = testsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorTestsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorTestsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getTests().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getTestTestActorTestsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getTestTestActorTestsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getTestTestActorTestsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getTestTestActorTestsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
