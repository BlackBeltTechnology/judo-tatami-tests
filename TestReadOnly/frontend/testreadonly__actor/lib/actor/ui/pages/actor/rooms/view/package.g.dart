// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.rooms.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorRoomsViewPageStore on _ActorRoomsViewPageStore, Store {
  Computed<int> _$coloursTableItemsRangeStartComputed;

  @override
  int get coloursTableItemsRangeStart => (_$coloursTableItemsRangeStartComputed ??=
          Computed<int>(() => super.coloursTableItemsRangeStart, name: '_ActorRoomsViewPageStore.coloursTableItemsRangeStart'))
      .value;
  Computed<int> _$coloursTableItemsRangeEndComputed;

  @override
  int get coloursTableItemsRangeEnd =>
      (_$coloursTableItemsRangeEndComputed ??= Computed<int>(() => super.coloursTableItemsRangeEnd, name: '_ActorRoomsViewPageStore.coloursTableItemsRangeEnd'))
          .value;
  Computed<bool> _$coloursTablePreviousEnableComputed;

  @override
  bool get coloursTablePreviousEnable => (_$coloursTablePreviousEnableComputed ??=
          Computed<bool>(() => super.coloursTablePreviousEnable, name: '_ActorRoomsViewPageStore.coloursTablePreviousEnable'))
      .value;
  Computed<bool> _$coloursTableNextEnableComputed;

  @override
  bool get coloursTableNextEnable =>
      (_$coloursTableNextEnableComputed ??= Computed<bool>(() => super.coloursTableNextEnable, name: '_ActorRoomsViewPageStore.coloursTableNextEnable')).value;
  Computed<List<ColourInfoStore>> _$coloursTablePagingListComputed;

  @override
  List<ColourInfoStore> get coloursTablePagingList => (_$coloursTablePagingListComputed ??=
          Computed<List<ColourInfoStore>>(() => super.coloursTablePagingList, name: '_ActorRoomsViewPageStore.coloursTablePagingList'))
      .value;
  Computed<int> _$furnituresTableItemsRangeStartComputed;

  @override
  int get furnituresTableItemsRangeStart => (_$furnituresTableItemsRangeStartComputed ??=
          Computed<int>(() => super.furnituresTableItemsRangeStart, name: '_ActorRoomsViewPageStore.furnituresTableItemsRangeStart'))
      .value;
  Computed<int> _$furnituresTableItemsRangeEndComputed;

  @override
  int get furnituresTableItemsRangeEnd => (_$furnituresTableItemsRangeEndComputed ??=
          Computed<int>(() => super.furnituresTableItemsRangeEnd, name: '_ActorRoomsViewPageStore.furnituresTableItemsRangeEnd'))
      .value;
  Computed<bool> _$furnituresTablePreviousEnableComputed;

  @override
  bool get furnituresTablePreviousEnable => (_$furnituresTablePreviousEnableComputed ??=
          Computed<bool>(() => super.furnituresTablePreviousEnable, name: '_ActorRoomsViewPageStore.furnituresTablePreviousEnable'))
      .value;
  Computed<bool> _$furnituresTableNextEnableComputed;

  @override
  bool get furnituresTableNextEnable => (_$furnituresTableNextEnableComputed ??=
          Computed<bool>(() => super.furnituresTableNextEnable, name: '_ActorRoomsViewPageStore.furnituresTableNextEnable'))
      .value;
  Computed<List<FurnitureInfoStore>> _$furnituresTablePagingListComputed;

  @override
  List<FurnitureInfoStore> get furnituresTablePagingList => (_$furnituresTablePagingListComputed ??=
          Computed<List<FurnitureInfoStore>>(() => super.furnituresTablePagingList, name: '_ActorRoomsViewPageStore.furnituresTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorRoomsViewPageStore.errorMessage');

  @override
  String get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  final _$targetStoreAtom = Atom(name: '_ActorRoomsViewPageStore.targetStore');

  @override
  RoomInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(RoomInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$coloursQueryLimitAtom = Atom(name: '_ActorRoomsViewPageStore.coloursQueryLimit');

  @override
  int get coloursQueryLimit {
    _$coloursQueryLimitAtom.reportRead();
    return super.coloursQueryLimit;
  }

  @override
  set coloursQueryLimit(int value) {
    _$coloursQueryLimitAtom.reportWrite(value, super.coloursQueryLimit, () {
      super.coloursQueryLimit = value;
    });
  }

  final _$coloursTablePageNumberAtom = Atom(name: '_ActorRoomsViewPageStore.coloursTablePageNumber');

  @override
  int get coloursTablePageNumber {
    _$coloursTablePageNumberAtom.reportRead();
    return super.coloursTablePageNumber;
  }

  @override
  set coloursTablePageNumber(int value) {
    _$coloursTablePageNumberAtom.reportWrite(value, super.coloursTablePageNumber, () {
      super.coloursTablePageNumber = value;
    });
  }

  final _$furnituresQueryLimitAtom = Atom(name: '_ActorRoomsViewPageStore.furnituresQueryLimit');

  @override
  int get furnituresQueryLimit {
    _$furnituresQueryLimitAtom.reportRead();
    return super.furnituresQueryLimit;
  }

  @override
  set furnituresQueryLimit(int value) {
    _$furnituresQueryLimitAtom.reportWrite(value, super.furnituresQueryLimit, () {
      super.furnituresQueryLimit = value;
    });
  }

  final _$furnituresTablePageNumberAtom = Atom(name: '_ActorRoomsViewPageStore.furnituresTablePageNumber');

  @override
  int get furnituresTablePageNumber {
    _$furnituresTablePageNumberAtom.reportRead();
    return super.furnituresTablePageNumber;
  }

  @override
  set furnituresTablePageNumber(int value) {
    _$furnituresTablePageNumberAtom.reportWrite(value, super.furnituresTablePageNumber, () {
      super.furnituresTablePageNumber = value;
    });
  }

  final _$roomInfoBackDoorStoreFutureAtom = Atom(name: '_ActorRoomsViewPageStore.roomInfoBackDoorStoreFuture');

  @override
  ObservableFuture<dynamic> get roomInfoBackDoorStoreFuture {
    _$roomInfoBackDoorStoreFutureAtom.reportRead();
    return super.roomInfoBackDoorStoreFuture;
  }

  @override
  set roomInfoBackDoorStoreFuture(ObservableFuture<dynamic> value) {
    _$roomInfoBackDoorStoreFutureAtom.reportWrite(value, super.roomInfoBackDoorStoreFuture, () {
      super.roomInfoBackDoorStoreFuture = value;
    });
  }

  final _$coloursSortColumnIndexAtom = Atom(name: '_ActorRoomsViewPageStore.coloursSortColumnIndex');

  @override
  int get coloursSortColumnIndex {
    _$coloursSortColumnIndexAtom.reportRead();
    return super.coloursSortColumnIndex;
  }

  @override
  set coloursSortColumnIndex(int value) {
    _$coloursSortColumnIndexAtom.reportWrite(value, super.coloursSortColumnIndex, () {
      super.coloursSortColumnIndex = value;
    });
  }

  final _$coloursSortColumnNameAtom = Atom(name: '_ActorRoomsViewPageStore.coloursSortColumnName');

  @override
  String get coloursSortColumnName {
    _$coloursSortColumnNameAtom.reportRead();
    return super.coloursSortColumnName;
  }

  @override
  set coloursSortColumnName(String value) {
    _$coloursSortColumnNameAtom.reportWrite(value, super.coloursSortColumnName, () {
      super.coloursSortColumnName = value;
    });
  }

  final _$coloursSortAscAtom = Atom(name: '_ActorRoomsViewPageStore.coloursSortAsc');

  @override
  bool get coloursSortAsc {
    _$coloursSortAscAtom.reportRead();
    return super.coloursSortAsc;
  }

  @override
  set coloursSortAsc(bool value) {
    _$coloursSortAscAtom.reportWrite(value, super.coloursSortAsc, () {
      super.coloursSortAsc = value;
    });
  }

  final _$coloursSortCompareAtom = Atom(name: '_ActorRoomsViewPageStore.coloursSortCompare');

  @override
  Comparator<dynamic> get coloursSortCompare {
    _$coloursSortCompareAtom.reportRead();
    return super.coloursSortCompare;
  }

  @override
  set coloursSortCompare(Comparator<dynamic> value) {
    _$coloursSortCompareAtom.reportWrite(value, super.coloursSortCompare, () {
      super.coloursSortCompare = value;
    });
  }

  final _$roomInfoColoursStoreFutureAtom = Atom(name: '_ActorRoomsViewPageStore.roomInfoColoursStoreFuture');

  @override
  ObservableFuture<dynamic> get roomInfoColoursStoreFuture {
    _$roomInfoColoursStoreFutureAtom.reportRead();
    return super.roomInfoColoursStoreFuture;
  }

  @override
  set roomInfoColoursStoreFuture(ObservableFuture<dynamic> value) {
    _$roomInfoColoursStoreFutureAtom.reportWrite(value, super.roomInfoColoursStoreFuture, () {
      super.roomInfoColoursStoreFuture = value;
    });
  }

  final _$roomInfoFrontDoorStoreFutureAtom = Atom(name: '_ActorRoomsViewPageStore.roomInfoFrontDoorStoreFuture');

  @override
  ObservableFuture<dynamic> get roomInfoFrontDoorStoreFuture {
    _$roomInfoFrontDoorStoreFutureAtom.reportRead();
    return super.roomInfoFrontDoorStoreFuture;
  }

  @override
  set roomInfoFrontDoorStoreFuture(ObservableFuture<dynamic> value) {
    _$roomInfoFrontDoorStoreFutureAtom.reportWrite(value, super.roomInfoFrontDoorStoreFuture, () {
      super.roomInfoFrontDoorStoreFuture = value;
    });
  }

  final _$furnituresSortColumnIndexAtom = Atom(name: '_ActorRoomsViewPageStore.furnituresSortColumnIndex');

  @override
  int get furnituresSortColumnIndex {
    _$furnituresSortColumnIndexAtom.reportRead();
    return super.furnituresSortColumnIndex;
  }

  @override
  set furnituresSortColumnIndex(int value) {
    _$furnituresSortColumnIndexAtom.reportWrite(value, super.furnituresSortColumnIndex, () {
      super.furnituresSortColumnIndex = value;
    });
  }

  final _$furnituresSortColumnNameAtom = Atom(name: '_ActorRoomsViewPageStore.furnituresSortColumnName');

  @override
  String get furnituresSortColumnName {
    _$furnituresSortColumnNameAtom.reportRead();
    return super.furnituresSortColumnName;
  }

  @override
  set furnituresSortColumnName(String value) {
    _$furnituresSortColumnNameAtom.reportWrite(value, super.furnituresSortColumnName, () {
      super.furnituresSortColumnName = value;
    });
  }

  final _$furnituresSortAscAtom = Atom(name: '_ActorRoomsViewPageStore.furnituresSortAsc');

  @override
  bool get furnituresSortAsc {
    _$furnituresSortAscAtom.reportRead();
    return super.furnituresSortAsc;
  }

  @override
  set furnituresSortAsc(bool value) {
    _$furnituresSortAscAtom.reportWrite(value, super.furnituresSortAsc, () {
      super.furnituresSortAsc = value;
    });
  }

  final _$furnituresSortCompareAtom = Atom(name: '_ActorRoomsViewPageStore.furnituresSortCompare');

  @override
  Comparator<dynamic> get furnituresSortCompare {
    _$furnituresSortCompareAtom.reportRead();
    return super.furnituresSortCompare;
  }

  @override
  set furnituresSortCompare(Comparator<dynamic> value) {
    _$furnituresSortCompareAtom.reportWrite(value, super.furnituresSortCompare, () {
      super.furnituresSortCompare = value;
    });
  }

  final _$roomInfoFurnituresStoreFutureAtom = Atom(name: '_ActorRoomsViewPageStore.roomInfoFurnituresStoreFuture');

  @override
  ObservableFuture<dynamic> get roomInfoFurnituresStoreFuture {
    _$roomInfoFurnituresStoreFutureAtom.reportRead();
    return super.roomInfoFurnituresStoreFuture;
  }

  @override
  set roomInfoFurnituresStoreFuture(ObservableFuture<dynamic> value) {
    _$roomInfoFurnituresStoreFutureAtom.reportWrite(value, super.roomInfoFurnituresStoreFuture, () {
      super.roomInfoFurnituresStoreFuture = value;
    });
  }

  final _$refreshRoomInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.refreshRoomInfo');

  @override
  Future<void> refreshRoomInfo(RoomInfoStore targetStore) {
    return _$refreshRoomInfoAsyncAction.run(() => super.refreshRoomInfo(targetStore));
  }

  final _$updateRoomInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.updateRoomInfo');

  @override
  Future<void> updateRoomInfo(RoomInfoStore newTargetStore, RoomInfoStore oldTargetStore) {
    return _$updateRoomInfoAsyncAction.run(() => super.updateRoomInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteRoomInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.deleteRoomInfo');

  @override
  Future<void> deleteRoomInfo(RoomInfoStore targetStore) {
    return _$deleteRoomInfoAsyncAction.run(() => super.deleteRoomInfo(targetStore));
  }

  final _$createBackDoorAsyncAction = AsyncAction('_ActorRoomsViewPageStore.createBackDoor');

  @override
  Future<void> createBackDoor(RoomInfoStore ownerStore, DoorInfoStore targetStore) {
    return _$createBackDoorAsyncAction.run(() => super.createBackDoor(ownerStore, targetStore));
  }

  final _$deleteBackDoorDoorInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.deleteBackDoorDoorInfo');

  @override
  Future<void> deleteBackDoorDoorInfo(DoorInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$deleteBackDoorDoorInfoAsyncAction.run(() => super.deleteBackDoorDoorInfo(targetStore, ownerStore));
  }

  final _$updateBackDoorDoorInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.updateBackDoorDoorInfo');

  @override
  Future<void> updateBackDoorDoorInfo(DoorInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$updateBackDoorDoorInfoAsyncAction.run(() => super.updateBackDoorDoorInfo(targetStore, ownerStore));
  }

  final _$createColoursAsyncAction = AsyncAction('_ActorRoomsViewPageStore.createColours');

  @override
  Future<void> createColours(RoomInfoStore ownerStore, ColourInfoStore targetStore) {
    return _$createColoursAsyncAction.run(() => super.createColours(ownerStore, targetStore));
  }

  final _$deleteColoursColourInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.deleteColoursColourInfo');

  @override
  Future<void> deleteColoursColourInfo(ColourInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$deleteColoursColourInfoAsyncAction.run(() => super.deleteColoursColourInfo(targetStore, ownerStore));
  }

  final _$updateColoursColourInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.updateColoursColourInfo');

  @override
  Future<void> updateColoursColourInfo(ColourInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$updateColoursColourInfoAsyncAction.run(() => super.updateColoursColourInfo(targetStore, ownerStore));
  }

  final _$updateFrontDoorDoorInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.updateFrontDoorDoorInfo');

  @override
  Future<void> updateFrontDoorDoorInfo(DoorInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$updateFrontDoorDoorInfoAsyncAction.run(() => super.updateFrontDoorDoorInfo(targetStore, ownerStore));
  }

  final _$createFurnituresAsyncAction = AsyncAction('_ActorRoomsViewPageStore.createFurnitures');

  @override
  Future<void> createFurnitures(RoomInfoStore ownerStore, FurnitureInfoStore targetStore) {
    return _$createFurnituresAsyncAction.run(() => super.createFurnitures(ownerStore, targetStore));
  }

  final _$deleteFurnituresFurnitureInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.deleteFurnituresFurnitureInfo');

  @override
  Future<void> deleteFurnituresFurnitureInfo(FurnitureInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$deleteFurnituresFurnitureInfoAsyncAction.run(() => super.deleteFurnituresFurnitureInfo(targetStore, ownerStore));
  }

  final _$updateFurnituresFurnitureInfoAsyncAction = AsyncAction('_ActorRoomsViewPageStore.updateFurnituresFurnitureInfo');

  @override
  Future<void> updateFurnituresFurnitureInfo(FurnitureInfoStore targetStore, RoomInfoStore ownerStore) {
    return _$updateFurnituresFurnitureInfoAsyncAction.run(() => super.updateFurnituresFurnitureInfo(targetStore, ownerStore));
  }

  final _$_ActorRoomsViewPageStoreActionController = ActionController(name: '_ActorRoomsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void coloursTableNextPage() {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.coloursTableNextPage');
    try {
      return super.coloursTableNextPage();
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void coloursTablePreviousPage() {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.coloursTablePreviousPage');
    try {
      return super.coloursTablePreviousPage();
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void furnituresTableNextPage() {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.furnituresTableNextPage');
    try {
      return super.furnituresTableNextPage();
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void furnituresTablePreviousPage() {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.furnituresTablePreviousPage');
    try {
      return super.furnituresTablePreviousPage();
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void coloursSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, RoomInfoStore store) {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.coloursSetSort');
    try {
      return super.coloursSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void furnituresSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, RoomInfoStore store) {
    final _$actionInfo = _$_ActorRoomsViewPageStoreActionController.startAction(name: '_ActorRoomsViewPageStore.furnituresSetSort');
    try {
      return super.furnituresSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorRoomsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
coloursQueryLimit: ${coloursQueryLimit},
coloursTablePageNumber: ${coloursTablePageNumber},
furnituresQueryLimit: ${furnituresQueryLimit},
furnituresTablePageNumber: ${furnituresTablePageNumber},
roomInfoBackDoorStoreFuture: ${roomInfoBackDoorStoreFuture},
coloursSortColumnIndex: ${coloursSortColumnIndex},
coloursSortColumnName: ${coloursSortColumnName},
coloursSortAsc: ${coloursSortAsc},
coloursSortCompare: ${coloursSortCompare},
roomInfoColoursStoreFuture: ${roomInfoColoursStoreFuture},
roomInfoFrontDoorStoreFuture: ${roomInfoFrontDoorStoreFuture},
furnituresSortColumnIndex: ${furnituresSortColumnIndex},
furnituresSortColumnName: ${furnituresSortColumnName},
furnituresSortAsc: ${furnituresSortAsc},
furnituresSortCompare: ${furnituresSortCompare},
roomInfoFurnituresStoreFuture: ${roomInfoFurnituresStoreFuture},
coloursTableItemsRangeStart: ${coloursTableItemsRangeStart},
coloursTableItemsRangeEnd: ${coloursTableItemsRangeEnd},
coloursTablePreviousEnable: ${coloursTablePreviousEnable},
coloursTableNextEnable: ${coloursTableNextEnable},
coloursTablePagingList: ${coloursTablePagingList},
furnituresTableItemsRangeStart: ${furnituresTableItemsRangeStart},
furnituresTableItemsRangeEnd: ${furnituresTableItemsRangeEnd},
furnituresTablePreviousEnable: ${furnituresTablePreviousEnable},
furnituresTableNextEnable: ${furnituresTableNextEnable},
furnituresTablePagingList: ${furnituresTablePagingList}
    ''';
  }
}
