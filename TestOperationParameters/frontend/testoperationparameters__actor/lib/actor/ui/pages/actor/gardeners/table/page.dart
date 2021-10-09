//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardeners.table;

class ActorGardenersTablePageStore extends _ActorGardenersTablePageStore with _$ActorGardenersTablePageStore {}

abstract class _ActorGardenersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorGardenersTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GardenerInfoStore targetStore;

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
  int gardenersQueryLimit = (12.0 - 2).round();

  @action
  void setGardenersQueryLimit(double queryLimit) {
    gardenersQueryLimit = queryLimit.round();
  }

  @observable
  List<GardenerInfoStore> gardenersStoreList = ObservableList<GardenerInfoStore>();

  @computed
  bool get nextButtonEnable => gardenersStoreList.length == gardenersQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * gardenersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int gardenersSortColumnIndex;

  @observable
  String gardenersSortColumnName;

  @observable
  bool gardenersSortAsc;

  @action
  void gardenersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (gardenersSortColumnIndex != sortColumnIndex) {
      gardenersSortAsc = true;
    } else {
      gardenersSortAsc = !gardenersSortAsc;
    }

    gardenersSortColumnIndex = sortColumnIndex;
    gardenersSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersActorGardenersTableGardeners',
      sortColumnIndex: gardenersSortColumnIndex,
      sortColumnName: gardenersSortColumnName,
      sortAsc: gardenersSortAsc,
    );
    getGardeners().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorGardenersStoreFuture;

  @action
  Future<GardenerInfoStore> createGardeners(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOperationParametersActorGardenersCreate(targetStore);
      getGardeners();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create gardeners";
      throw error;
    }
  }

  @action
  Future<List<GardenerInfoStore>> getGardeners({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorGardenersStoreFuture = ObservableFuture(_actorRepository.testOperationParametersActorGardenersList(
        sortColumn: gardenersSortColumnName,
        sortAscending: gardenersSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? gardenersQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? gardenersStoreList.last : gardenersStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<GardenerInfoStore> nextItemsList = await actorGardenersStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return gardenersStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      gardenersStoreList.clear();
      gardenersStoreList.addAll(nextItemsList);

      return gardenersStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load gardeners";
      throw error;
    }
  }

  // Gardeners range actions

  @action
  Future<void> deleteGardenerInfo(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoDelete(targetStore);
      getGardeners();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOperationParameters::GardenerInfo";
      throw error;
    }
  }

  @action
  Future<void> updateGardenerInfo(GardenerInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoUpdate(newTargetStore);
      await getGardeners();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::GardenerInfo";
      throw error;
    }
  }
}

class ActorGardenersTablePage extends StatefulWidget {
  static const String title = 'Table - Gardeners';

  @override
  State<StatefulWidget> createState() => _ActorGardenersTablePageState();
}

class _ActorGardenersTablePageState extends State<ActorGardenersTablePage> {
  final tableService = locator<TableService>();
  final ActorGardenersTablePageStore pageStore = ActorGardenersTablePageStore();
  final ActorGardenersTableConfig pageConfig = ActorGardenersTableConfig();
  ActorGardenersTablePageActions pageActions;

  _ActorGardenersTablePageState() {
    if (pageConfig.gardenersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.gardenersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.gardenersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.gardenersTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.gardenersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings gardenersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardenersTableGardeners',
      sortColumnIndex: pageConfig.gardenersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.gardenersTableConfig.sortColumnName,
      sortAsc: pageConfig.gardenersTableConfig.sortAsc,
    );

    pageStore.gardenersSortColumnIndex = gardenersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.gardenersSortColumnName = gardenersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.gardenersSortAsc = gardenersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorGardenersTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardenersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getGardeners().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorGardenersTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorGardenersTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorGardenersTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorGardenersTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
