//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

class TestTestFormTOMultipleOtherAssocTOTablePageStore extends _TestTestFormTOMultipleOtherAssocTOTablePageStore
    with _$TestTestFormTOMultipleOtherAssocTOTablePageStore {}

abstract class _TestTestFormTOMultipleOtherAssocTOTablePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState addActionLoadingState;

  _TestTestFormTOMultipleOtherAssocTOTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    addActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  int multipleOtherAssocTOQueryLimit = (12.0 - 2).round();

  @action
  void setMultipleOtherAssocTOQueryLimit(double queryLimit) {
    multipleOtherAssocTOQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * multipleOtherAssocTOQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int multipleOtherAssocTOSortColumnIndex;

  @observable
  String multipleOtherAssocTOSortColumnName;

  @observable
  bool multipleOtherAssocTOSortAsc;

  @action
  void multipleOtherAssocTOSetSort(TestTestFormTOStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (multipleOtherAssocTOSortColumnIndex != sortColumnIndex) {
      multipleOtherAssocTOSortAsc = true;
    } else {
      multipleOtherAssocTOSortAsc = !multipleOtherAssocTOSortAsc;
    }

    multipleOtherAssocTOSortColumnIndex = sortColumnIndex;
    multipleOtherAssocTOSortColumnName = sortColumnName;
    tableService.storeSorting(
      'FormsTestTestTestFormTOMultipleOtherAssocTOTableMultipleOtherAssocTO',
      sortColumnIndex: multipleOtherAssocTOSortColumnIndex,
      sortColumnName: multipleOtherAssocTOSortColumnName,
      sortAsc: multipleOtherAssocTOSortAsc,
    );
    getMultipleOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture testFormTOMultipleOtherAssocTOStoreFuture;

  @action
  Future<TestOtherAssocTOStore> createMultipleOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.formsTestTestTestFormTOMultipleOtherAssocTOCreate(ownerStore, targetStore);
      getMultipleOtherAssocTO(ownerStore);
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create multipleOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<List<TestOtherAssocTOStore>> addMultipleOtherAssocTO(TestTestFormTOStore ownerStore, List<TestOtherAssocTOStore> selectedStore) async {
    try {
      await _actorRepository.formsTestTestTestFormTOAddMultipleOtherAssocTO(ownerStore, selectedStore);
      ownerStore.multipleOtherAssocTO.addAll(selectedStore);
      return ownerStore.multipleOtherAssocTO;
    } on ApiException catch (error) {
      errorMessage = "Could not add multipleOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> removeMultipleOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore selectedStore) async {
    try {
      errorMessage = null;
      testFormTOMultipleOtherAssocTOStoreFuture =
          ObservableFuture(_actorRepository.formsTestTestTestFormTORemoveMultipleOtherAssocTO(ownerStore, [selectedStore]));
      await testFormTOMultipleOtherAssocTOStoreFuture;
      ownerStore.multipleOtherAssocTO.remove(selectedStore); // TODO: fix with remove more than 1 element
    } on ApiException catch (error) {
      errorMessage = "Could not remove multipleOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<List<TestOtherAssocTOStore>> getMultipleOtherAssocTO(TestTestFormTOStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      testFormTOMultipleOtherAssocTOStoreFuture = ObservableFuture(_actorRepository.formsTestTestTestFormTOMultipleOtherAssocTOList(
        ownerStore,
        sortColumn: multipleOtherAssocTOSortColumnName,
        sortAscending: multipleOtherAssocTOSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? multipleOtherAssocTOQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.multipleOtherAssocTO.last : ownerStore.multipleOtherAssocTO.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<TestOtherAssocTOStore> nextItemsList = await testFormTOMultipleOtherAssocTOStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.multipleOtherAssocTO;
      }

      nextButtonEnable = true && nextItemsList.length >= multipleOtherAssocTOQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.multipleOtherAssocTO.clear();
      ownerStore.multipleOtherAssocTO.addAll(nextItemsList);

      return ownerStore.multipleOtherAssocTO;
    } on ApiException catch (error) {
      errorMessage = "Could not load multipleOtherAssocTO";
      throw error;
    }
  }

  // MultipleOtherAssocTO range actions

  @observable
  ObservableFuture testFormTOMultipleOtherAssocTOStoreRangeFuture;

  @observable
  int multipleOtherAssocTOSortColumnIndexRange;

  @observable
  String multipleOtherAssocTOSortColumnNameRange;

  @observable
  bool multipleOtherAssocTOSortAscRange;

  @observable
  List<TestOtherAssocTOStore> multipleOtherAssocTOStoreRangeList = ObservableList<TestOtherAssocTOStore>();

  @computed
  int get multipleOtherAssocTOTableForRangeItemsRangeStart => nextPageCounterForMultipleOtherAssocTORange * multipleOtherAssocTOQueryLimit + 1;

  @computed
  int get multipleOtherAssocTOTableForRangeItemsRangeEnd => multipleOtherAssocTOTableForRangeItemsRangeStart - 1 + multipleOtherAssocTOStoreRangeList.length;

  @computed
  bool get nextButtonEnableForMultipleOtherAssocTORange =>
      multipleOtherAssocTOStoreRangeList.length == multipleOtherAssocTOQueryLimit && !nextPageIsEmptyForMultipleOtherAssocTORange;

  @observable
  int nextPageCounterForMultipleOtherAssocTORange = 0;

  @computed
  bool get previousButtonEnableForMultipleOtherAssocTORange => nextPageCounterForMultipleOtherAssocTORange > 0;

  @observable
  bool nextPageIsEmptyForMultipleOtherAssocTORange = false;

  @action
  void multipleOtherAssocTOSetSortRange(TestTestFormTOStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (multipleOtherAssocTOSortColumnIndexRange != sortColumnIndex) {
      multipleOtherAssocTOSortAscRange = true;
    } else {
      multipleOtherAssocTOSortAscRange = !multipleOtherAssocTOSortAscRange;
    }

    multipleOtherAssocTOSortColumnIndexRange = sortColumnIndex;
    multipleOtherAssocTOSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'FormsTestTestTestFormTOMultipleOtherAssocTOTableMultipleOtherAssocTORange',
      sortColumnIndex: multipleOtherAssocTOSortColumnIndexRange,
      sortColumnName: multipleOtherAssocTOSortColumnNameRange,
      sortAsc: multipleOtherAssocTOSortAscRange,
    );

    getRangeForMultipleOtherAssocTO(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<TestOtherAssocTOStore>> getRangeForMultipleOtherAssocTO(TestTestFormTOStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForMultipleOtherAssocTORange = 0;
      }

      testFormTOMultipleOtherAssocTOStoreRangeFuture = ObservableFuture(_actorRepository.formsTestTestTestFormTORangeOfMultipleOtherAssocTOToUpdate(
        ownerStore,
        sortColumn: multipleOtherAssocTOSortColumnNameRange,
        sortAscending: multipleOtherAssocTOSortAscRange,
        queryLimit: queryLimit ?? multipleOtherAssocTOQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? multipleOtherAssocTOStoreRangeList.last : multipleOtherAssocTOStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<TestOtherAssocTOStore> nextItemsList = await testFormTOMultipleOtherAssocTOStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForMultipleOtherAssocTORange = true;
        return multipleOtherAssocTOStoreRangeList;
      }

      nextPageIsEmptyForMultipleOtherAssocTORange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForMultipleOtherAssocTORange++;
        } else {
          nextPageCounterForMultipleOtherAssocTORange--;
        }
      }

      multipleOtherAssocTOStoreRangeList.clear();
      multipleOtherAssocTOStoreRangeList.addAll(nextItemsList);
      return multipleOtherAssocTOStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of multipleOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> setMultipleOtherAssocTO(TestTestFormTOStore ownerStore, List<TestOtherAssocTOStore> selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOSetMultipleOtherAssocTO(ownerStore, selectedStore);
      getMultipleOtherAssocTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set multipleOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTODelete(targetStore);
      getMultipleOtherAssocTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete FormsTest::test::OtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> updateOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTOUpdate(newTargetStore);
      await getMultipleOtherAssocTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::OtherAssocTO";
      throw error;
    }
  }
}

