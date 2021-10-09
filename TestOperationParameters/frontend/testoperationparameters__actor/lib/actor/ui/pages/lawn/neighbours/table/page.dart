//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.lawn.neighbours.table;

class LawnNeighboursTablePageStore extends _LawnNeighboursTablePageStore with _$LawnNeighboursTablePageStore {}

abstract class _LawnNeighboursTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _LawnNeighboursTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  LawnStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'address', attributeLabel: 'string', filterType: FilterType.string),
    FilterStore(attributeName: 'id', attributeLabel: 'integer', filterType: FilterType.numeric),
    FilterStore(attributeName: 'lastMowingDate', attributeLabel: 'date', filterType: FilterType.date),
    FilterStore(attributeName: 'purpose', attributeLabel: 'purpose', filterType: FilterType.enumeration, enumValues: TypesPurpose.values),
  ];

  final String mask = '{address,id,lastMowingDate,purpose}';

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
  int neighboursQueryLimit = (12.0 - 2).round();

  @action
  void setNeighboursQueryLimit(double queryLimit) {
    neighboursQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * neighboursQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int neighboursSortColumnIndex;

  @observable
  String neighboursSortColumnName;

  @observable
  bool neighboursSortAsc;

  @action
  void neighboursSetSort(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (neighboursSortColumnIndex != sortColumnIndex) {
      neighboursSortAsc = true;
    } else {
      neighboursSortAsc = !neighboursSortAsc;
    }

    neighboursSortColumnIndex = sortColumnIndex;
    neighboursSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersLawnNeighboursTableNeighbours',
      sortColumnIndex: neighboursSortColumnIndex,
      sortColumnName: neighboursSortColumnName,
      sortAsc: neighboursSortAsc,
    );
    getNeighbours(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture lawnNeighboursStoreFuture;

  @action
  Future<List<LawnStore>> getNeighbours(LawnStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      lawnNeighboursStoreFuture = ObservableFuture(_actorRepository.testOperationParametersLawnNeighboursList(
        ownerStore,
        sortColumn: neighboursSortColumnName,
        sortAscending: neighboursSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? neighboursQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.neighbours.last : ownerStore.neighbours.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<LawnStore> nextItemsList = await lawnNeighboursStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.neighbours;
      }

      nextButtonEnable = true && nextItemsList.length >= neighboursQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.neighbours.clear();
      ownerStore.neighbours.addAll(nextItemsList);

      return ownerStore.neighbours;
    } on ApiException catch (error) {
      errorMessage = "Could not load neighbours";
      throw error;
    }
  }

  // Neighbours range actions

  @observable
  ObservableFuture lawnNeighboursStoreRangeFuture;

  @observable
  int neighboursSortColumnIndexRange;

  @observable
  String neighboursSortColumnNameRange;

  @observable
  bool neighboursSortAscRange;

  @observable
  List<LawnStore> neighboursStoreRangeList = ObservableList<LawnStore>();

  @computed
  int get neighboursTableForRangeItemsRangeStart => nextPageCounterForNeighboursRange * neighboursQueryLimit + 1;

  @computed
  int get neighboursTableForRangeItemsRangeEnd => neighboursTableForRangeItemsRangeStart - 1 + neighboursStoreRangeList.length;

  @computed
  bool get nextButtonEnableForNeighboursRange => neighboursStoreRangeList.length == neighboursQueryLimit && !nextPageIsEmptyForNeighboursRange;

  @observable
  int nextPageCounterForNeighboursRange = 0;

  @computed
  bool get previousButtonEnableForNeighboursRange => nextPageCounterForNeighboursRange > 0;

  @observable
  bool nextPageIsEmptyForNeighboursRange = false;

  @action
  void neighboursSetSortRange(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (neighboursSortColumnIndexRange != sortColumnIndex) {
      neighboursSortAscRange = true;
    } else {
      neighboursSortAscRange = !neighboursSortAscRange;
    }

    neighboursSortColumnIndexRange = sortColumnIndex;
    neighboursSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersLawnNeighboursTableNeighboursRange',
      sortColumnIndex: neighboursSortColumnIndexRange,
      sortColumnName: neighboursSortColumnNameRange,
      sortAsc: neighboursSortAscRange,
    );

    getRangeForNeighbours(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<LawnStore>> getRangeForNeighbours(LawnStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForNeighboursRange = 0;
      }

      lawnNeighboursStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersLawnRangeOfNeighboursToUpdate(
        ownerStore,
        sortColumn: neighboursSortColumnNameRange,
        sortAscending: neighboursSortAscRange,
        queryLimit: queryLimit ?? neighboursQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? neighboursStoreRangeList.last : neighboursStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<LawnStore> nextItemsList = await lawnNeighboursStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForNeighboursRange = true;
        return neighboursStoreRangeList;
      }

      nextPageIsEmptyForNeighboursRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForNeighboursRange++;
        } else {
          nextPageCounterForNeighboursRange--;
        }
      }

      neighboursStoreRangeList.clear();
      neighboursStoreRangeList.addAll(nextItemsList);
      return neighboursStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of neighbours";
      throw error;
    }
  }
}

class LawnNeighboursTablePage extends StatefulWidget {
  static const String title = 'Table - Neighbours';

  final LawnStore ownerStore;

  const LawnNeighboursTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _LawnNeighboursTablePageState(ownerStore: ownerStore);
}

class _LawnNeighboursTablePageState extends State<LawnNeighboursTablePage> {
  final LawnStore ownerStore;

  final tableService = locator<TableService>();
  final LawnNeighboursTablePageStore pageStore = LawnNeighboursTablePageStore();
  final LawnNeighboursTableConfig pageConfig = LawnNeighboursTableConfig();
  LawnNeighboursTablePageActions pageActions;

  _LawnNeighboursTablePageState({@required this.ownerStore}) {
    if (pageConfig.neighboursTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.neighboursTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.neighboursTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.neighboursTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.neighboursTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings neighboursSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersLawnNeighboursTableNeighbours',
      sortColumnIndex: pageConfig.neighboursTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.neighboursTableConfig.sortColumnName,
      sortAsc: pageConfig.neighboursTableConfig.sortAsc,
    );

    pageStore.neighboursSortColumnIndex = neighboursSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.neighboursSortColumnName = neighboursSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.neighboursSortAsc = neighboursSortSettings.sortAsc; // TODO: JNG-2716

    // Rangeable sorting variables init with default values
    SortSettings neighboursSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersLawnNeighboursTableNeighboursRange',
      sortColumnIndex: pageConfig.neighboursTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.neighboursTableConfig.sortColumnName,
      sortAsc: pageConfig.neighboursTableConfig.sortAsc,
    );

    pageStore.neighboursSortColumnIndexRange = neighboursSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.neighboursSortColumnNameRange = neighboursSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.neighboursSortAscRange = neighboursSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = LawnNeighboursTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, LawnNeighboursTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getNeighbours(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getLawnNeighboursTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getLawnNeighboursTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getLawnNeighboursTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getLawnNeighboursTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
