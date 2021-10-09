// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.owners.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorOwnersTablePageStore on _ActorOwnersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorOwnersTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorOwnersTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorOwnersTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorOwnersTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorOwnersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorOwnersTablePageStore.targetStore');

  @override
  OwnerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(OwnerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorOwnersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorOwnersTablePageStore.availableFilterList');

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

  final _$ownersQueryLimitAtom = Atom(name: '_ActorOwnersTablePageStore.ownersQueryLimit');

  @override
  int get ownersQueryLimit {
    _$ownersQueryLimitAtom.reportRead();
    return super.ownersQueryLimit;
  }

  @override
  set ownersQueryLimit(int value) {
    _$ownersQueryLimitAtom.reportWrite(value, super.ownersQueryLimit, () {
      super.ownersQueryLimit = value;
    });
  }

  final _$ownersStoreListAtom = Atom(name: '_ActorOwnersTablePageStore.ownersStoreList');

  @override
  List<OwnerInfoStore> get ownersStoreList {
    _$ownersStoreListAtom.reportRead();
    return super.ownersStoreList;
  }

  @override
  set ownersStoreList(List<OwnerInfoStore> value) {
    _$ownersStoreListAtom.reportWrite(value, super.ownersStoreList, () {
      super.ownersStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorOwnersTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorOwnersTablePageStore.nextPageIsEmpty');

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

  final _$ownersSortColumnIndexAtom = Atom(name: '_ActorOwnersTablePageStore.ownersSortColumnIndex');

  @override
  int get ownersSortColumnIndex {
    _$ownersSortColumnIndexAtom.reportRead();
    return super.ownersSortColumnIndex;
  }

  @override
  set ownersSortColumnIndex(int value) {
    _$ownersSortColumnIndexAtom.reportWrite(value, super.ownersSortColumnIndex, () {
      super.ownersSortColumnIndex = value;
    });
  }

  final _$ownersSortColumnNameAtom = Atom(name: '_ActorOwnersTablePageStore.ownersSortColumnName');

  @override
  String get ownersSortColumnName {
    _$ownersSortColumnNameAtom.reportRead();
    return super.ownersSortColumnName;
  }

  @override
  set ownersSortColumnName(String value) {
    _$ownersSortColumnNameAtom.reportWrite(value, super.ownersSortColumnName, () {
      super.ownersSortColumnName = value;
    });
  }

  final _$ownersSortAscAtom = Atom(name: '_ActorOwnersTablePageStore.ownersSortAsc');

  @override
  bool get ownersSortAsc {
    _$ownersSortAscAtom.reportRead();
    return super.ownersSortAsc;
  }

  @override
  set ownersSortAsc(bool value) {
    _$ownersSortAscAtom.reportWrite(value, super.ownersSortAsc, () {
      super.ownersSortAsc = value;
    });
  }

  final _$actorOwnersStoreFutureAtom = Atom(name: '_ActorOwnersTablePageStore.actorOwnersStoreFuture');

  @override
  ObservableFuture<dynamic> get actorOwnersStoreFuture {
    _$actorOwnersStoreFutureAtom.reportRead();
    return super.actorOwnersStoreFuture;
  }

  @override
  set actorOwnersStoreFuture(ObservableFuture<dynamic> value) {
    _$actorOwnersStoreFutureAtom.reportWrite(value, super.actorOwnersStoreFuture, () {
      super.actorOwnersStoreFuture = value;
    });
  }

  final _$createOwnersAsyncAction = AsyncAction('_ActorOwnersTablePageStore.createOwners');

  @override
  Future<OwnerInfoStore> createOwners(OwnerInfoStore targetStore) {
    return _$createOwnersAsyncAction.run(() => super.createOwners(targetStore));
  }

  final _$getOwnersAsyncAction = AsyncAction('_ActorOwnersTablePageStore.getOwners');

  @override
  Future<List<OwnerInfoStore>> getOwners({int queryLimit, bool isNext}) {
    return _$getOwnersAsyncAction.run(() => super.getOwners(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteOwnerInfoAsyncAction = AsyncAction('_ActorOwnersTablePageStore.deleteOwnerInfo');

  @override
  Future<void> deleteOwnerInfo(OwnerInfoStore targetStore) {
    return _$deleteOwnerInfoAsyncAction.run(() => super.deleteOwnerInfo(targetStore));
  }

  final _$updateOwnerInfoAsyncAction = AsyncAction('_ActorOwnersTablePageStore.updateOwnerInfo');

  @override
  Future<void> updateOwnerInfo(OwnerInfoStore newTargetStore) {
    return _$updateOwnerInfoAsyncAction.run(() => super.updateOwnerInfo(newTargetStore));
  }

  final _$_ActorOwnersTablePageStoreActionController = ActionController(name: '_ActorOwnersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorOwnersTablePageStoreActionController.startAction(name: '_ActorOwnersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorOwnersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorOwnersTablePageStoreActionController.startAction(name: '_ActorOwnersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorOwnersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOwnersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorOwnersTablePageStoreActionController.startAction(name: '_ActorOwnersTablePageStore.setOwnersQueryLimit');
    try {
      return super.setOwnersQueryLimit(queryLimit);
    } finally {
      _$_ActorOwnersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void ownersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorOwnersTablePageStoreActionController.startAction(name: '_ActorOwnersTablePageStore.ownersSetSort');
    try {
      return super.ownersSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorOwnersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
ownersQueryLimit: ${ownersQueryLimit},
ownersStoreList: ${ownersStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
ownersSortColumnIndex: ${ownersSortColumnIndex},
ownersSortColumnName: ${ownersSortColumnName},
ownersSortAsc: ${ownersSortAsc},
actorOwnersStoreFuture: ${actorOwnersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
