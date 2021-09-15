// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.managers.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorManagersTablePageStore on _ActorManagersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorManagersTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorManagersTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorManagersTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorManagersTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorManagersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorManagersTablePageStore.targetStore');

  @override
  ManagerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(ManagerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorManagersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorManagersTablePageStore.availableFilterList');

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

  final _$managersQueryLimitAtom = Atom(name: '_ActorManagersTablePageStore.managersQueryLimit');

  @override
  int get managersQueryLimit {
    _$managersQueryLimitAtom.reportRead();
    return super.managersQueryLimit;
  }

  @override
  set managersQueryLimit(int value) {
    _$managersQueryLimitAtom.reportWrite(value, super.managersQueryLimit, () {
      super.managersQueryLimit = value;
    });
  }

  final _$managersStoreListAtom = Atom(name: '_ActorManagersTablePageStore.managersStoreList');

  @override
  List<ManagerStore> get managersStoreList {
    _$managersStoreListAtom.reportRead();
    return super.managersStoreList;
  }

  @override
  set managersStoreList(List<ManagerStore> value) {
    _$managersStoreListAtom.reportWrite(value, super.managersStoreList, () {
      super.managersStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorManagersTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorManagersTablePageStore.nextPageIsEmpty');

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

  final _$managersSortColumnIndexAtom = Atom(name: '_ActorManagersTablePageStore.managersSortColumnIndex');

  @override
  int get managersSortColumnIndex {
    _$managersSortColumnIndexAtom.reportRead();
    return super.managersSortColumnIndex;
  }

  @override
  set managersSortColumnIndex(int value) {
    _$managersSortColumnIndexAtom.reportWrite(value, super.managersSortColumnIndex, () {
      super.managersSortColumnIndex = value;
    });
  }

  final _$managersSortColumnNameAtom = Atom(name: '_ActorManagersTablePageStore.managersSortColumnName');

  @override
  String get managersSortColumnName {
    _$managersSortColumnNameAtom.reportRead();
    return super.managersSortColumnName;
  }

  @override
  set managersSortColumnName(String value) {
    _$managersSortColumnNameAtom.reportWrite(value, super.managersSortColumnName, () {
      super.managersSortColumnName = value;
    });
  }

  final _$managersSortAscAtom = Atom(name: '_ActorManagersTablePageStore.managersSortAsc');

  @override
  bool get managersSortAsc {
    _$managersSortAscAtom.reportRead();
    return super.managersSortAsc;
  }

  @override
  set managersSortAsc(bool value) {
    _$managersSortAscAtom.reportWrite(value, super.managersSortAsc, () {
      super.managersSortAsc = value;
    });
  }

  final _$actorManagersStoreFutureAtom = Atom(name: '_ActorManagersTablePageStore.actorManagersStoreFuture');

  @override
  ObservableFuture<dynamic> get actorManagersStoreFuture {
    _$actorManagersStoreFutureAtom.reportRead();
    return super.actorManagersStoreFuture;
  }

  @override
  set actorManagersStoreFuture(ObservableFuture<dynamic> value) {
    _$actorManagersStoreFutureAtom.reportWrite(value, super.actorManagersStoreFuture, () {
      super.actorManagersStoreFuture = value;
    });
  }

  final _$getManagersAsyncAction = AsyncAction('_ActorManagersTablePageStore.getManagers');

  @override
  Future<List<ManagerStore>> getManagers({int queryLimit, bool isNext}) {
    return _$getManagersAsyncAction.run(() => super.getManagers(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteManagerAsyncAction = AsyncAction('_ActorManagersTablePageStore.deleteManager');

  @override
  Future<void> deleteManager(ManagerStore targetStore) {
    return _$deleteManagerAsyncAction.run(() => super.deleteManager(targetStore));
  }

  final _$_ActorManagersTablePageStoreActionController = ActionController(name: '_ActorManagersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorManagersTablePageStoreActionController.startAction(name: '_ActorManagersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorManagersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorManagersTablePageStoreActionController.startAction(name: '_ActorManagersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorManagersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setManagersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorManagersTablePageStoreActionController.startAction(name: '_ActorManagersTablePageStore.setManagersQueryLimit');
    try {
      return super.setManagersQueryLimit(queryLimit);
    } finally {
      _$_ActorManagersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void managersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorManagersTablePageStoreActionController.startAction(name: '_ActorManagersTablePageStore.managersSetSort');
    try {
      return super.managersSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorManagersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
managersQueryLimit: ${managersQueryLimit},
managersStoreList: ${managersStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
managersSortColumnIndex: ${managersSortColumnIndex},
managersSortColumnName: ${managersSortColumnName},
managersSortAsc: ${managersSortAsc},
actorManagersStoreFuture: ${actorManagersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
