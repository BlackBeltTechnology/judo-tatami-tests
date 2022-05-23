// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.testers.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorTestersTablePageStore on _ActorTestersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorTestersTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorTestersTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorTestersTablePageStore.previousButtonEnable')).value;

  final _$targetStoreAtom = Atom(name: '_ActorTestersTablePageStore.targetStore');

  @override
  TesterStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TesterStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorTestersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorTestersTablePageStore.availableFilterList');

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

  final _$testersStoreListAtom = Atom(name: '_ActorTestersTablePageStore.testersStoreList');

  @override
  List<TesterStore> get testersStoreList {
    _$testersStoreListAtom.reportRead();
    return super.testersStoreList;
  }

  @override
  set testersStoreList(List<TesterStore> value) {
    _$testersStoreListAtom.reportWrite(value, super.testersStoreList, () {
      super.testersStoreList = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_ActorTestersTablePageStore.nextButtonEnable');

  @override
  bool get nextButtonEnable {
    _$nextButtonEnableAtom.reportRead();
    return super.nextButtonEnable;
  }

  @override
  set nextButtonEnable(bool value) {
    _$nextButtonEnableAtom.reportWrite(value, super.nextButtonEnable, () {
      super.nextButtonEnable = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorTestersTablePageStore.nextPageCounter');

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

  final _$testersSortColumnIndexAtom = Atom(name: '_ActorTestersTablePageStore.testersSortColumnIndex');

  @override
  int get testersSortColumnIndex {
    _$testersSortColumnIndexAtom.reportRead();
    return super.testersSortColumnIndex;
  }

  @override
  set testersSortColumnIndex(int value) {
    _$testersSortColumnIndexAtom.reportWrite(value, super.testersSortColumnIndex, () {
      super.testersSortColumnIndex = value;
    });
  }

  final _$testersSortColumnNameAtom = Atom(name: '_ActorTestersTablePageStore.testersSortColumnName');

  @override
  String get testersSortColumnName {
    _$testersSortColumnNameAtom.reportRead();
    return super.testersSortColumnName;
  }

  @override
  set testersSortColumnName(String value) {
    _$testersSortColumnNameAtom.reportWrite(value, super.testersSortColumnName, () {
      super.testersSortColumnName = value;
    });
  }

  final _$testersSortAscAtom = Atom(name: '_ActorTestersTablePageStore.testersSortAsc');

  @override
  bool get testersSortAsc {
    _$testersSortAscAtom.reportRead();
    return super.testersSortAsc;
  }

  @override
  set testersSortAsc(bool value) {
    _$testersSortAscAtom.reportWrite(value, super.testersSortAsc, () {
      super.testersSortAsc = value;
    });
  }

  final _$actorTestersStoreFutureAtom = Atom(name: '_ActorTestersTablePageStore.actorTestersStoreFuture');

  @override
  ObservableFuture<dynamic> get actorTestersStoreFuture {
    _$actorTestersStoreFutureAtom.reportRead();
    return super.actorTestersStoreFuture;
  }

  @override
  set actorTestersStoreFuture(ObservableFuture<dynamic> value) {
    _$actorTestersStoreFutureAtom.reportWrite(value, super.actorTestersStoreFuture, () {
      super.actorTestersStoreFuture = value;
    });
  }

  final _$getTestersAsyncAction = AsyncAction('_ActorTestersTablePageStore.getTesters');

  @override
  Future<List<TesterStore>> getTesters({int queryLimit, bool isNext}) {
    return _$getTestersAsyncAction.run(() => super.getTesters(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteTesterAsyncAction = AsyncAction('_ActorTestersTablePageStore.deleteTester');

  @override
  Future<void> deleteTester(TesterStore targetStore) {
    return _$deleteTesterAsyncAction.run(() => super.deleteTester(targetStore));
  }

  final _$updateTesterAsyncAction = AsyncAction('_ActorTestersTablePageStore.updateTester');

  @override
  Future<void> updateTester(TesterStore newTargetStore) {
    return _$updateTesterAsyncAction.run(() => super.updateTester(newTargetStore));
  }

  final _$downloadFileAsyncAction = AsyncAction('_ActorTestersTablePageStore.downloadFile');

  @override
  Future<void> downloadFile(String downloadToken) {
    return _$downloadFileAsyncAction.run(() => super.downloadFile(downloadToken));
  }

  final _$parameterizedQueryTestTesterTestOpAsyncAction = AsyncAction('_ActorTestersTablePageStore.parameterizedQueryTestTesterTestOp');

  @override
  Future<QueryResultStore> parameterizedQueryTestTesterTestOp(TesterStore ownerStore) {
    return _$parameterizedQueryTestTesterTestOpAsyncAction.run(() => super.parameterizedQueryTestTesterTestOp(ownerStore));
  }

  final _$_ActorTestersTablePageStoreActionController = ActionController(name: '_ActorTestersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorTestersTablePageStoreActionController.startAction(name: '_ActorTestersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorTestersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorTestersTablePageStoreActionController.startAction(name: '_ActorTestersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorTestersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void testersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorTestersTablePageStoreActionController.startAction(name: '_ActorTestersTablePageStore.testersSetSort');
    try {
      return super.testersSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorTestersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
testersStoreList: ${testersStoreList},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
testersSortColumnIndex: ${testersSortColumnIndex},
testersSortColumnName: ${testersSortColumnName},
testersSortAsc: ${testersSortAsc},
actorTestersStoreFuture: ${actorTestersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
