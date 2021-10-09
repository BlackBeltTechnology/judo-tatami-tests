// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.bank_accounts.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorBankAccountsTablePageStore on _ActorBankAccountsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorBankAccountsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorBankAccountsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorBankAccountsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorBankAccountsTablePageStore.previousButtonEnable'))
          .value;

  final _$errorMessageAtom = Atom(name: '_ActorBankAccountsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorBankAccountsTablePageStore.targetStore');

  @override
  BankAccountInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankAccountInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorBankAccountsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorBankAccountsTablePageStore.availableFilterList');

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

  final _$bankAccountsQueryLimitAtom = Atom(name: '_ActorBankAccountsTablePageStore.bankAccountsQueryLimit');

  @override
  int get bankAccountsQueryLimit {
    _$bankAccountsQueryLimitAtom.reportRead();
    return super.bankAccountsQueryLimit;
  }

  @override
  set bankAccountsQueryLimit(int value) {
    _$bankAccountsQueryLimitAtom.reportWrite(value, super.bankAccountsQueryLimit, () {
      super.bankAccountsQueryLimit = value;
    });
  }

  final _$bankAccountsStoreListAtom = Atom(name: '_ActorBankAccountsTablePageStore.bankAccountsStoreList');

  @override
  List<BankAccountInfoStore> get bankAccountsStoreList {
    _$bankAccountsStoreListAtom.reportRead();
    return super.bankAccountsStoreList;
  }

  @override
  set bankAccountsStoreList(List<BankAccountInfoStore> value) {
    _$bankAccountsStoreListAtom.reportWrite(value, super.bankAccountsStoreList, () {
      super.bankAccountsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorBankAccountsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorBankAccountsTablePageStore.nextPageIsEmpty');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_ActorBankAccountsTablePageStore.bankAccountsSortColumnIndex');

  @override
  int get bankAccountsSortColumnIndex {
    _$bankAccountsSortColumnIndexAtom.reportRead();
    return super.bankAccountsSortColumnIndex;
  }

  @override
  set bankAccountsSortColumnIndex(int value) {
    _$bankAccountsSortColumnIndexAtom.reportWrite(value, super.bankAccountsSortColumnIndex, () {
      super.bankAccountsSortColumnIndex = value;
    });
  }

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_ActorBankAccountsTablePageStore.bankAccountsSortColumnName');

  @override
  String get bankAccountsSortColumnName {
    _$bankAccountsSortColumnNameAtom.reportRead();
    return super.bankAccountsSortColumnName;
  }

  @override
  set bankAccountsSortColumnName(String value) {
    _$bankAccountsSortColumnNameAtom.reportWrite(value, super.bankAccountsSortColumnName, () {
      super.bankAccountsSortColumnName = value;
    });
  }

  final _$bankAccountsSortAscAtom = Atom(name: '_ActorBankAccountsTablePageStore.bankAccountsSortAsc');

  @override
  bool get bankAccountsSortAsc {
    _$bankAccountsSortAscAtom.reportRead();
    return super.bankAccountsSortAsc;
  }

  @override
  set bankAccountsSortAsc(bool value) {
    _$bankAccountsSortAscAtom.reportWrite(value, super.bankAccountsSortAsc, () {
      super.bankAccountsSortAsc = value;
    });
  }

  final _$actorBankAccountsStoreFutureAtom = Atom(name: '_ActorBankAccountsTablePageStore.actorBankAccountsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorBankAccountsStoreFuture {
    _$actorBankAccountsStoreFutureAtom.reportRead();
    return super.actorBankAccountsStoreFuture;
  }

  @override
  set actorBankAccountsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorBankAccountsStoreFutureAtom.reportWrite(value, super.actorBankAccountsStoreFuture, () {
      super.actorBankAccountsStoreFuture = value;
    });
  }

  final _$createBankAccountsAsyncAction = AsyncAction('_ActorBankAccountsTablePageStore.createBankAccounts');

  @override
  Future<BankAccountInfoStore> createBankAccounts(BankAccountInfoStore targetStore) {
    return _$createBankAccountsAsyncAction.run(() => super.createBankAccounts(targetStore));
  }

  final _$getBankAccountsAsyncAction = AsyncAction('_ActorBankAccountsTablePageStore.getBankAccounts');

  @override
  Future<List<BankAccountInfoStore>> getBankAccounts({int queryLimit, bool isNext}) {
    return _$getBankAccountsAsyncAction.run(() => super.getBankAccounts(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteBankAccountInfoAsyncAction = AsyncAction('_ActorBankAccountsTablePageStore.deleteBankAccountInfo');

  @override
  Future<void> deleteBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$deleteBankAccountInfoAsyncAction.run(() => super.deleteBankAccountInfo(targetStore));
  }

  final _$updateBankAccountInfoAsyncAction = AsyncAction('_ActorBankAccountsTablePageStore.updateBankAccountInfo');

  @override
  Future<void> updateBankAccountInfo(BankAccountInfoStore newTargetStore) {
    return _$updateBankAccountInfoAsyncAction.run(() => super.updateBankAccountInfo(newTargetStore));
  }

  final _$_ActorBankAccountsTablePageStoreActionController = ActionController(name: '_ActorBankAccountsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorBankAccountsTablePageStoreActionController.startAction(name: '_ActorBankAccountsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorBankAccountsTablePageStoreActionController.startAction(name: '_ActorBankAccountsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccountsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorBankAccountsTablePageStoreActionController.startAction(name: '_ActorBankAccountsTablePageStore.setBankAccountsQueryLimit');
    try {
      return super.setBankAccountsQueryLimit(queryLimit);
    } finally {
      _$_ActorBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorBankAccountsTablePageStoreActionController.startAction(name: '_ActorBankAccountsTablePageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
bankAccountsQueryLimit: ${bankAccountsQueryLimit},
bankAccountsStoreList: ${bankAccountsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
bankAccountsSortColumnIndex: ${bankAccountsSortColumnIndex},
bankAccountsSortColumnName: ${bankAccountsSortColumnName},
bankAccountsSortAsc: ${bankAccountsSortAsc},
actorBankAccountsStoreFuture: ${actorBankAccountsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