class TestTestFormTOMultipleOtherAssocTOTablePage extends StatefulWidget {
  static const String title = 'Table - Multiple Other Assoc TO';

  final TestTestFormTOStore ownerStore;

  const TestTestFormTOMultipleOtherAssocTOTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestFormTOMultipleOtherAssocTOTablePageState(ownerStore: ownerStore);
}

class _TestTestFormTOMultipleOtherAssocTOTablePageState extends State<TestTestFormTOMultipleOtherAssocTOTablePage> {
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOMultipleOtherAssocTOTablePageStore pageStore = TestTestFormTOMultipleOtherAssocTOTablePageStore();
  final TestTestFormTOMultipleOtherAssocTOTableConfig pageConfig = TestTestFormTOMultipleOtherAssocTOTableConfig();
  TestTestFormTOMultipleOtherAssocTOTablePageActions pageActions;

  _TestTestFormTOMultipleOtherAssocTOTablePageState({@required this.ownerStore}) {
    if (pageConfig.multipleOtherAssocTOTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.multipleOtherAssocTOTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.multipleOtherAssocTOTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.multipleOtherAssocTOTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.multipleOtherAssocTOTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings multipleOtherAssocTOSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestFormTOMultipleOtherAssocTOTableMultipleOtherAssocTO',
      sortColumnIndex: pageConfig.multipleOtherAssocTOTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.multipleOtherAssocTOTableConfig.sortColumnName,
      sortAsc: pageConfig.multipleOtherAssocTOTableConfig.sortAsc,
    );

    pageStore.multipleOtherAssocTOSortColumnIndex = multipleOtherAssocTOSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.multipleOtherAssocTOSortColumnName = multipleOtherAssocTOSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.multipleOtherAssocTOSortAsc = multipleOtherAssocTOSortSettings.sortAsc; // TODO: JNG-2716

    // Rangeable sorting variables init with default values
    SortSettings multipleOtherAssocTOSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestFormTOMultipleOtherAssocTOTableMultipleOtherAssocTORange',
      sortColumnIndex: pageConfig.multipleOtherAssocTOTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.multipleOtherAssocTOTableConfig.sortColumnName,
      sortAsc: pageConfig.multipleOtherAssocTOTableConfig.sortAsc,
    );

    pageStore.multipleOtherAssocTOSortColumnIndexRange = multipleOtherAssocTOSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.multipleOtherAssocTOSortColumnNameRange = multipleOtherAssocTOSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.multipleOtherAssocTOSortAscRange = multipleOtherAssocTOSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = TestTestFormTOMultipleOtherAssocTOTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOMultipleOtherAssocTOTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getMultipleOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getTestTestFormTOMultipleOtherAssocTOTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getTestTestFormTOMultipleOtherAssocTOTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getTestTestFormTOMultipleOtherAssocTOTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getTestTestFormTOMultipleOtherAssocTOTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
