//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardens.table;

class ActorGardensTablePageStore extends _ActorGardensTablePageStore with _$ActorGardensTablePageStore {}

abstract class _ActorGardensTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorGardensTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GardenInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'pretty', attributeLabel: 'pretty', filterType: FilterType.boolean),
    FilterStore(attributeName: 'address', attributeLabel: 'address', filterType: FilterType.string),
    FilterStore(attributeName: 'lastMowingDate', attributeLabel: 'lastMowingDate', filterType: FilterType.date),
    FilterStore(attributeName: 'id', attributeLabel: 'id', filterType: FilterType.numeric),
    FilterStore(attributeName: 'type', attributeLabel: 'type', filterType: FilterType.enumeration, enumValues: TypesGardenType.values),
  ];

  final String mask = '{pretty,address,lastMowingDate,id,type,desiredType}';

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
  int gardensQueryLimit = (12.0 - 2).round();

  @action
  void setGardensQueryLimit(double queryLimit) {
    gardensQueryLimit = queryLimit.round();
  }

  @observable
  List<GardenInfoStore> gardensStoreList = ObservableList<GardenInfoStore>();

  @computed
  bool get nextButtonEnable => gardensStoreList.length == gardensQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * gardensQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int gardensSortColumnIndex;

  @observable
  String gardensSortColumnName;

  @observable
  bool gardensSortAsc;

  @action
  void gardensSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (gardensSortColumnIndex != sortColumnIndex) {
      gardensSortAsc = true;
    } else {
      gardensSortAsc = !gardensSortAsc;
    }

    gardensSortColumnIndex = sortColumnIndex;
    gardensSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersActorGardensTableGardens',
      sortColumnIndex: gardensSortColumnIndex,
      sortColumnName: gardensSortColumnName,
      sortAsc: gardensSortAsc,
    );
    getGardens().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorGardensStoreFuture;

  @action
  Future<GardenInfoStore> createGardens(GardenInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOperationParametersActorGardensCreate(targetStore);
      getGardens();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create gardens";
      throw error;
    }
  }

  @action
  Future<List<GardenInfoStore>> getGardens({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorGardensStoreFuture = ObservableFuture(_actorRepository.testOperationParametersActorGardensList(
        sortColumn: gardensSortColumnName,
        sortAscending: gardensSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? gardensQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? gardensStoreList.last : gardensStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<GardenInfoStore> nextItemsList = await actorGardensStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return gardensStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      gardensStoreList.clear();
      gardensStoreList.addAll(nextItemsList);

      return gardensStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load gardens";
      throw error;
    }
  }

  // Gardens range actions

  @action
  Future<void> deleteGardenInfo(GardenInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoDelete(targetStore);
      getGardens();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOperationParameters::GardenInfo";
      throw error;
    }
  }

  @action
  Future<void> updateGardenInfo(GardenInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoUpdate(newTargetStore);
      await getGardens();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::GardenInfo";
      throw error;
    }
  }
}

class ActorGardensTablePage extends StatefulWidget {
  static const String title = 'Table - Gardens';

  @override
  State<StatefulWidget> createState() => _ActorGardensTablePageState();
}

class _ActorGardensTablePageState extends State<ActorGardensTablePage> {
  final tableService = locator<TableService>();
  final ActorGardensTablePageStore pageStore = ActorGardensTablePageStore();
  final ActorGardensTableConfig pageConfig = ActorGardensTableConfig();
  ActorGardensTablePageActions pageActions;

  _ActorGardensTablePageState() {
    if (pageConfig.gardensTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.gardensTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.gardensTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.gardensTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.gardensTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings gardensSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensTableGardens',
      sortColumnIndex: pageConfig.gardensTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.gardensTableConfig.sortColumnName,
      sortAsc: pageConfig.gardensTableConfig.sortAsc,
    );

    pageStore.gardensSortColumnIndex = gardensSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.gardensSortColumnName = gardensSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.gardensSortAsc = gardensSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorGardensTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardensTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getGardens().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorGardensTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorGardensTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorGardensTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorGardensTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
