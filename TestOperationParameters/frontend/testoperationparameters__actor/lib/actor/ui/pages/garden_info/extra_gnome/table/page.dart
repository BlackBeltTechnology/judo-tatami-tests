//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.extra_gnome.table;

class GardenInfoExtraGnomeTablePageStore extends _GardenInfoExtraGnomeTablePageStore with _$GardenInfoExtraGnomeTablePageStore {}

abstract class _GardenInfoExtraGnomeTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState unsetActionLoadingState;

  _GardenInfoExtraGnomeTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    unsetActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GnomeInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'hatColour', attributeLabel: 'hatColour', filterType: FilterType.string),
  ];

  final String mask = '{hatColour}';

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
  int extraGnomeQueryLimit = (2.0 - 2).round();

  @action
  void setExtraGnomeQueryLimit(double queryLimit) {
    extraGnomeQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture gardenInfoExtraGnomeStoreFuture;

  @action
  Future<GnomeInfoStore> getExtraGnome(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      gardenInfoExtraGnomeStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoExtraGnomeGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.extraGnome = await gardenInfoExtraGnomeStoreFuture;
      return ownerStore.extraGnome;
    } on ApiException catch (error) {
      errorMessage = "Could not load extraGnome";
      throw error;
    }
  }

  // ExtraGnome range actions

  @observable
  ObservableFuture gardenInfoExtraGnomeStoreRangeFuture;

  @observable
  int extraGnomeSortColumnIndexRange;

  @observable
  String extraGnomeSortColumnNameRange;

  @observable
  bool extraGnomeSortAscRange;

  @observable
  List<GnomeInfoStore> extraGnomeStoreRangeList = ObservableList<GnomeInfoStore>();

  @computed
  int get extraGnomeTableForRangeItemsRangeStart => nextPageCounterForExtraGnomeRange * extraGnomeQueryLimit + 1;

  @computed
  int get extraGnomeTableForRangeItemsRangeEnd => extraGnomeTableForRangeItemsRangeStart - 1 + extraGnomeStoreRangeList.length;

  @computed
  bool get nextButtonEnableForExtraGnomeRange => extraGnomeStoreRangeList.length == extraGnomeQueryLimit && !nextPageIsEmptyForExtraGnomeRange;

  @observable
  int nextPageCounterForExtraGnomeRange = 0;

  @computed
  bool get previousButtonEnableForExtraGnomeRange => nextPageCounterForExtraGnomeRange > 0;

  @observable
  bool nextPageIsEmptyForExtraGnomeRange = false;

  @action
  void extraGnomeSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (extraGnomeSortColumnIndexRange != sortColumnIndex) {
      extraGnomeSortAscRange = true;
    } else {
      extraGnomeSortAscRange = !extraGnomeSortAscRange;
    }

    extraGnomeSortColumnIndexRange = sortColumnIndex;
    extraGnomeSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersGardenInfoExtraGnomeTableExtraGnomeRange',
      sortColumnIndex: extraGnomeSortColumnIndexRange,
      sortColumnName: extraGnomeSortColumnNameRange,
      sortAsc: extraGnomeSortAscRange,
    );

    getRangeForExtraGnome(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<GnomeInfoStore>> getRangeForExtraGnome(GardenInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForExtraGnomeRange = 0;
      }

      gardenInfoExtraGnomeStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRangeOfExtraGnomeToUpdate(
        ownerStore,
        sortColumn: extraGnomeSortColumnNameRange,
        sortAscending: extraGnomeSortAscRange,
        queryLimit: queryLimit ?? extraGnomeQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? extraGnomeStoreRangeList.last : extraGnomeStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<GnomeInfoStore> nextItemsList = await gardenInfoExtraGnomeStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForExtraGnomeRange = true;
        return extraGnomeStoreRangeList;
      }

      nextPageIsEmptyForExtraGnomeRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForExtraGnomeRange++;
        } else {
          nextPageCounterForExtraGnomeRange--;
        }
      }

      extraGnomeStoreRangeList.clear();
      extraGnomeStoreRangeList.addAll(nextItemsList);
      return extraGnomeStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of extraGnome";
      throw error;
    }
  }

  @action
  Future<void> setExtraGnome(GardenInfoStore ownerStore, GnomeInfoStore selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoSetExtraGnome(ownerStore, selectedStore);
      getExtraGnome(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set extraGnome";
      throw error;
    }
  }

  @action
  Future<void> unsetExtraGnome(GardenInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoUnsetExtraGnome(ownerStore);
      getExtraGnome(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not unset extraGnome";
      throw error;
    }
  }
}

class GardenInfoExtraGnomeTablePage extends StatefulWidget {
  static const String title = 'Table - Extra Gnome';

  final GardenInfoStore ownerStore;

  const GardenInfoExtraGnomeTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoExtraGnomeTablePageState(ownerStore: ownerStore);
}

class _GardenInfoExtraGnomeTablePageState extends State<GardenInfoExtraGnomeTablePage> {
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoExtraGnomeTablePageStore pageStore = GardenInfoExtraGnomeTablePageStore();
  final GardenInfoExtraGnomeTableConfig pageConfig = GardenInfoExtraGnomeTableConfig();
  GardenInfoExtraGnomeTablePageActions pageActions;

  _GardenInfoExtraGnomeTablePageState({@required this.ownerStore}) {
    if (pageConfig.extraGnomeTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.extraGnomeTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.extraGnomeTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.extraGnomeTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.extraGnomeTableConfig.filtersHorizontalOrientation);

    // Rangeable sorting variables init with default values
    SortSettings extraGnomeSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenInfoExtraGnomeTableExtraGnomeRange',
      sortColumnIndex: pageConfig.extraGnomeTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.extraGnomeTableConfig.sortColumnName,
      sortAsc: pageConfig.extraGnomeTableConfig.sortAsc,
    );

    pageStore.extraGnomeSortColumnIndexRange = extraGnomeSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.extraGnomeSortColumnNameRange = extraGnomeSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.extraGnomeSortAscRange = extraGnomeSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = GardenInfoExtraGnomeTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoExtraGnomeTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getExtraGnome(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenInfoExtraGnomeTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenInfoExtraGnomeTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenInfoExtraGnomeTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenInfoExtraGnomeTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
