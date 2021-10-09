// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_accounts.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorEAccountsTablePageStore on _ActorEAccountsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorEAccountsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorEAccountsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorEAccountsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorEAccountsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorEAccountsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorEAccountsTablePageStore.targetStore');

  @override
  BankAccountStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankAccountStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorEAccountsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorEAccountsTablePageStore.availableFilterList');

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

  final _$eAccountsQueryLimitAtom = Atom(name: '_ActorEAccountsTablePageStore.eAccountsQueryLimit');

  @override
  int get eAccountsQueryLimit {
    _$eAccountsQueryLimitAtom.reportRead();
    return super.eAccountsQueryLimit;
  }

  @override
  set eAccountsQueryLimit(int value) {
    _$eAccountsQueryLimitAtom.reportWrite(value, super.eAccountsQueryLimit, () {
      super.eAccountsQueryLimit = value;
    });
  }

  final _$eAccountsStoreListAtom = Atom(name: '_ActorEAccountsTablePageStore.eAccountsStoreList');

  @override
  List<BankAccountStore> get eAccountsStoreList {
    _$eAccountsStoreListAtom.reportRead();
    return super.eAccountsStoreList;
  }

  @override
  set eAccountsStoreList(List<BankAccountStore> value) {
    _$eAccountsStoreListAtom.reportWrite(value, super.eAccountsStoreList, () {
      super.eAccountsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorEAccountsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorEAccountsTablePageStore.nextPageIsEmpty');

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

  final _$eAccountsSortColumnIndexAtom = Atom(name: '_ActorEAccountsTablePageStore.eAccountsSortColumnIndex');

  @override
  int get eAccountsSortColumnIndex {
    _$eAccountsSortColumnIndexAtom.reportRead();
    return super.eAccountsSortColumnIndex;
  }

  @override
  set eAccountsSortColumnIndex(int value) {
    _$eAccountsSortColumnIndexAtom.reportWrite(value, super.eAccountsSortColumnIndex, () {
      super.eAccountsSortColumnIndex = value;
    });
  }

  final _$eAccountsSortColumnNameAtom = Atom(name: '_ActorEAccountsTablePageStore.eAccountsSortColumnName');

  @override
  String get eAccountsSortColumnName {
    _$eAccountsSortColumnNameAtom.reportRead();
    return super.eAccountsSortColumnName;
  }

  @override
  set eAccountsSortColumnName(String value) {
    _$eAccountsSortColumnNameAtom.reportWrite(value, super.eAccountsSortColumnName, () {
      super.eAccountsSortColumnName = value;
    });
  }

  final _$eAccountsSortAscAtom = Atom(name: '_ActorEAccountsTablePageStore.eAccountsSortAsc');

  @override
  bool get eAccountsSortAsc {
    _$eAccountsSortAscAtom.reportRead();
    return super.eAccountsSortAsc;
  }

  @override
  set eAccountsSortAsc(bool value) {
    _$eAccountsSortAscAtom.reportWrite(value, super.eAccountsSortAsc, () {
      super.eAccountsSortAsc = value;
    });
  }

  final _$actorEAccountsStoreFutureAtom = Atom(name: '_ActorEAccountsTablePageStore.actorEAccountsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorEAccountsStoreFuture {
    _$actorEAccountsStoreFutureAtom.reportRead();
    return super.actorEAccountsStoreFuture;
  }

  @override
  set actorEAccountsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorEAccountsStoreFutureAtom.reportWrite(value, super.actorEAccountsStoreFuture, () {
      super.actorEAccountsStoreFuture = value;
    });
  }

  final _$createEAccountsAsyncAction = AsyncAction('_ActorEAccountsTablePageStore.createEAccounts');

  @override
  Future<BankAccountStore> createEAccounts(BankAccountStore targetStore) {
    return _$createEAccountsAsyncAction.run(() => super.createEAccounts(targetStore));
  }

  final _$getEAccountsAsyncAction = AsyncAction('_ActorEAccountsTablePageStore.getEAccounts');

  @override
  Future<List<BankAccountStore>> getEAccounts({int queryLimit, bool isNext}) {
    return _$getEAccountsAsyncAction.run(() => super.getEAccounts(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteBankAccountAsyncAction = AsyncAction('_ActorEAccountsTablePageStore.deleteBankAccount');

  @override
  Future<void> deleteBankAccount(BankAccountStore targetStore) {
    return _$deleteBankAccountAsyncAction.run(() => super.deleteBankAccount(targetStore));
  }

  final _$updateBankAccountAsyncAction = AsyncAction('_ActorEAccountsTablePageStore.updateBankAccount');

  @override
  Future<void> updateBankAccount(BankAccountStore newTargetStore) {
    return _$updateBankAccountAsyncAction.run(() => super.updateBankAccount(newTargetStore));
  }

  final _$_ActorEAccountsTablePageStoreActionController = ActionController(name: '_ActorEAccountsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorEAccountsTablePageStoreActionController.startAction(name: '_ActorEAccountsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorEAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorEAccountsTablePageStoreActionController.startAction(name: '_ActorEAccountsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorEAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEAccountsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorEAccountsTablePageStoreActionController.startAction(name: '_ActorEAccountsTablePageStore.setEAccountsQueryLimit');
    try {
      return super.setEAccountsQueryLimit(queryLimit);
    } finally {
      _$_ActorEAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void eAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorEAccountsTablePageStoreActionController.startAction(name: '_ActorEAccountsTablePageStore.eAccountsSetSort');
    try {
      return super.eAccountsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorEAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
eAccountsQueryLimit: ${eAccountsQueryLimit},
eAccountsStoreList: ${eAccountsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
eAccountsSortColumnIndex: ${eAccountsSortColumnIndex},
eAccountsSortColumnName: ${eAccountsSortColumnName},
eAccountsSortAsc: ${eAccountsSortAsc},
actorEAccountsStoreFuture: ${actorEAccountsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
