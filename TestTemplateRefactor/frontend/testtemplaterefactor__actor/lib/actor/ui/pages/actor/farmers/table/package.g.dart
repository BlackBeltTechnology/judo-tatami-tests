// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.farmers.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorFarmersTablePageStore on _ActorFarmersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorFarmersTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorFarmersTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorFarmersTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorFarmersTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorFarmersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorFarmersTablePageStore.targetStore');

  @override
  FarmerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FarmerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorFarmersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorFarmersTablePageStore.availableFilterList');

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

  final _$farmersQueryLimitAtom = Atom(name: '_ActorFarmersTablePageStore.farmersQueryLimit');

  @override
  int get farmersQueryLimit {
    _$farmersQueryLimitAtom.reportRead();
    return super.farmersQueryLimit;
  }

  @override
  set farmersQueryLimit(int value) {
    _$farmersQueryLimitAtom.reportWrite(value, super.farmersQueryLimit, () {
      super.farmersQueryLimit = value;
    });
  }

  final _$farmersStoreListAtom = Atom(name: '_ActorFarmersTablePageStore.farmersStoreList');

  @override
  List<FarmerStore> get farmersStoreList {
    _$farmersStoreListAtom.reportRead();
    return super.farmersStoreList;
  }

  @override
  set farmersStoreList(List<FarmerStore> value) {
    _$farmersStoreListAtom.reportWrite(value, super.farmersStoreList, () {
      super.farmersStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorFarmersTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorFarmersTablePageStore.nextPageIsEmpty');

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

  final _$farmersSortColumnIndexAtom = Atom(name: '_ActorFarmersTablePageStore.farmersSortColumnIndex');

  @override
  int get farmersSortColumnIndex {
    _$farmersSortColumnIndexAtom.reportRead();
    return super.farmersSortColumnIndex;
  }

  @override
  set farmersSortColumnIndex(int value) {
    _$farmersSortColumnIndexAtom.reportWrite(value, super.farmersSortColumnIndex, () {
      super.farmersSortColumnIndex = value;
    });
  }

  final _$farmersSortColumnNameAtom = Atom(name: '_ActorFarmersTablePageStore.farmersSortColumnName');

  @override
  String get farmersSortColumnName {
    _$farmersSortColumnNameAtom.reportRead();
    return super.farmersSortColumnName;
  }

  @override
  set farmersSortColumnName(String value) {
    _$farmersSortColumnNameAtom.reportWrite(value, super.farmersSortColumnName, () {
      super.farmersSortColumnName = value;
    });
  }

  final _$farmersSortAscAtom = Atom(name: '_ActorFarmersTablePageStore.farmersSortAsc');

  @override
  bool get farmersSortAsc {
    _$farmersSortAscAtom.reportRead();
    return super.farmersSortAsc;
  }

  @override
  set farmersSortAsc(bool value) {
    _$farmersSortAscAtom.reportWrite(value, super.farmersSortAsc, () {
      super.farmersSortAsc = value;
    });
  }

  final _$actorFarmersStoreFutureAtom = Atom(name: '_ActorFarmersTablePageStore.actorFarmersStoreFuture');

  @override
  ObservableFuture<dynamic> get actorFarmersStoreFuture {
    _$actorFarmersStoreFutureAtom.reportRead();
    return super.actorFarmersStoreFuture;
  }

  @override
  set actorFarmersStoreFuture(ObservableFuture<dynamic> value) {
    _$actorFarmersStoreFutureAtom.reportWrite(value, super.actorFarmersStoreFuture, () {
      super.actorFarmersStoreFuture = value;
    });
  }

  final _$createFarmersAsyncAction = AsyncAction('_ActorFarmersTablePageStore.createFarmers');

  @override
  Future<FarmerStore> createFarmers(FarmerStore targetStore) {
    return _$createFarmersAsyncAction.run(() => super.createFarmers(targetStore));
  }

  final _$getFarmersAsyncAction = AsyncAction('_ActorFarmersTablePageStore.getFarmers');

  @override
  Future<List<FarmerStore>> getFarmers({int queryLimit, bool isNext}) {
    return _$getFarmersAsyncAction.run(() => super.getFarmers(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteFarmerAsyncAction = AsyncAction('_ActorFarmersTablePageStore.deleteFarmer');

  @override
  Future<void> deleteFarmer(FarmerStore targetStore) {
    return _$deleteFarmerAsyncAction.run(() => super.deleteFarmer(targetStore));
  }

  final _$updateFarmerAsyncAction = AsyncAction('_ActorFarmersTablePageStore.updateFarmer');

  @override
  Future<void> updateFarmer(FarmerStore newTargetStore) {
    return _$updateFarmerAsyncAction.run(() => super.updateFarmer(newTargetStore));
  }

  final _$_ActorFarmersTablePageStoreActionController = ActionController(name: '_ActorFarmersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorFarmersTablePageStoreActionController.startAction(name: '_ActorFarmersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorFarmersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorFarmersTablePageStoreActionController.startAction(name: '_ActorFarmersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorFarmersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFarmersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorFarmersTablePageStoreActionController.startAction(name: '_ActorFarmersTablePageStore.setFarmersQueryLimit');
    try {
      return super.setFarmersQueryLimit(queryLimit);
    } finally {
      _$_ActorFarmersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void farmersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorFarmersTablePageStoreActionController.startAction(name: '_ActorFarmersTablePageStore.farmersSetSort');
    try {
      return super.farmersSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorFarmersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
farmersQueryLimit: ${farmersQueryLimit},
farmersStoreList: ${farmersStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
farmersSortColumnIndex: ${farmersSortColumnIndex},
farmersSortColumnName: ${farmersSortColumnName},
farmersSortAsc: ${farmersSortAsc},
actorFarmersStoreFuture: ${actorFarmersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
