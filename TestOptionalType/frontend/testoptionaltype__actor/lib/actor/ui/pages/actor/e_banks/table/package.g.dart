// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_banks.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorEBanksTablePageStore on _ActorEBanksTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorEBanksTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorEBanksTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorEBanksTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorEBanksTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorEBanksTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorEBanksTablePageStore.targetStore');

  @override
  BankStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorEBanksTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorEBanksTablePageStore.availableFilterList');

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

  final _$eBanksQueryLimitAtom = Atom(name: '_ActorEBanksTablePageStore.eBanksQueryLimit');

  @override
  int get eBanksQueryLimit {
    _$eBanksQueryLimitAtom.reportRead();
    return super.eBanksQueryLimit;
  }

  @override
  set eBanksQueryLimit(int value) {
    _$eBanksQueryLimitAtom.reportWrite(value, super.eBanksQueryLimit, () {
      super.eBanksQueryLimit = value;
    });
  }

  final _$eBanksStoreListAtom = Atom(name: '_ActorEBanksTablePageStore.eBanksStoreList');

  @override
  List<BankStore> get eBanksStoreList {
    _$eBanksStoreListAtom.reportRead();
    return super.eBanksStoreList;
  }

  @override
  set eBanksStoreList(List<BankStore> value) {
    _$eBanksStoreListAtom.reportWrite(value, super.eBanksStoreList, () {
      super.eBanksStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorEBanksTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorEBanksTablePageStore.nextPageIsEmpty');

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

  final _$eBanksSortColumnIndexAtom = Atom(name: '_ActorEBanksTablePageStore.eBanksSortColumnIndex');

  @override
  int get eBanksSortColumnIndex {
    _$eBanksSortColumnIndexAtom.reportRead();
    return super.eBanksSortColumnIndex;
  }

  @override
  set eBanksSortColumnIndex(int value) {
    _$eBanksSortColumnIndexAtom.reportWrite(value, super.eBanksSortColumnIndex, () {
      super.eBanksSortColumnIndex = value;
    });
  }

  final _$eBanksSortColumnNameAtom = Atom(name: '_ActorEBanksTablePageStore.eBanksSortColumnName');

  @override
  String get eBanksSortColumnName {
    _$eBanksSortColumnNameAtom.reportRead();
    return super.eBanksSortColumnName;
  }

  @override
  set eBanksSortColumnName(String value) {
    _$eBanksSortColumnNameAtom.reportWrite(value, super.eBanksSortColumnName, () {
      super.eBanksSortColumnName = value;
    });
  }

  final _$eBanksSortAscAtom = Atom(name: '_ActorEBanksTablePageStore.eBanksSortAsc');

  @override
  bool get eBanksSortAsc {
    _$eBanksSortAscAtom.reportRead();
    return super.eBanksSortAsc;
  }

  @override
  set eBanksSortAsc(bool value) {
    _$eBanksSortAscAtom.reportWrite(value, super.eBanksSortAsc, () {
      super.eBanksSortAsc = value;
    });
  }

  final _$actorEBanksStoreFutureAtom = Atom(name: '_ActorEBanksTablePageStore.actorEBanksStoreFuture');

  @override
  ObservableFuture<dynamic> get actorEBanksStoreFuture {
    _$actorEBanksStoreFutureAtom.reportRead();
    return super.actorEBanksStoreFuture;
  }

  @override
  set actorEBanksStoreFuture(ObservableFuture<dynamic> value) {
    _$actorEBanksStoreFutureAtom.reportWrite(value, super.actorEBanksStoreFuture, () {
      super.actorEBanksStoreFuture = value;
    });
  }

  final _$createEBanksAsyncAction = AsyncAction('_ActorEBanksTablePageStore.createEBanks');

  @override
  Future<BankStore> createEBanks(BankStore targetStore) {
    return _$createEBanksAsyncAction.run(() => super.createEBanks(targetStore));
  }

  final _$getEBanksAsyncAction = AsyncAction('_ActorEBanksTablePageStore.getEBanks');

  @override
  Future<List<BankStore>> getEBanks({int queryLimit, bool isNext}) {
    return _$getEBanksAsyncAction.run(() => super.getEBanks(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteBankAsyncAction = AsyncAction('_ActorEBanksTablePageStore.deleteBank');

  @override
  Future<void> deleteBank(BankStore targetStore) {
    return _$deleteBankAsyncAction.run(() => super.deleteBank(targetStore));
  }

  final _$updateBankAsyncAction = AsyncAction('_ActorEBanksTablePageStore.updateBank');

  @override
  Future<void> updateBank(BankStore newTargetStore) {
    return _$updateBankAsyncAction.run(() => super.updateBank(newTargetStore));
  }

  final _$_ActorEBanksTablePageStoreActionController = ActionController(name: '_ActorEBanksTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorEBanksTablePageStoreActionController.startAction(name: '_ActorEBanksTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorEBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorEBanksTablePageStoreActionController.startAction(name: '_ActorEBanksTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorEBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEBanksQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorEBanksTablePageStoreActionController.startAction(name: '_ActorEBanksTablePageStore.setEBanksQueryLimit');
    try {
      return super.setEBanksQueryLimit(queryLimit);
    } finally {
      _$_ActorEBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void eBanksSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorEBanksTablePageStoreActionController.startAction(name: '_ActorEBanksTablePageStore.eBanksSetSort');
    try {
      return super.eBanksSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorEBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
eBanksQueryLimit: ${eBanksQueryLimit},
eBanksStoreList: ${eBanksStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
eBanksSortColumnIndex: ${eBanksSortColumnIndex},
eBanksSortColumnName: ${eBanksSortColumnName},
eBanksSortAsc: ${eBanksSortAsc},
actorEBanksStoreFuture: ${actorEBanksStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
