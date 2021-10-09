// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.banks.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorBanksTablePageStore on _ActorBanksTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorBanksTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorBanksTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorBanksTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorBanksTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorBanksTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorBanksTablePageStore.targetStore');

  @override
  BankInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorBanksTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorBanksTablePageStore.availableFilterList');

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

  final _$banksQueryLimitAtom = Atom(name: '_ActorBanksTablePageStore.banksQueryLimit');

  @override
  int get banksQueryLimit {
    _$banksQueryLimitAtom.reportRead();
    return super.banksQueryLimit;
  }

  @override
  set banksQueryLimit(int value) {
    _$banksQueryLimitAtom.reportWrite(value, super.banksQueryLimit, () {
      super.banksQueryLimit = value;
    });
  }

  final _$banksStoreListAtom = Atom(name: '_ActorBanksTablePageStore.banksStoreList');

  @override
  List<BankInfoStore> get banksStoreList {
    _$banksStoreListAtom.reportRead();
    return super.banksStoreList;
  }

  @override
  set banksStoreList(List<BankInfoStore> value) {
    _$banksStoreListAtom.reportWrite(value, super.banksStoreList, () {
      super.banksStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorBanksTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorBanksTablePageStore.nextPageIsEmpty');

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

  final _$banksSortColumnIndexAtom = Atom(name: '_ActorBanksTablePageStore.banksSortColumnIndex');

  @override
  int get banksSortColumnIndex {
    _$banksSortColumnIndexAtom.reportRead();
    return super.banksSortColumnIndex;
  }

  @override
  set banksSortColumnIndex(int value) {
    _$banksSortColumnIndexAtom.reportWrite(value, super.banksSortColumnIndex, () {
      super.banksSortColumnIndex = value;
    });
  }

  final _$banksSortColumnNameAtom = Atom(name: '_ActorBanksTablePageStore.banksSortColumnName');

  @override
  String get banksSortColumnName {
    _$banksSortColumnNameAtom.reportRead();
    return super.banksSortColumnName;
  }

  @override
  set banksSortColumnName(String value) {
    _$banksSortColumnNameAtom.reportWrite(value, super.banksSortColumnName, () {
      super.banksSortColumnName = value;
    });
  }

  final _$banksSortAscAtom = Atom(name: '_ActorBanksTablePageStore.banksSortAsc');

  @override
  bool get banksSortAsc {
    _$banksSortAscAtom.reportRead();
    return super.banksSortAsc;
  }

  @override
  set banksSortAsc(bool value) {
    _$banksSortAscAtom.reportWrite(value, super.banksSortAsc, () {
      super.banksSortAsc = value;
    });
  }

  final _$actorBanksStoreFutureAtom = Atom(name: '_ActorBanksTablePageStore.actorBanksStoreFuture');

  @override
  ObservableFuture<dynamic> get actorBanksStoreFuture {
    _$actorBanksStoreFutureAtom.reportRead();
    return super.actorBanksStoreFuture;
  }

  @override
  set actorBanksStoreFuture(ObservableFuture<dynamic> value) {
    _$actorBanksStoreFutureAtom.reportWrite(value, super.actorBanksStoreFuture, () {
      super.actorBanksStoreFuture = value;
    });
  }

  final _$createBanksAsyncAction = AsyncAction('_ActorBanksTablePageStore.createBanks');

  @override
  Future<BankInfoStore> createBanks(BankInfoStore targetStore) {
    return _$createBanksAsyncAction.run(() => super.createBanks(targetStore));
  }

  final _$getBanksAsyncAction = AsyncAction('_ActorBanksTablePageStore.getBanks');

  @override
  Future<List<BankInfoStore>> getBanks({int queryLimit, bool isNext}) {
    return _$getBanksAsyncAction.run(() => super.getBanks(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteBankInfoAsyncAction = AsyncAction('_ActorBanksTablePageStore.deleteBankInfo');

  @override
  Future<void> deleteBankInfo(BankInfoStore targetStore) {
    return _$deleteBankInfoAsyncAction.run(() => super.deleteBankInfo(targetStore));
  }

  final _$updateBankInfoAsyncAction = AsyncAction('_ActorBanksTablePageStore.updateBankInfo');

  @override
  Future<void> updateBankInfo(BankInfoStore newTargetStore) {
    return _$updateBankInfoAsyncAction.run(() => super.updateBankInfo(newTargetStore));
  }

  final _$_ActorBanksTablePageStoreActionController = ActionController(name: '_ActorBanksTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorBanksTablePageStoreActionController.startAction(name: '_ActorBanksTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorBanksTablePageStoreActionController.startAction(name: '_ActorBanksTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBanksQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorBanksTablePageStoreActionController.startAction(name: '_ActorBanksTablePageStore.setBanksQueryLimit');
    try {
      return super.setBanksQueryLimit(queryLimit);
    } finally {
      _$_ActorBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void banksSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorBanksTablePageStoreActionController.startAction(name: '_ActorBanksTablePageStore.banksSetSort');
    try {
      return super.banksSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorBanksTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
banksQueryLimit: ${banksQueryLimit},
banksStoreList: ${banksStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
banksSortColumnIndex: ${banksSortColumnIndex},
banksSortColumnName: ${banksSortColumnName},
banksSortAsc: ${banksSortAsc},
actorBanksStoreFuture: ${actorBanksStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
