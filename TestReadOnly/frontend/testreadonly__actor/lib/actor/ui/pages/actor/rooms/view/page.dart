//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.rooms.view;

class ActorRoomsViewPageStore extends _ActorRoomsViewPageStore with _$ActorRoomsViewPageStore {}

abstract class _ActorRoomsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorRoomsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.colours != null)
      targetStore.colours.sort(ActorRoomsViewPageStoreSortComparator.getColoursSortComparator(coloursSortColumnIndex, coloursSortAsc));
    if (targetStore.furnitures != null)
      targetStore.furnitures.sort(ActorRoomsViewPageStoreSortComparator.getFurnituresSortComparator(furnituresSortColumnIndex, furnituresSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  RoomInfoStore targetStore;

  @action
  Future<void> refreshRoomInfo(RoomInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyRoomInfoGetByIdentifier(
        targetStore,
        mask:
            '{welcome,feedbackAllowed,updateDoors,name,area,built,cozy,happyFeedback,style,furnished,uncomfy,sadFeedback,goodbye,message,moreInfo,frontDoor{sign},colours{name,red,green,blue},backDoor{sign},furnitures{name,price,material,selectMaterial}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::RoomInfo";
      throw error;
    }
  }

  @action
  Future<void> updateRoomInfo(RoomInfoStore newTargetStore, RoomInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoUpdate(newTargetStore);
      await refreshRoomInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::RoomInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteRoomInfo(RoomInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete rooms";
      throw error;
    }
  }

  @observable
  int coloursQueryLimit = (7.0 - 2).round();

  // Colours embedded table paging

  @computed
  int get coloursTableItemsRangeStart => coloursTablePageNumber * coloursQueryLimit + 1;

  @computed
  int get coloursTableItemsRangeEnd => coloursTableItemsRangeStart - 1 + coloursTablePagingList.length;

  @observable
  int coloursTablePageNumber = 0;

  @computed
  bool get coloursTablePreviousEnable => coloursTablePageNumber > 0;

  @computed
  bool get coloursTableNextEnable => (coloursTablePageNumber * coloursQueryLimit + coloursQueryLimit) < targetStore.colours.length;

  @action
  void coloursTableNextPage() {
    if (coloursTableNextEnable) {
      coloursTablePageNumber++;
    }
  }

  @action
  void coloursTablePreviousPage() {
    if (coloursTablePreviousEnable) {
      coloursTablePageNumber--;
    }
  }

  @computed
  List<ColourInfoStore> get coloursTablePagingList {
    int subListStart = coloursTablePageNumber * coloursQueryLimit;
    int subListEnd;
    if (coloursTableNextEnable) {
      subListEnd = subListStart + coloursQueryLimit;
    } else {
      subListEnd = targetStore.colours.length;
    }
    return targetStore.colours.sublist(subListStart, subListEnd);
  }

  @observable
  int furnituresQueryLimit = (7.0 - 2).round();

  // Furnitures embedded table paging

  @computed
  int get furnituresTableItemsRangeStart => furnituresTablePageNumber * furnituresQueryLimit + 1;

  @computed
  int get furnituresTableItemsRangeEnd => furnituresTableItemsRangeStart - 1 + furnituresTablePagingList.length;

  @observable
  int furnituresTablePageNumber = 0;

  @computed
  bool get furnituresTablePreviousEnable => furnituresTablePageNumber > 0;

  @computed
  bool get furnituresTableNextEnable => (furnituresTablePageNumber * furnituresQueryLimit + furnituresQueryLimit) < targetStore.furnitures.length;

  @action
  void furnituresTableNextPage() {
    if (furnituresTableNextEnable) {
      furnituresTablePageNumber++;
    }
  }

  @action
  void furnituresTablePreviousPage() {
    if (furnituresTablePreviousEnable) {
      furnituresTablePageNumber--;
    }
  }

  @computed
  List<FurnitureInfoStore> get furnituresTablePagingList {
    int subListStart = furnituresTablePageNumber * furnituresQueryLimit;
    int subListEnd;
    if (furnituresTableNextEnable) {
      subListEnd = subListStart + furnituresQueryLimit;
    } else {
      subListEnd = targetStore.furnitures.length;
    }
    return targetStore.furnitures.sublist(subListStart, subListEnd);
  }

  // BackDoor embedded table order

  // BackDoor aggregation actions

  @observable
  ObservableFuture roomInfoBackDoorStoreFuture;

  @action
  Future<void> createBackDoor(RoomInfoStore ownerStore, DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoBackDoorCreate(ownerStore, targetStore);
      refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create backDoor";
      throw error;
    }
  }

  @action
  Future<void> deleteBackDoorDoorInfo(DoorInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      await _actorRepository.testReadOnlyDoorInfoDelete(targetStore);
      refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete doorInfo";
      throw error;
    }
  }

  @action
  Future<void> updateBackDoorDoorInfo(DoorInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyDoorInfoUpdate(targetStore);
      await refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update doorInfo";
      throw error;
    }
  }

  // Colours embedded table order

  @observable
  int coloursSortColumnIndex;

  @observable
  String coloursSortColumnName;

  @observable
  bool coloursSortAsc;

  @observable
  Comparator coloursSortCompare;

  @action
  void coloursSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, RoomInfoStore store) {
    if (coloursSortColumnIndex != sortColumnIndex) {
      coloursSortAsc = true;
    } else {
      coloursSortAsc = !coloursSortAsc;
    }
    coloursSortColumnIndex = sortColumnIndex;
    coloursSortColumnName = sortColumnName;
    coloursSortCompare = sortCompare;

    tableService.storeSorting(
      'TestReadOnlyActorRoomsViewColours',
      sortColumnIndex: coloursSortColumnIndex,
      sortColumnName: coloursSortColumnName,
      sortAsc: coloursSortAsc,
    );

    store.colours.sort(sortCompare);
  }

  // Colours aggregation actions

  @observable
  ObservableFuture roomInfoColoursStoreFuture;

  @action
  Future<void> createColours(RoomInfoStore ownerStore, ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoColoursCreate(ownerStore, targetStore);
      refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create colours";
      throw error;
    }
  }

  @action
  Future<void> deleteColoursColourInfo(ColourInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      await _actorRepository.testReadOnlyColourInfoDelete(targetStore);
      refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete colourInfo";
      throw error;
    }
  }

  @action
  Future<void> updateColoursColourInfo(ColourInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoUpdate(targetStore);
      await refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update colourInfo";
      throw error;
    }
  }

  // FrontDoor embedded table order

  // FrontDoor aggregation actions

  @observable
  ObservableFuture roomInfoFrontDoorStoreFuture;

  @action
  Future<void> updateFrontDoorDoorInfo(DoorInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyDoorInfoUpdate(targetStore);
      await refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update doorInfo";
      throw error;
    }
  }

  // Furnitures embedded table order

  @observable
  int furnituresSortColumnIndex;

  @observable
  String furnituresSortColumnName;

  @observable
  bool furnituresSortAsc;

  @observable
  Comparator furnituresSortCompare;

  @action
  void furnituresSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, RoomInfoStore store) {
    if (furnituresSortColumnIndex != sortColumnIndex) {
      furnituresSortAsc = true;
    } else {
      furnituresSortAsc = !furnituresSortAsc;
    }
    furnituresSortColumnIndex = sortColumnIndex;
    furnituresSortColumnName = sortColumnName;
    furnituresSortCompare = sortCompare;

    tableService.storeSorting(
      'TestReadOnlyActorRoomsViewFurnitures',
      sortColumnIndex: furnituresSortColumnIndex,
      sortColumnName: furnituresSortColumnName,
      sortAsc: furnituresSortAsc,
    );

    store.furnitures.sort(sortCompare);
  }

  // Furnitures aggregation actions

  @observable
  ObservableFuture roomInfoFurnituresStoreFuture;

  @action
  Future<void> createFurnitures(RoomInfoStore ownerStore, FurnitureInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyRoomInfoFurnituresCreate(ownerStore, targetStore);
      refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create furnitures";
      throw error;
    }
  }

  @action
  Future<void> deleteFurnituresFurnitureInfo(FurnitureInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      await _actorRepository.testReadOnlyFurnitureInfoDelete(targetStore);
      refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete furnitureInfo";
      throw error;
    }
  }

  @action
  Future<void> updateFurnituresFurnitureInfo(FurnitureInfoStore targetStore, RoomInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyFurnitureInfoUpdate(targetStore);
      await refreshRoomInfo(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update furnitureInfo";
      throw error;
    }
  }

