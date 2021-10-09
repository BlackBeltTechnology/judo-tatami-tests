//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.doors.table;

class ActorDoorsTablePageStore extends _ActorDoorsTablePageStore with _$ActorDoorsTablePageStore {}

abstract class _ActorDoorsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorDoorsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  DoorInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'material', attributeLabel: 'material', filterType: FilterType.enumeration, enumValues: TestReadOnlyMaterial.values),
    FilterStore(attributeName: 'sign', attributeLabel: 'sign', filterType: FilterType.string),
    FilterStore(attributeName: 'selectMaterial', attributeLabel: 'selectMaterial', filterType: FilterType.boolean),
  ];

  final String mask = '{material,sign,selectMaterial}';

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
  int doorsQueryLimit = (12.0 - 2).round();

  @action
  void setDoorsQueryLimit(double queryLimit) {
    doorsQueryLimit = queryLimit.round();
  }

  @observable
  List<DoorInfoStore> doorsStoreList = ObservableList<DoorInfoStore>();

  @computed
  bool get nextButtonEnable => doorsStoreList.length == doorsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * doorsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int doorsSortColumnIndex;

  @observable
  String doorsSortColumnName;

  @observable
  bool doorsSortAsc;

  @action
  void doorsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (doorsSortColumnIndex != sortColumnIndex) {
      doorsSortAsc = true;
    } else {
      doorsSortAsc = !doorsSortAsc;
    }

    doorsSortColumnIndex = sortColumnIndex;
    doorsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestReadOnlyActorDoorsTableDoors',
      sortColumnIndex: doorsSortColumnIndex,
      sortColumnName: doorsSortColumnName,
      sortAsc: doorsSortAsc,
    );
    getDoors().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorDoorsStoreFuture;

  @action
  Future<DoorInfoStore> createDoors(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testReadOnlyActorDoorsCreate(targetStore);
      getDoors();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create doors";
      throw error;
    }
  }

  @action
  Future<List<DoorInfoStore>> getDoors({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorDoorsStoreFuture = ObservableFuture(_actorRepository.testReadOnlyActorDoorsList(
        sortColumn: doorsSortColumnName,
        sortAscending: doorsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? doorsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? doorsStoreList.last : doorsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<DoorInfoStore> nextItemsList = await actorDoorsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return doorsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      doorsStoreList.clear();
      doorsStoreList.addAll(nextItemsList);

      return doorsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load doors";
      throw error;
    }
  }

  // Doors range actions

  @action
  Future<void> deleteDoorInfo(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyDoorInfoDelete(targetStore);
      getDoors();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestReadOnly::DoorInfo";
      throw error;
    }
  }

  @action
  Future<void> updateDoorInfo(DoorInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyDoorInfoUpdate(newTargetStore);
      await getDoors();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::DoorInfo";
      throw error;
    }
  }
}

class ActorDoorsTablePage extends StatefulWidget {
  static const String title = 'Table - Doors';

  @override
  State<StatefulWidget> createState() => _ActorDoorsTablePageState();
}

class _ActorDoorsTablePageState extends State<ActorDoorsTablePage> {
  final tableService = locator<TableService>();
  final ActorDoorsTablePageStore pageStore = ActorDoorsTablePageStore();
  final ActorDoorsTableConfig pageConfig = ActorDoorsTableConfig();
  ActorDoorsTablePageActions pageActions;

  _ActorDoorsTablePageState() {
    if (pageConfig.doorsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.doorsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.doorsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.doorsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.doorsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings doorsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorDoorsTableDoors',
      sortColumnIndex: pageConfig.doorsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.doorsTableConfig.sortColumnName,
      sortAsc: pageConfig.doorsTableConfig.sortAsc,
    );

    pageStore.doorsSortColumnIndex = doorsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.doorsSortColumnName = doorsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.doorsSortAsc = doorsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorDoorsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorDoorsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getDoors().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorDoorsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorDoorsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorDoorsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorDoorsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
