// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.windows.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorWindowsTablePageStore on _ActorWindowsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorWindowsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorWindowsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorWindowsTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorWindowsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorWindowsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorWindowsTablePageStore.targetStore');

  @override
  WindowStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(WindowStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorWindowsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorWindowsTablePageStore.availableFilterList');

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

  final _$windowsQueryLimitAtom = Atom(name: '_ActorWindowsTablePageStore.windowsQueryLimit');

  @override
  int get windowsQueryLimit {
    _$windowsQueryLimitAtom.reportRead();
    return super.windowsQueryLimit;
  }

  @override
  set windowsQueryLimit(int value) {
    _$windowsQueryLimitAtom.reportWrite(value, super.windowsQueryLimit, () {
      super.windowsQueryLimit = value;
    });
  }

  final _$windowsStoreListAtom = Atom(name: '_ActorWindowsTablePageStore.windowsStoreList');

  @override
  List<WindowStore> get windowsStoreList {
    _$windowsStoreListAtom.reportRead();
    return super.windowsStoreList;
  }

  @override
  set windowsStoreList(List<WindowStore> value) {
    _$windowsStoreListAtom.reportWrite(value, super.windowsStoreList, () {
      super.windowsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorWindowsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorWindowsTablePageStore.nextPageIsEmpty');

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

  final _$windowsSortColumnIndexAtom = Atom(name: '_ActorWindowsTablePageStore.windowsSortColumnIndex');

  @override
  int get windowsSortColumnIndex {
    _$windowsSortColumnIndexAtom.reportRead();
    return super.windowsSortColumnIndex;
  }

  @override
  set windowsSortColumnIndex(int value) {
    _$windowsSortColumnIndexAtom.reportWrite(value, super.windowsSortColumnIndex, () {
      super.windowsSortColumnIndex = value;
    });
  }

  final _$windowsSortColumnNameAtom = Atom(name: '_ActorWindowsTablePageStore.windowsSortColumnName');

  @override
  String get windowsSortColumnName {
    _$windowsSortColumnNameAtom.reportRead();
    return super.windowsSortColumnName;
  }

  @override
  set windowsSortColumnName(String value) {
    _$windowsSortColumnNameAtom.reportWrite(value, super.windowsSortColumnName, () {
      super.windowsSortColumnName = value;
    });
  }

  final _$windowsSortAscAtom = Atom(name: '_ActorWindowsTablePageStore.windowsSortAsc');

  @override
  bool get windowsSortAsc {
    _$windowsSortAscAtom.reportRead();
    return super.windowsSortAsc;
  }

  @override
  set windowsSortAsc(bool value) {
    _$windowsSortAscAtom.reportWrite(value, super.windowsSortAsc, () {
      super.windowsSortAsc = value;
    });
  }

  final _$actorWindowsStoreFutureAtom = Atom(name: '_ActorWindowsTablePageStore.actorWindowsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorWindowsStoreFuture {
    _$actorWindowsStoreFutureAtom.reportRead();
    return super.actorWindowsStoreFuture;
  }

  @override
  set actorWindowsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorWindowsStoreFutureAtom.reportWrite(value, super.actorWindowsStoreFuture, () {
      super.actorWindowsStoreFuture = value;
    });
  }

  final _$createWindowsAsyncAction = AsyncAction('_ActorWindowsTablePageStore.createWindows');

  @override
  Future<WindowStore> createWindows(WindowStore targetStore) {
    return _$createWindowsAsyncAction.run(() => super.createWindows(targetStore));
  }

  final _$getWindowsAsyncAction = AsyncAction('_ActorWindowsTablePageStore.getWindows');

  @override
  Future<List<WindowStore>> getWindows({int queryLimit, bool isNext}) {
    return _$getWindowsAsyncAction.run(() => super.getWindows(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteWindowAsyncAction = AsyncAction('_ActorWindowsTablePageStore.deleteWindow');

  @override
  Future<void> deleteWindow(WindowStore targetStore) {
    return _$deleteWindowAsyncAction.run(() => super.deleteWindow(targetStore));
  }

  final _$updateWindowAsyncAction = AsyncAction('_ActorWindowsTablePageStore.updateWindow');

  @override
  Future<void> updateWindow(WindowStore newTargetStore) {
    return _$updateWindowAsyncAction.run(() => super.updateWindow(newTargetStore));
  }

  final _$_ActorWindowsTablePageStoreActionController = ActionController(name: '_ActorWindowsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorWindowsTablePageStoreActionController.startAction(name: '_ActorWindowsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorWindowsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorWindowsTablePageStoreActionController.startAction(name: '_ActorWindowsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorWindowsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setWindowsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorWindowsTablePageStoreActionController.startAction(name: '_ActorWindowsTablePageStore.setWindowsQueryLimit');
    try {
      return super.setWindowsQueryLimit(queryLimit);
    } finally {
      _$_ActorWindowsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void windowsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorWindowsTablePageStoreActionController.startAction(name: '_ActorWindowsTablePageStore.windowsSetSort');
    try {
      return super.windowsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorWindowsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
windowsQueryLimit: ${windowsQueryLimit},
windowsStoreList: ${windowsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
windowsSortColumnIndex: ${windowsSortColumnIndex},
windowsSortColumnName: ${windowsSortColumnName},
windowsSortAsc: ${windowsSortAsc},
actorWindowsStoreFuture: ${actorWindowsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
