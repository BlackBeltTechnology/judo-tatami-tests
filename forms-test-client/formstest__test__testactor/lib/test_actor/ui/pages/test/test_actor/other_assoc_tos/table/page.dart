//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_assoc_tos.table;

class TestTestActorOtherAssocTOsTablePageStore extends _TestTestActorOtherAssocTOsTablePageStore with _$TestTestActorOtherAssocTOsTablePageStore {}

abstract class _TestTestActorOtherAssocTOsTablePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _TestTestActorOtherAssocTOsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  TestOtherAssocTOStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'attributeeeeee', attributeLabel: 'attributeeeeee', filterType: FilterType.string),
    FilterStore(attributeName: 'integeeeeer', attributeLabel: 'integeeeeer', filterType: FilterType.numeric),
  ];

  final String mask = '{attributeeeeee,integeeeeer}';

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
  int otherAssocTOsQueryLimit = (12.0 - 2).round();

  @action
  void setOtherAssocTOsQueryLimit(double queryLimit) {
    otherAssocTOsQueryLimit = queryLimit.round();
  }

  @observable
  List<TestOtherAssocTOStore> otherAssocTOsStoreList = ObservableList<TestOtherAssocTOStore>();

  @computed
  bool get nextButtonEnable => otherAssocTOsStoreList.length == otherAssocTOsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * otherAssocTOsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int otherAssocTOsSortColumnIndex;

  @observable
  String otherAssocTOsSortColumnName;

  @observable
  bool otherAssocTOsSortAsc;

  @action
  void otherAssocTOsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (otherAssocTOsSortColumnIndex != sortColumnIndex) {
      otherAssocTOsSortAsc = true;
    } else {
      otherAssocTOsSortAsc = !otherAssocTOsSortAsc;
    }

    otherAssocTOsSortColumnIndex = sortColumnIndex;
    otherAssocTOsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'FormsTestTestTestActorOtherAssocTOsTableOtherAssocTOs',
      sortColumnIndex: otherAssocTOsSortColumnIndex,
      sortColumnName: otherAssocTOsSortColumnName,
      sortAsc: otherAssocTOsSortAsc,
    );
    getOtherAssocTOs().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture testActorOtherAssocTOsStoreFuture;

  @action
  Future<TestOtherAssocTOStore> createOtherAssocTOs(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.formsTestTestTestActorOtherAssocTOsCreate(targetStore);
      getOtherAssocTOs();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create otherAssocTOs";
      throw error;
    }
  }

  @action
  Future<List<TestOtherAssocTOStore>> getOtherAssocTOs({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      testActorOtherAssocTOsStoreFuture = ObservableFuture(_actorRepository.formsTestTestTestActorOtherAssocTOsList(
        sortColumn: otherAssocTOsSortColumnName,
        sortAscending: otherAssocTOsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? otherAssocTOsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? otherAssocTOsStoreList.last : otherAssocTOsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<TestOtherAssocTOStore> nextItemsList = await testActorOtherAssocTOsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return otherAssocTOsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      otherAssocTOsStoreList.clear();
      otherAssocTOsStoreList.addAll(nextItemsList);

      return otherAssocTOsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load otherAssocTOs";
      throw error;
    }
  }

  // OtherAssocTOs range actions

  @action
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTODelete(targetStore);
      getOtherAssocTOs();
    } on ApiException catch (error) {
      errorMessage = "Could not delete FormsTest::test::OtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> updateOtherAssocTO(TestOtherAssocTOStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTOUpdate(newTargetStore);
      await getOtherAssocTOs();
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::OtherAssocTO";
      throw error;
    }
  }
}

class TestTestActorOtherAssocTOsTablePage extends StatefulWidget {
  static const String title = 'Table - Other Assoc T Os';

  @override
  State<StatefulWidget> createState() => _TestTestActorOtherAssocTOsTablePageState();
}

class _TestTestActorOtherAssocTOsTablePageState extends State<TestTestActorOtherAssocTOsTablePage> {
  final tableService = locator<TableService>();
  final TestTestActorOtherAssocTOsTablePageStore pageStore = TestTestActorOtherAssocTOsTablePageStore();
  final TestTestActorOtherAssocTOsTableConfig pageConfig = TestTestActorOtherAssocTOsTableConfig();
  TestTestActorOtherAssocTOsTablePageActions pageActions;

  _TestTestActorOtherAssocTOsTablePageState() {
    if (pageConfig.otherAssocTOsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.otherAssocTOsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.otherAssocTOsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.otherAssocTOsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.otherAssocTOsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings otherAssocTOsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestActorOtherAssocTOsTableOtherAssocTOs',
      sortColumnIndex: pageConfig.otherAssocTOsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.otherAssocTOsTableConfig.sortColumnName,
      sortAsc: pageConfig.otherAssocTOsTableConfig.sortAsc,
    );

    pageStore.otherAssocTOsSortColumnIndex = otherAssocTOsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.otherAssocTOsSortColumnName = otherAssocTOsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.otherAssocTOsSortAsc = otherAssocTOsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorOtherAssocTOsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherAssocTOsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getOtherAssocTOs().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getTestTestActorOtherAssocTOsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getTestTestActorOtherAssocTOsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getTestTestActorOtherAssocTOsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getTestTestActorOtherAssocTOsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
