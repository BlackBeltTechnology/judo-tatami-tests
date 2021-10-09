//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.rooms.table;

class ActorRoomsTablePageStore extends _ActorRoomsTablePageStore with _$ActorRoomsTablePageStore {}

abstract class _ActorRoomsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorRoomsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  RoomInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'area', attributeLabel: 'area', filterType: FilterType.numeric),
    FilterStore(attributeName: 'built', attributeLabel: 'built', filterType: FilterType.dateTime),
    FilterStore(attributeName: 'cozy', attributeLabel: 'cozy', filterType: FilterType.boolean),
    FilterStore(attributeName: 'uncomfy', attributeLabel: 'uncomfy', filterType: FilterType.boolean),
  ];

  final String mask = '{name,area,built,cozy,uncomfy}';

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
  int roomsQueryLimit = (12.0 - 2).round();

  @action
  void setRoomsQueryLimit(double queryLimit) {
    roomsQueryLimit = queryLimit.round();
  }

  @observable
  List<RoomInfoStore> roomsStoreList = ObservableList<RoomInfoStore>();

  @computed
  bool get nextButtonEnable => roomsStoreList.length == roomsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * roomsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int roomsSortColumnIndex;

  @observable
  String roomsSortColumnName;

  @observable
  bool roomsSortAsc;

  @action
  void roomsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (roomsSortColumnIndex != sortColumnIndex) {
      roomsSortAsc = true;
    } else {
      roomsSortAsc = !roomsSortAsc;
    }

    roomsSortColumnIndex = sortColumnIndex;
    roomsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestReadOnlyActorRoomsTableRooms',
      sortColumnIndex: roomsSortColumnIndex,
      sortColumnName: roomsSortColumnName,
      sortAsc: roomsSortAsc,
    );
    getRooms().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorRoomsStoreFuture;

  @action
  Future<RoomInfoStore> createRooms(RoomInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testReadOnlyActorRoomsCreate(targetStore);
      getRooms();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create rooms";
      throw error;
    }
  }

  @action
  Future<List<RoomInfoStore>> getRooms({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorRoomsStoreFuture = ObservableFuture(_actorRepository.testReadOnlyActorRoomsList(
        sortColumn: roomsSortColumnName,
        sortAscending: roomsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? roomsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? roomsStoreList.last : roomsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<RoomInfoStore> nextItemsList = await actorRoomsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return roomsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      roomsStoreList.clear();
      roomsStoreList.addAll(nextItemsList);

      return roomsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load rooms";
      throw error;
    }
  }

  // Rooms range actions

  @action
  Future<void> deleteRoomInfo(RoomInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoDelete(targetStore);
      getRooms();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestReadOnly::RoomInfo";
      throw error;
    }
  }

  @action
  Future<void> updateRoomInfo(RoomInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoUpdate(newTargetStore);
      await getRooms();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::RoomInfo";
      throw error;
    }
  }
}

class ActorRoomsTablePage extends StatefulWidget {
  static const String title = 'Table - Rooms';

  @override
  State<StatefulWidget> createState() => _ActorRoomsTablePageState();
}

class _ActorRoomsTablePageState extends State<ActorRoomsTablePage> {
  final tableService = locator<TableService>();
  final ActorRoomsTablePageStore pageStore = ActorRoomsTablePageStore();
  final ActorRoomsTableConfig pageConfig = ActorRoomsTableConfig();
  ActorRoomsTablePageActions pageActions;

  _ActorRoomsTablePageState() {
    if (pageConfig.roomsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.roomsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.roomsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.roomsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.roomsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings roomsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsTableRooms',
      sortColumnIndex: pageConfig.roomsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.roomsTableConfig.sortColumnName,
      sortAsc: pageConfig.roomsTableConfig.sortAsc,
    );

    pageStore.roomsSortColumnIndex = roomsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.roomsSortColumnName = roomsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.roomsSortAsc = roomsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorRoomsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorRoomsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getRooms().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorRoomsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorRoomsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorRoomsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorRoomsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
