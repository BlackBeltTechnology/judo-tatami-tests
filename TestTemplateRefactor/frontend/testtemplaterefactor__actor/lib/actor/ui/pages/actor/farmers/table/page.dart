//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.farmers.table;

class ActorFarmersTablePageStore extends _ActorFarmersTablePageStore with _$ActorFarmersTablePageStore {}

abstract class _ActorFarmersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorFarmersTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  FarmerStore targetStore;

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
  int farmersQueryLimit = (12.0 - 2).round();

  @action
  void setFarmersQueryLimit(double queryLimit) {
    farmersQueryLimit = queryLimit.round();
  }

  @observable
  List<FarmerStore> farmersStoreList = ObservableList<FarmerStore>();

  @computed
  bool get nextButtonEnable => farmersStoreList.length == farmersQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * farmersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int farmersSortColumnIndex;

  @observable
  String farmersSortColumnName;

  @observable
  bool farmersSortAsc;

  @action
  void farmersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (farmersSortColumnIndex != sortColumnIndex) {
      farmersSortAsc = true;
    } else {
      farmersSortAsc = !farmersSortAsc;
    }

    farmersSortColumnIndex = sortColumnIndex;
    farmersSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestTemplateRefactorActorFarmersTableFarmers',
      sortColumnIndex: farmersSortColumnIndex,
      sortColumnName: farmersSortColumnName,
      sortAsc: farmersSortAsc,
    );
    getFarmers().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorFarmersStoreFuture;

  @action
  Future<FarmerStore> createFarmers(FarmerStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testTemplateRefactorActorFarmersCreate(targetStore);
      getFarmers();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create farmers";
      throw error;
    }
  }

  @action
  Future<List<FarmerStore>> getFarmers({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorFarmersStoreFuture = ObservableFuture(_actorRepository.testTemplateRefactorActorFarmersList(
        sortColumn: farmersSortColumnName,
        sortAscending: farmersSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? farmersQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? farmersStoreList.last : farmersStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FarmerStore> nextItemsList = await actorFarmersStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return farmersStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      farmersStoreList.clear();
      farmersStoreList.addAll(nextItemsList);

      return farmersStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load farmers";
      throw error;
    }
  }

  // Farmers range actions

  @action
  Future<void> deleteFarmer(FarmerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorFarmerDelete(targetStore);
      getFarmers();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestTemplateRefactor::Farmer";
      throw error;
    }
  }

  @action
  Future<void> updateFarmer(FarmerStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorFarmerUpdate(newTargetStore);
      await getFarmers();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::Farmer";
      throw error;
    }
  }
}

class ActorFarmersTablePage extends StatefulWidget {
  static const String title = 'Table - Farmers';

  @override
  State<StatefulWidget> createState() => _ActorFarmersTablePageState();
}

class _ActorFarmersTablePageState extends State<ActorFarmersTablePage> {
  final tableService = locator<TableService>();
  final ActorFarmersTablePageStore pageStore = ActorFarmersTablePageStore();
  final ActorFarmersTableConfig pageConfig = ActorFarmersTableConfig();
  ActorFarmersTablePageActions pageActions;

  _ActorFarmersTablePageState() {
    if (pageConfig.farmersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.farmersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.farmersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.farmersTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.farmersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings farmersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorFarmersTableFarmers',
      sortColumnIndex: pageConfig.farmersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.farmersTableConfig.sortColumnName,
      sortAsc: pageConfig.farmersTableConfig.sortAsc,
    );

    pageStore.farmersSortColumnIndex = farmersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.farmersSortColumnName = farmersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.farmersSortAsc = farmersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorFarmersTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFarmersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getFarmers().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorFarmersTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorFarmersTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorFarmersTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorFarmersTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
