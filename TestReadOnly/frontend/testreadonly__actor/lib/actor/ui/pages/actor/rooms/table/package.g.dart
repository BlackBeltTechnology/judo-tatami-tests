// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.rooms.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorRoomsTablePageStore on _ActorRoomsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorRoomsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorRoomsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorRoomsTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorRoomsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorRoomsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorRoomsTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_ActorRoomsTablePageStore.pageMaxCol');

  @override
  int get pageMaxCol {
    _$pageMaxColAtom.reportRead();
    return super.pageMaxCol;
  }

  @override
  set pageMaxCol(int value) {
    _$pageMaxColAtom.reportWrite(value, super.pageMaxCol, () {
      super.pageMaxCol = value;
    });
  }

  final _$availableFilterListAtom = Atom(name: '_ActorRoomsTablePageStore.availableFilterList');

  @override
  ObservableList<FilterStore> get availableFilterList {
    _$availableFilterListAtom.reportRead();
    return super.availableFilterList;
  }

  @override
  set availableFilterList(ObservableList<FilterStore> value) {
    _$availableFilterListAtom.reportWrite(value, super.availableFilterList, () {
      super.availableFilterList = value;
    });
  }

  final _$roomsQueryLimitAtom = Atom(name: '_ActorRoomsTablePageStore.roomsQueryLimit');

  @override
  int get roomsQueryLimit {
    _$roomsQueryLimitAtom.reportRead();
    return super.roomsQueryLimit;
  }

  @override
  set roomsQueryLimit(int value) {
    _$roomsQueryLimitAtom.reportWrite(value, super.roomsQueryLimit, () {
      super.roomsQueryLimit = value;
    });
  }

  final _$roomsStoreListAtom = Atom(name: '_ActorRoomsTablePageStore.roomsStoreList');

  @override
  List<RoomInfoStore> get roomsStoreList {
    _$roomsStoreListAtom.reportRead();
    return super.roomsStoreList;
  }

  @override
  set roomsStoreList(List<RoomInfoStore> value) {
    _$roomsStoreListAtom.reportWrite(value, super.roomsStoreList, () {
      super.roomsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorRoomsTablePageStore.nextPageCounter');

  @override
  int get nextPageCounter {
    _$nextPageCounterAtom.reportRead();
    return super.nextPageCounter;
  }

  @override
  set nextPageCounter(int value) {
    _$nextPageCounterAtom.reportWrite(value, super.nextPageCounter, () {
      super.nextPageCounter = value;
    });
  }

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorRoomsTablePageStore.nextPageIsEmpty');

  @override
  bool get nextPageIsEmpty {
    _$nextPageIsEmptyAtom.reportRead();
    return super.nextPageIsEmpty;
  }

  @override
  set nextPageIsEmpty(bool value) {
    _$nextPageIsEmptyAtom.reportWrite(value, super.nextPageIsEmpty, () {
      super.nextPageIsEmpty = value;
    });
  }

  final _$roomsSortColumnIndexAtom = Atom(name: '_ActorRoomsTablePageStore.roomsSortColumnIndex');

  @override
  int get roomsSortColumnIndex {
    _$roomsSortColumnIndexAtom.reportRead();
    return super.roomsSortColumnIndex;
  }

  @override
  set roomsSortColumnIndex(int value) {
    _$roomsSortColumnIndexAtom.reportWrite(value, super.roomsSortColumnIndex, () {
      super.roomsSortColumnIndex = value;
    });
  }

  final _$roomsSortColumnNameAtom = Atom(name: '_ActorRoomsTablePageStore.roomsSortColumnName');

  @override
  String get roomsSortColumnName {
    _$roomsSortColumnNameAtom.reportRead();
    return super.roomsSortColumnName;
  }

  @override
  set roomsSortColumnName(String value) {
    _$roomsSortColumnNameAtom.reportWrite(value, super.roomsSortColumnName, () {
      super.roomsSortColumnName = value;
    });
  }

  final _$roomsSortAscAtom = Atom(name: '_ActorRoomsTablePageStore.roomsSortAsc');

  @override
  bool get roomsSortAsc {
    _$roomsSortAscAtom.reportRead();
    return super.roomsSortAsc;
  }

  @override
  set roomsSortAsc(bool value) {
    _$roomsSortAscAtom.reportWrite(value, super.roomsSortAsc, () {
      super.roomsSortAsc = value;
    });
  }

  final _$actorRoomsStoreFutureAtom = Atom(name: '_ActorRoomsTablePageStore.actorRoomsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorRoomsStoreFuture {
    _$actorRoomsStoreFutureAtom.reportRead();
    return super.actorRoomsStoreFuture;
  }

  @override
  set actorRoomsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorRoomsStoreFutureAtom.reportWrite(value, super.actorRoomsStoreFuture, () {
      super.actorRoomsStoreFuture = value;
    });
  }

  final _$createRoomsAsyncAction = AsyncAction('_ActorRoomsTablePageStore.createRooms');

  @override
  Future<RoomInfoStore> createRooms(RoomInfoStore targetStore) {
    return _$createRoomsAsyncAction.run(() => super.createRooms(targetStore));
  }

  final _$getRoomsAsyncAction = AsyncAction('_ActorRoomsTablePageStore.getRooms');

  @override
  Future<List<RoomInfoStore>> getRooms({int queryLimit, bool isNext}) {
    return _$getRoomsAsyncAction.run(() => super.getRooms(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteRoomInfoAsyncAction = AsyncAction('_ActorRoomsTablePageStore.deleteRoomInfo');

  @override
  Future<void> deleteRoomInfo(RoomInfoStore targetStore) {
    return _$deleteRoomInfoAsyncAction.run(() => super.deleteRoomInfo(targetStore));
  }

  final _$updateRoomInfoAsyncAction = AsyncAction('_ActorRoomsTablePageStore.updateRoomInfo');

  @override
  Future<void> updateRoomInfo(RoomInfoStore newTargetStore) {
    return _$updateRoomInfoAsyncAction.run(() => super.updateRoomInfo(newTargetStore));
  }

  final _$_ActorRoomsTablePageStoreActionController = ActionController(name: '_ActorRoomsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorRoomsTablePageStoreActionController.startAction(name: '_ActorRoomsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorRoomsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorRoomsTablePageStoreActionController.startAction(name: '_ActorRoomsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorRoomsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRoomsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorRoomsTablePageStoreActionController.startAction(name: '_ActorRoomsTablePageStore.setRoomsQueryLimit');
    try {
      return super.setRoomsQueryLimit(queryLimit);
    } finally {
      _$_ActorRoomsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void roomsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorRoomsTablePageStoreActionController.startAction(name: '_ActorRoomsTablePageStore.roomsSetSort');
    try {
      return super.roomsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorRoomsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
roomsQueryLimit: ${roomsQueryLimit},
roomsStoreList: ${roomsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
roomsSortColumnIndex: ${roomsSortColumnIndex},
roomsSortColumnName: ${roomsSortColumnName},
roomsSortAsc: ${roomsSortAsc},
actorRoomsStoreFuture: ${actorRoomsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
