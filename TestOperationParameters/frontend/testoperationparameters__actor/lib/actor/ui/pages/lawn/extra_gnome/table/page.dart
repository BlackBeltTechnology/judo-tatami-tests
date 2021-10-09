//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.lawn.extra_gnome.table;

class LawnExtraGnomeTablePageStore extends _LawnExtraGnomeTablePageStore with _$LawnExtraGnomeTablePageStore {}

abstract class _LawnExtraGnomeTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _LawnExtraGnomeTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GnomeStore targetStore;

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
  ObservableFuture lawnExtraGnomeStoreFuture;

  @action
  Future<GnomeStore> getExtraGnome(LawnStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      lawnExtraGnomeStoreFuture = ObservableFuture(_actorRepository.testOperationParametersLawnExtraGnomeGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.extraGnome = await lawnExtraGnomeStoreFuture;
      return ownerStore.extraGnome;
    } on ApiException catch (error) {
      errorMessage = "Could not load extraGnome";
      throw error;
    }
  }

  // ExtraGnome range actions

  @observable
  ObservableFuture lawnExtraGnomeStoreRangeFuture;

  @observable
  int extraGnomeSortColumnIndexRange;

  @observable
  String extraGnomeSortColumnNameRange;

  @observable
  bool extraGnomeSortAscRange;

  @observable
  List<GnomeStore> extraGnomeStoreRangeList = ObservableList<GnomeStore>();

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
  void extraGnomeSetSortRange(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (extraGnomeSortColumnIndexRange != sortColumnIndex) {
      extraGnomeSortAscRange = true;
    } else {
      extraGnomeSortAscRange = !extraGnomeSortAscRange;
    }

    extraGnomeSortColumnIndexRange = sortColumnIndex;
    extraGnomeSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersLawnExtraGnomeTableExtraGnomeRange',
      sortColumnIndex: extraGnomeSortColumnIndexRange,
      sortColumnName: extraGnomeSortColumnNameRange,
      sortAsc: extraGnomeSortAscRange,
    );

    getRangeForExtraGnome(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<GnomeStore>> getRangeForExtraGnome(LawnStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForExtraGnomeRange = 0;
      }

      lawnExtraGnomeStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersLawnRangeOfExtraGnomeToUpdate(
        ownerStore,
        sortColumn: extraGnomeSortColumnNameRange,
        sortAscending: extraGnomeSortAscRange,
        queryLimit: queryLimit ?? extraGnomeQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? extraGnomeStoreRangeList.last : extraGnomeStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<GnomeStore> nextItemsList = await lawnExtraGnomeStoreRangeFuture;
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
}

class LawnExtraGnomeTablePage extends StatefulWidget {
  static const String title = 'Table - Extra Gnome';

  final LawnStore ownerStore;

  const LawnExtraGnomeTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _LawnExtraGnomeTablePageState(ownerStore: ownerStore);
}

class _LawnExtraGnomeTablePageState extends State<LawnExtraGnomeTablePage> {
  final LawnStore ownerStore;

  final tableService = locator<TableService>();
  final LawnExtraGnomeTablePageStore pageStore = LawnExtraGnomeTablePageStore();
  final LawnExtraGnomeTableConfig pageConfig = LawnExtraGnomeTableConfig();
  LawnExtraGnomeTablePageActions pageActions;

  _LawnExtraGnomeTablePageState({@required this.ownerStore}) {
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
      'TestOperationParametersLawnExtraGnomeTableExtraGnomeRange',
      sortColumnIndex: pageConfig.extraGnomeTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.extraGnomeTableConfig.sortColumnName,
      sortAsc: pageConfig.extraGnomeTableConfig.sortAsc,
    );

    pageStore.extraGnomeSortColumnIndexRange = extraGnomeSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.extraGnomeSortColumnNameRange = extraGnomeSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.extraGnomeSortAscRange = extraGnomeSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = LawnExtraGnomeTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, LawnExtraGnomeTablePage.title));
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
        return getLawnExtraGnomeTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getLawnExtraGnomeTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getLawnExtraGnomeTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getLawnExtraGnomeTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
