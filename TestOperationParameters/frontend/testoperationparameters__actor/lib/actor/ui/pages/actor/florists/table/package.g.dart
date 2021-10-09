// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.florists.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorFloristsTablePageStore on _ActorFloristsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorFloristsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorFloristsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorFloristsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorFloristsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorFloristsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorFloristsTablePageStore.targetStore');

  @override
  FloristInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FloristInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorFloristsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorFloristsTablePageStore.availableFilterList');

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

  final _$floristsQueryLimitAtom = Atom(name: '_ActorFloristsTablePageStore.floristsQueryLimit');

  @override
  int get floristsQueryLimit {
    _$floristsQueryLimitAtom.reportRead();
    return super.floristsQueryLimit;
  }

  @override
  set floristsQueryLimit(int value) {
    _$floristsQueryLimitAtom.reportWrite(value, super.floristsQueryLimit, () {
      super.floristsQueryLimit = value;
    });
  }

  final _$floristsStoreListAtom = Atom(name: '_ActorFloristsTablePageStore.floristsStoreList');

  @override
  List<FloristInfoStore> get floristsStoreList {
    _$floristsStoreListAtom.reportRead();
    return super.floristsStoreList;
  }

  @override
  set floristsStoreList(List<FloristInfoStore> value) {
    _$floristsStoreListAtom.reportWrite(value, super.floristsStoreList, () {
      super.floristsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorFloristsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorFloristsTablePageStore.nextPageIsEmpty');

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

  final _$floristsSortColumnIndexAtom = Atom(name: '_ActorFloristsTablePageStore.floristsSortColumnIndex');

  @override
  int get floristsSortColumnIndex {
    _$floristsSortColumnIndexAtom.reportRead();
    return super.floristsSortColumnIndex;
  }

  @override
  set floristsSortColumnIndex(int value) {
    _$floristsSortColumnIndexAtom.reportWrite(value, super.floristsSortColumnIndex, () {
      super.floristsSortColumnIndex = value;
    });
  }

  final _$floristsSortColumnNameAtom = Atom(name: '_ActorFloristsTablePageStore.floristsSortColumnName');

  @override
  String get floristsSortColumnName {
    _$floristsSortColumnNameAtom.reportRead();
    return super.floristsSortColumnName;
  }

  @override
  set floristsSortColumnName(String value) {
    _$floristsSortColumnNameAtom.reportWrite(value, super.floristsSortColumnName, () {
      super.floristsSortColumnName = value;
    });
  }

  final _$floristsSortAscAtom = Atom(name: '_ActorFloristsTablePageStore.floristsSortAsc');

  @override
  bool get floristsSortAsc {
    _$floristsSortAscAtom.reportRead();
    return super.floristsSortAsc;
  }

  @override
  set floristsSortAsc(bool value) {
    _$floristsSortAscAtom.reportWrite(value, super.floristsSortAsc, () {
      super.floristsSortAsc = value;
    });
  }

  final _$actorFloristsStoreFutureAtom = Atom(name: '_ActorFloristsTablePageStore.actorFloristsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorFloristsStoreFuture {
    _$actorFloristsStoreFutureAtom.reportRead();
    return super.actorFloristsStoreFuture;
  }

  @override
  set actorFloristsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorFloristsStoreFutureAtom.reportWrite(value, super.actorFloristsStoreFuture, () {
      super.actorFloristsStoreFuture = value;
    });
  }

  final _$createFloristsAsyncAction = AsyncAction('_ActorFloristsTablePageStore.createFlorists');

  @override
  Future<FloristInfoStore> createFlorists(FloristInfoStore targetStore) {
    return _$createFloristsAsyncAction.run(() => super.createFlorists(targetStore));
  }

  final _$getFloristsAsyncAction = AsyncAction('_ActorFloristsTablePageStore.getFlorists');

  @override
  Future<List<FloristInfoStore>> getFlorists({int queryLimit, bool isNext}) {
    return _$getFloristsAsyncAction.run(() => super.getFlorists(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteFloristInfoAsyncAction = AsyncAction('_ActorFloristsTablePageStore.deleteFloristInfo');

  @override
  Future<void> deleteFloristInfo(FloristInfoStore targetStore) {
    return _$deleteFloristInfoAsyncAction.run(() => super.deleteFloristInfo(targetStore));
  }

  final _$updateFloristInfoAsyncAction = AsyncAction('_ActorFloristsTablePageStore.updateFloristInfo');

  @override
  Future<void> updateFloristInfo(FloristInfoStore newTargetStore) {
    return _$updateFloristInfoAsyncAction.run(() => super.updateFloristInfo(newTargetStore));
  }

  final _$_ActorFloristsTablePageStoreActionController = ActionController(name: '_ActorFloristsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorFloristsTablePageStoreActionController.startAction(name: '_ActorFloristsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorFloristsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorFloristsTablePageStoreActionController.startAction(name: '_ActorFloristsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorFloristsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFloristsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorFloristsTablePageStoreActionController.startAction(name: '_ActorFloristsTablePageStore.setFloristsQueryLimit');
    try {
      return super.setFloristsQueryLimit(queryLimit);
    } finally {
      _$_ActorFloristsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void floristsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorFloristsTablePageStoreActionController.startAction(name: '_ActorFloristsTablePageStore.floristsSetSort');
    try {
      return super.floristsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorFloristsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
floristsQueryLimit: ${floristsQueryLimit},
floristsStoreList: ${floristsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
floristsSortColumnIndex: ${floristsSortColumnIndex},
floristsSortColumnName: ${floristsSortColumnName},
floristsSortAsc: ${floristsSortAsc},
actorFloristsStoreFuture: ${actorFloristsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
