//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.one_other_assoc_to.table;

class TestTestFormTOOneOtherAssocTOTablePageStore extends _TestTestFormTOOneOtherAssocTOTablePageStore with _$TestTestFormTOOneOtherAssocTOTablePageStore {}

abstract class _TestTestFormTOOneOtherAssocTOTablePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState unsetActionLoadingState;

  _TestTestFormTOOneOtherAssocTOTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    unsetActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  int oneOtherAssocTOQueryLimit = (2.0 - 2).round();

  @action
  void setOneOtherAssocTOQueryLimit(double queryLimit) {
    oneOtherAssocTOQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture testFormTOOneOtherAssocTOStoreFuture;

  @action
  Future<TestOtherAssocTOStore> createOneOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.formsTestTestTestFormTOOneOtherAssocTOCreate(ownerStore, targetStore);
      getOneOtherAssocTO(ownerStore);
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create oneOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<TestOtherAssocTOStore> getOneOtherAssocTO(TestTestFormTOStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      testFormTOOneOtherAssocTOStoreFuture = ObservableFuture(_actorRepository.formsTestTestTestFormTOOneOtherAssocTOGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.oneOtherAssocTO = await testFormTOOneOtherAssocTOStoreFuture;
      return ownerStore.oneOtherAssocTO;
    } on ApiException catch (error) {
      errorMessage = "Could not load oneOtherAssocTO";
      throw error;
    }
  }

  // OneOtherAssocTO range actions

  @observable
  ObservableFuture testFormTOOneOtherAssocTOStoreRangeFuture;

  @observable
  int oneOtherAssocTOSortColumnIndexRange;

  @observable
  String oneOtherAssocTOSortColumnNameRange;

  @observable
  bool oneOtherAssocTOSortAscRange;

  @observable
  List<TestOtherAssocTOStore> oneOtherAssocTOStoreRangeList = ObservableList<TestOtherAssocTOStore>();

  @computed
  int get oneOtherAssocTOTableForRangeItemsRangeStart => nextPageCounterForOneOtherAssocTORange * oneOtherAssocTOQueryLimit + 1;

  @computed
  int get oneOtherAssocTOTableForRangeItemsRangeEnd => oneOtherAssocTOTableForRangeItemsRangeStart - 1 + oneOtherAssocTOStoreRangeList.length;

  @computed
  bool get nextButtonEnableForOneOtherAssocTORange =>
      oneOtherAssocTOStoreRangeList.length == oneOtherAssocTOQueryLimit && !nextPageIsEmptyForOneOtherAssocTORange;

  @observable
  int nextPageCounterForOneOtherAssocTORange = 0;

  @computed
  bool get previousButtonEnableForOneOtherAssocTORange => nextPageCounterForOneOtherAssocTORange > 0;

  @observable
  bool nextPageIsEmptyForOneOtherAssocTORange = false;

  @action
  void oneOtherAssocTOSetSortRange(TestTestFormTOStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (oneOtherAssocTOSortColumnIndexRange != sortColumnIndex) {
      oneOtherAssocTOSortAscRange = true;
    } else {
      oneOtherAssocTOSortAscRange = !oneOtherAssocTOSortAscRange;
    }

    oneOtherAssocTOSortColumnIndexRange = sortColumnIndex;
    oneOtherAssocTOSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'FormsTestTestTestFormTOOneOtherAssocTOTableOneOtherAssocTORange',
      sortColumnIndex: oneOtherAssocTOSortColumnIndexRange,
      sortColumnName: oneOtherAssocTOSortColumnNameRange,
      sortAsc: oneOtherAssocTOSortAscRange,
    );

    getRangeForOneOtherAssocTO(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<TestOtherAssocTOStore>> getRangeForOneOtherAssocTO(TestTestFormTOStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForOneOtherAssocTORange = 0;
      }

      testFormTOOneOtherAssocTOStoreRangeFuture = ObservableFuture(_actorRepository.formsTestTestTestFormTORangeOfOneOtherAssocTOToUpdate(
        ownerStore,
        sortColumn: oneOtherAssocTOSortColumnNameRange,
        sortAscending: oneOtherAssocTOSortAscRange,
        queryLimit: queryLimit ?? oneOtherAssocTOQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? oneOtherAssocTOStoreRangeList.last : oneOtherAssocTOStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<TestOtherAssocTOStore> nextItemsList = await testFormTOOneOtherAssocTOStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForOneOtherAssocTORange = true;
        return oneOtherAssocTOStoreRangeList;
      }

      nextPageIsEmptyForOneOtherAssocTORange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForOneOtherAssocTORange++;
        } else {
          nextPageCounterForOneOtherAssocTORange--;
        }
      }

      oneOtherAssocTOStoreRangeList.clear();
      oneOtherAssocTOStoreRangeList.addAll(nextItemsList);
      return oneOtherAssocTOStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of oneOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> setOneOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOSetOneOtherAssocTO(ownerStore, selectedStore);
      getOneOtherAssocTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set oneOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> unsetOneOtherAssocTO(TestTestFormTOStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOUnsetOneOtherAssocTO(ownerStore);
      getOneOtherAssocTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not unset oneOtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTODelete(targetStore);
      getOneOtherAssocTO(ownerStore);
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
      await getOneOtherAssocTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::OtherAssocTO";
      throw error;
    }
  }
}

class TestTestFormTOOneOtherAssocTOTablePage extends StatefulWidget {
  static const String title = 'Table - One Other Assoc TO';

  final TestTestFormTOStore ownerStore;

  const TestTestFormTOOneOtherAssocTOTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestFormTOOneOtherAssocTOTablePageState(ownerStore: ownerStore);
}

class _TestTestFormTOOneOtherAssocTOTablePageState extends State<TestTestFormTOOneOtherAssocTOTablePage> {
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOOneOtherAssocTOTablePageStore pageStore = TestTestFormTOOneOtherAssocTOTablePageStore();
  final TestTestFormTOOneOtherAssocTOTableConfig pageConfig = TestTestFormTOOneOtherAssocTOTableConfig();
  TestTestFormTOOneOtherAssocTOTablePageActions pageActions;

  _TestTestFormTOOneOtherAssocTOTablePageState({@required this.ownerStore}) {
    if (pageConfig.oneOtherAssocTOTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.oneOtherAssocTOTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.oneOtherAssocTOTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.oneOtherAssocTOTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.oneOtherAssocTOTableConfig.filtersHorizontalOrientation);

    // Rangeable sorting variables init with default values
    SortSettings oneOtherAssocTOSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestFormTOOneOtherAssocTOTableOneOtherAssocTORange',
      sortColumnIndex: pageConfig.oneOtherAssocTOTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.oneOtherAssocTOTableConfig.sortColumnName,
      sortAsc: pageConfig.oneOtherAssocTOTableConfig.sortAsc,
    );

    pageStore.oneOtherAssocTOSortColumnIndexRange = oneOtherAssocTOSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.oneOtherAssocTOSortColumnNameRange = oneOtherAssocTOSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.oneOtherAssocTOSortAscRange = oneOtherAssocTOSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = TestTestFormTOOneOtherAssocTOTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOOneOtherAssocTOTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getOneOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getTestTestFormTOOneOtherAssocTOTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getTestTestFormTOOneOtherAssocTOTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getTestTestFormTOOneOtherAssocTOTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getTestTestFormTOOneOtherAssocTOTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