//OPERATIONS
}

class ActorRoomsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorRoomsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorRoomsViewPageState(idParam: idParam);
}

class _ActorRoomsViewPageState extends State<ActorRoomsViewPage> {
  final String idParam;
  RoomInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorRoomsViewPageStore pageStore = ActorRoomsViewPageStore();
  final ActorRoomsViewConfig pageConfig = ActorRoomsViewConfig();
  ActorRoomsViewPageActions pageActions;

  _ActorRoomsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings coloursSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsViewColours',
      sortColumnIndex: pageConfig.coloursTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.coloursTableConfig.sortColumnName,
      sortAsc: pageConfig.coloursTableConfig.sortAsc,
    );

    pageStore.coloursSortColumnIndex = coloursSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.coloursSortColumnName = coloursSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.coloursSortAsc = coloursSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings furnituresSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsViewFurnitures',
      sortColumnIndex: pageConfig.furnituresTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.furnituresTableConfig.sortColumnName,
      sortAsc: pageConfig.furnituresTableConfig.sortAsc,
    );

    pageStore.furnituresSortColumnIndex = furnituresSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.furnituresSortColumnName = furnituresSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.furnituresSortAsc = furnituresSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = RoomInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorRoomsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshRoomInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorRoomsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorRoomsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorRoomsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorRoomsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorRoomsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
