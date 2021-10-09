//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.rooms.update;

class ActorRoomsUpdatePageStore extends _ActorRoomsUpdatePageStore with _$ActorRoomsUpdatePageStore {}

abstract class _ActorRoomsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorRoomsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.colours != null)
      targetStore.colours.sort(ActorRoomsUpdatePageStoreSortComparator.getColoursSortComparator(coloursSortColumnIndex, coloursSortAsc));
    if (targetStore.furnitures != null)
      targetStore.furnitures.sort(ActorRoomsUpdatePageStoreSortComparator.getFurnituresSortComparator(furnituresSortColumnIndex, furnituresSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  RoomInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'area': ErrorMessage(),
    'built': ErrorMessage(),
    'cozy': ErrorMessage(),
    'feedbackAllowed': ErrorMessage(),
    'furnished': ErrorMessage(),
    'goodbye': ErrorMessage(),
    'happyFeedback': ErrorMessage(),
    'message': ErrorMessage(),
    'moreInfo': ErrorMessage(),
    'name': ErrorMessage(),
    'sadFeedback': ErrorMessage(),
    'style': ErrorMessage(),
    'uncomfy': ErrorMessage(),
    'updateDoors': ErrorMessage(),
    'welcome': ErrorMessage(),
    'backDoor': ErrorMessage(),
    'colours': ErrorMessage(),
    'frontDoor': ErrorMessage(),
    'furnitures': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshRoomInfo(RoomInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyRoomInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::RoomInfo";
      throw error;
    }
  }

  @action
  Future<RoomInfoStore> validate(RoomInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyRoomInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestReadOnly::RoomInfo";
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

  // Colours range actions

  @observable
  ObservableFuture roomInfoColoursStoreRangeFuture;

  @observable
  int coloursSortColumnIndexRange;

  @observable
  String coloursSortColumnNameRange;

  @observable
  bool coloursSortAscRange;

  @observable
  List<ColourInfoStore> coloursStoreRangeList = ObservableList<ColourInfoStore>();

  @computed
  int get coloursTableForRangeItemsRangeStart => nextPageCounterForColoursRange * coloursQueryLimit + 1;

  @computed
  int get coloursTableForRangeItemsRangeEnd => coloursTableForRangeItemsRangeStart - 1 + coloursStoreRangeList.length;

  @computed
  bool get nextButtonEnableForColoursRange => coloursStoreRangeList.length == coloursQueryLimit && !nextPageIsEmptyForColoursRange;

  @observable
  int nextPageCounterForColoursRange = 0;

  @computed
  bool get previousButtonEnableForColoursRange => nextPageCounterForColoursRange > 0;

  @observable
  bool nextPageIsEmptyForColoursRange = false;

  @action
  void coloursSetSortRange(RoomInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (coloursSortColumnIndexRange != sortColumnIndex) {
      coloursSortAscRange = true;
    } else {
      coloursSortAscRange = !coloursSortAscRange;
    }

    coloursSortColumnIndexRange = sortColumnIndex;
    coloursSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestReadOnlyActorRoomsEditColoursRange',
      sortColumnIndex: coloursSortColumnIndexRange,
      sortColumnName: coloursSortColumnNameRange,
      sortAsc: coloursSortAscRange,
    );

    getRangeForColours(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<ColourInfoStore>> getRangeForColours(RoomInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForColoursRange = 0;
      }

      roomInfoColoursStoreRangeFuture = ObservableFuture(_actorRepository.testReadOnlyRoomInfoRangeOfColoursToUpdate(
        ownerStore,
        sortColumn: coloursSortColumnNameRange,
        sortAscending: coloursSortAscRange,
        queryLimit: queryLimit ?? coloursQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? coloursStoreRangeList.last : coloursStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ColourInfoStore> nextItemsList = await roomInfoColoursStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForColoursRange = true;
        return coloursStoreRangeList;
      }

      nextPageIsEmptyForColoursRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForColoursRange++;
        } else {
          nextPageCounterForColoursRange--;
        }
      }

      coloursStoreRangeList.clear();
      coloursStoreRangeList.addAll(nextItemsList);
      return coloursStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of colours";
      throw error;
    }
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

  // Furnitures range actions

  @observable
  ObservableFuture roomInfoFurnituresStoreRangeFuture;

  @observable
  int furnituresSortColumnIndexRange;

  @observable
  String furnituresSortColumnNameRange;

  @observable
  bool furnituresSortAscRange;

  @observable
  List<FurnitureInfoStore> furnituresStoreRangeList = ObservableList<FurnitureInfoStore>();

  @computed
  int get furnituresTableForRangeItemsRangeStart => nextPageCounterForFurnituresRange * furnituresQueryLimit + 1;

  @computed
  int get furnituresTableForRangeItemsRangeEnd => furnituresTableForRangeItemsRangeStart - 1 + furnituresStoreRangeList.length;

  @computed
  bool get nextButtonEnableForFurnituresRange => furnituresStoreRangeList.length == furnituresQueryLimit && !nextPageIsEmptyForFurnituresRange;

  @observable
  int nextPageCounterForFurnituresRange = 0;

  @computed
  bool get previousButtonEnableForFurnituresRange => nextPageCounterForFurnituresRange > 0;

  @observable
  bool nextPageIsEmptyForFurnituresRange = false;

  @action
  void furnituresSetSortRange(RoomInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (furnituresSortColumnIndexRange != sortColumnIndex) {
      furnituresSortAscRange = true;
    } else {
      furnituresSortAscRange = !furnituresSortAscRange;
    }

    furnituresSortColumnIndexRange = sortColumnIndex;
    furnituresSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestReadOnlyActorRoomsEditFurnituresRange',
      sortColumnIndex: furnituresSortColumnIndexRange,
      sortColumnName: furnituresSortColumnNameRange,
      sortAsc: furnituresSortAscRange,
    );

    getRangeForFurnitures(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<FurnitureInfoStore>> getRangeForFurnitures(RoomInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForFurnituresRange = 0;
      }

      roomInfoFurnituresStoreRangeFuture = ObservableFuture(_actorRepository.testReadOnlyRoomInfoRangeOfFurnituresToUpdate(
        ownerStore,
        sortColumn: furnituresSortColumnNameRange,
        sortAscending: furnituresSortAscRange,
        queryLimit: queryLimit ?? furnituresQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? furnituresStoreRangeList.last : furnituresStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FurnitureInfoStore> nextItemsList = await roomInfoFurnituresStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForFurnituresRange = true;
        return furnituresStoreRangeList;
      }

      nextPageIsEmptyForFurnituresRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForFurnituresRange++;
        } else {
          nextPageCounterForFurnituresRange--;
        }
      }

      furnituresStoreRangeList.clear();
      furnituresStoreRangeList.addAll(nextItemsList);
      return furnituresStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of furnitures";
      throw error;
    }
  }

  @observable
  int frontDoorQueryLimit = 5; // For judo link setter dialog

  // FrontDoor range actions

  @observable
  ObservableFuture roomInfoFrontDoorStoreRangeFuture;

  @observable
  int frontDoorSortColumnIndexRange;

  @observable
  String frontDoorSortColumnNameRange;

  @observable
  bool frontDoorSortAscRange;

  @observable
  List<DoorInfoStore> frontDoorStoreRangeList = ObservableList<DoorInfoStore>();

  @computed
  int get frontDoorTableForRangeItemsRangeStart => nextPageCounterForFrontDoorRange * frontDoorQueryLimit + 1;

  @computed
  int get frontDoorTableForRangeItemsRangeEnd => frontDoorTableForRangeItemsRangeStart - 1 + frontDoorStoreRangeList.length;

  @computed
  bool get nextButtonEnableForFrontDoorRange => frontDoorStoreRangeList.length == frontDoorQueryLimit && !nextPageIsEmptyForFrontDoorRange;

  @observable
  int nextPageCounterForFrontDoorRange = 0;

  @computed
  bool get previousButtonEnableForFrontDoorRange => nextPageCounterForFrontDoorRange > 0;

  @observable
  bool nextPageIsEmptyForFrontDoorRange = false;

  @action
  void frontDoorSetSortRange(RoomInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (frontDoorSortColumnIndexRange != sortColumnIndex) {
      frontDoorSortAscRange = true;
    } else {
      frontDoorSortAscRange = !frontDoorSortAscRange;
    }

    frontDoorSortColumnIndexRange = sortColumnIndex;
    frontDoorSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestReadOnlyActorRoomsEditFrontDoorRange',
      sortColumnIndex: frontDoorSortColumnIndexRange,
      sortColumnName: frontDoorSortColumnNameRange,
      sortAsc: frontDoorSortAscRange,
    );

    getRangeForFrontDoor(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<DoorInfoStore>> getRangeForFrontDoor(RoomInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForFrontDoorRange = 0;
      }

      roomInfoFrontDoorStoreRangeFuture = ObservableFuture(_actorRepository.testReadOnlyRoomInfoRangeOfFrontDoorToUpdate(
        ownerStore,
        sortColumn: frontDoorSortColumnNameRange,
        sortAscending: frontDoorSortAscRange,
        queryLimit: queryLimit ?? frontDoorQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? frontDoorStoreRangeList.last : frontDoorStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<DoorInfoStore> nextItemsList = await roomInfoFrontDoorStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForFrontDoorRange = true;
        return frontDoorStoreRangeList;
      }

      nextPageIsEmptyForFrontDoorRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForFrontDoorRange++;
        } else {
          nextPageCounterForFrontDoorRange--;
        }
      }

      frontDoorStoreRangeList.clear();
      frontDoorStoreRangeList.addAll(nextItemsList);
      return frontDoorStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of frontDoor";
      throw error;
    }
  }

  @observable
  int backDoorQueryLimit = 5; // For judo link setter dialog

  // BackDoor range actions

  @observable
  ObservableFuture roomInfoBackDoorStoreRangeFuture;

  @observable
  int backDoorSortColumnIndexRange;

  @observable
  String backDoorSortColumnNameRange;

  @observable
  bool backDoorSortAscRange;

  @observable
  List<DoorInfoStore> backDoorStoreRangeList = ObservableList<DoorInfoStore>();

  @computed
  int get backDoorTableForRangeItemsRangeStart => nextPageCounterForBackDoorRange * backDoorQueryLimit + 1;

  @computed
  int get backDoorTableForRangeItemsRangeEnd => backDoorTableForRangeItemsRangeStart - 1 + backDoorStoreRangeList.length;

  @computed
  bool get nextButtonEnableForBackDoorRange => backDoorStoreRangeList.length == backDoorQueryLimit && !nextPageIsEmptyForBackDoorRange;

  @observable
  int nextPageCounterForBackDoorRange = 0;

  @computed
  bool get previousButtonEnableForBackDoorRange => nextPageCounterForBackDoorRange > 0;

  @observable
  bool nextPageIsEmptyForBackDoorRange = false;

  @action
  void backDoorSetSortRange(RoomInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (backDoorSortColumnIndexRange != sortColumnIndex) {
      backDoorSortAscRange = true;
    } else {
      backDoorSortAscRange = !backDoorSortAscRange;
    }

    backDoorSortColumnIndexRange = sortColumnIndex;
    backDoorSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestReadOnlyActorRoomsEditBackDoorRange',
      sortColumnIndex: backDoorSortColumnIndexRange,
      sortColumnName: backDoorSortColumnNameRange,
      sortAsc: backDoorSortAscRange,
    );

    getRangeForBackDoor(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<DoorInfoStore>> getRangeForBackDoor(RoomInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForBackDoorRange = 0;
      }

      roomInfoBackDoorStoreRangeFuture = ObservableFuture(_actorRepository.testReadOnlyRoomInfoRangeOfBackDoorToUpdate(
        ownerStore,
        sortColumn: backDoorSortColumnNameRange,
        sortAscending: backDoorSortAscRange,
        queryLimit: queryLimit ?? backDoorQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? backDoorStoreRangeList.last : backDoorStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<DoorInfoStore> nextItemsList = await roomInfoBackDoorStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForBackDoorRange = true;
        return backDoorStoreRangeList;
      }

      nextPageIsEmptyForBackDoorRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForBackDoorRange++;
        } else {
          nextPageCounterForBackDoorRange--;
        }
      }

      backDoorStoreRangeList.clear();
      backDoorStoreRangeList.addAll(nextItemsList);
      return backDoorStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of backDoor";
      throw error;
    }
  }

  // BackDoor embedded table order

  // BackDoor aggregation actions

  @observable
  ObservableFuture roomInfoBackDoorStoreFuture;

  @action
  Future<void> setBackDoor(RoomInfoStore ownerStore, DoorInfoStore selectedStore) async {
    try {
      ownerStore.backDoor = selectedStore;
    } on ApiException catch (error) {
      errorMessage = "Could not set backDoor";
      throw error;
    }
  }

  @action
  Future<void> unsetBackDoor(RoomInfoStore ownerStore) async {
    try {
      ownerStore.backDoor = null;
    } on ApiException catch (error) {
      errorMessage = "Could not unset backDoor";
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
      'TestReadOnlyActorRoomsEditColours',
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
  Future<List<ColourInfoStore>> addColours(RoomInfoStore ownerStore, List<ColourInfoStore> selectedStore) async {
    try {
      ownerStore.colours.addAll(selectedStore);
      return ownerStore.colours;
    } on ApiException catch (error) {
      errorMessage = "Could not add colours";
      throw error;
    }
  }

  @action
  Future<void> removeColours(RoomInfoStore ownerStore, ColourInfoStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.colours.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove colours";
      throw error;
    }
  }

  @action
  Future<void> setColours(RoomInfoStore ownerStore, List<ColourInfoStore> selectedStore) async {
    try {
      ownerStore.colours = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set colours";
      throw error;
    }
  }

  // FrontDoor embedded table order

  // FrontDoor aggregation actions

  @observable
  ObservableFuture roomInfoFrontDoorStoreFuture;

  @action
  Future<void> setFrontDoor(RoomInfoStore ownerStore, DoorInfoStore selectedStore) async {
    try {
      ownerStore.frontDoor = selectedStore;
    } on ApiException catch (error) {
      errorMessage = "Could not set frontDoor";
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
      'TestReadOnlyActorRoomsEditFurnitures',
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
  Future<List<FurnitureInfoStore>> addFurnitures(RoomInfoStore ownerStore, List<FurnitureInfoStore> selectedStore) async {
    try {
      ownerStore.furnitures.addAll(selectedStore);
      return ownerStore.furnitures;
    } on ApiException catch (error) {
      errorMessage = "Could not add furnitures";
      throw error;
    }
  }

  @action
  Future<void> removeFurnitures(RoomInfoStore ownerStore, FurnitureInfoStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.furnitures.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove furnitures";
      throw error;
    }
  }

  @action
  Future<void> setFurnitures(RoomInfoStore ownerStore, List<FurnitureInfoStore> selectedStore) async {
    try {
      ownerStore.furnitures = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set furnitures";
      throw error;
    }
  }
}

class ActorRoomsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final RoomInfoStore targetStore;

  const ActorRoomsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorRoomsUpdatePageState(targetStore: targetStore);
}

class _ActorRoomsUpdatePageState extends State<ActorRoomsUpdatePage> {
  final RoomInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorRoomsUpdatePageStore pageStore = ActorRoomsUpdatePageStore();
  final ActorRoomsUpdateConfig pageConfig = ActorRoomsUpdateConfig();
  ActorRoomsUpdatePageActions pageActions;

  _ActorRoomsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    SortSettings frontDoorLinkRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsEditFrontDoorRange',
      sortColumnIndex: pageConfig.frontDoorTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.frontDoorTableConfig.sortColumnName,
      sortAsc: pageConfig.frontDoorTableConfig.sortAsc,
    );

    pageStore.frontDoorSortColumnIndexRange = frontDoorLinkRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.frontDoorSortColumnNameRange = frontDoorLinkRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.frontDoorSortAscRange = frontDoorLinkRangeSortSettings.sortAsc;

    /// Rangeable (link) sorting variables init with default values
    SortSettings backDoorLinkRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsEditBackDoorRange',
      sortColumnIndex: pageConfig.backDoorTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.backDoorTableConfig.sortColumnName,
      sortAsc: pageConfig.backDoorTableConfig.sortAsc,
    );

    pageStore.backDoorSortColumnIndexRange = backDoorLinkRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.backDoorSortColumnNameRange = backDoorLinkRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.backDoorSortAscRange = backDoorLinkRangeSortSettings.sortAsc;

    /// Rangeable (table) sorting variables init with default values
    SortSettings coloursTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsEditColoursRange',
      sortColumnIndex: pageConfig.coloursTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.coloursTableConfig.sortColumnName,
      sortAsc: pageConfig.coloursTableConfig.sortAsc,
    );

    pageStore.coloursSortColumnIndexRange = coloursTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.coloursSortColumnNameRange = coloursTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.coloursSortAscRange = coloursTableRangeSortSettings.sortAsc;

    /// Rangeable (table) sorting variables init with default values
    SortSettings furnituresTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsEditFurnituresRange',
      sortColumnIndex: pageConfig.furnituresTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.furnituresTableConfig.sortColumnName,
      sortAsc: pageConfig.furnituresTableConfig.sortAsc,
    );

    pageStore.furnituresSortColumnIndexRange = furnituresTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.furnituresSortColumnNameRange = furnituresTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.furnituresSortAscRange = furnituresTableRangeSortSettings.sortAsc;

    /// Aggregate table sorting variables init with default values
    SortSettings coloursSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsEditColours',
      sortColumnIndex: pageConfig.coloursTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.coloursTableConfig.sortColumnName,
      sortAsc: pageConfig.coloursTableConfig.sortAsc,
    );

    pageStore.coloursSortColumnIndex = coloursSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.coloursSortColumnName = coloursSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.coloursSortAsc = coloursSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings furnituresSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorRoomsEditFurnitures',
      sortColumnIndex: pageConfig.furnituresTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.furnituresTableConfig.sortColumnName,
      sortAsc: pageConfig.furnituresTableConfig.sortAsc,
    );

    pageStore.furnituresSortColumnIndex = furnituresSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.furnituresSortColumnName = furnituresSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.furnituresSortAsc = furnituresSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorRoomsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorRoomsUpdatePage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'feedbackAllowed': GlobalKey(),
    'updateDoors': GlobalKey(),
    'name': GlobalKey(),
    'area': GlobalKey(),
    'built': GlobalKey(),
    'cozy': GlobalKey(),
    'happyFeedback': GlobalKey(),
    'style': GlobalKey(),
    'furnished': GlobalKey(),
    'uncomfy': GlobalKey(),
    'sadFeedback': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorRoomsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorRoomsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorRoomsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorRoomsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
