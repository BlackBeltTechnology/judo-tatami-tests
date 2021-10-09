// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank_info.bank_accounts.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankInfoBankAccountsTablePageStore on _BankInfoBankAccountsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_BankInfoBankAccountsTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_BankInfoBankAccountsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_BankInfoBankAccountsTablePageStore.previousButtonEnable'))
          .value;
  Computed<int> _$bankAccountsTableForRangeItemsRangeStartComputed;

  @override
  int get bankAccountsTableForRangeItemsRangeStart =>
      (_$bankAccountsTableForRangeItemsRangeStartComputed ??= Computed<int>(() => super.bankAccountsTableForRangeItemsRangeStart,
              name: '_BankInfoBankAccountsTablePageStore.bankAccountsTableForRangeItemsRangeStart'))
          .value;
  Computed<int> _$bankAccountsTableForRangeItemsRangeEndComputed;

  @override
  int get bankAccountsTableForRangeItemsRangeEnd => (_$bankAccountsTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableForRangeItemsRangeEnd, name: '_BankInfoBankAccountsTablePageStore.bankAccountsTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForBankAccountsRangeComputed;

  @override
  bool get nextButtonEnableForBankAccountsRange => (_$nextButtonEnableForBankAccountsRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForBankAccountsRange, name: '_BankInfoBankAccountsTablePageStore.nextButtonEnableForBankAccountsRange'))
      .value;
  Computed<bool> _$previousButtonEnableForBankAccountsRangeComputed;

  @override
  bool get previousButtonEnableForBankAccountsRange =>
      (_$previousButtonEnableForBankAccountsRangeComputed ??= Computed<bool>(() => super.previousButtonEnableForBankAccountsRange,
              name: '_BankInfoBankAccountsTablePageStore.previousButtonEnableForBankAccountsRange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.availableFilterList');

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

  final _$bankAccountsQueryLimitAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsQueryLimit');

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

  final _$nextButtonEnableAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.nextButtonEnable');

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

  final _$nextPageCounterAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.nextPageIsEmpty');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSortAsc');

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

  final _$bankInfoBankAccountsStoreFutureAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankInfoBankAccountsStoreFuture');

  @override
  ObservableFuture<dynamic> get bankInfoBankAccountsStoreFuture {
    _$bankInfoBankAccountsStoreFutureAtom.reportRead();
    return super.bankInfoBankAccountsStoreFuture;
  }

  @override
  set bankInfoBankAccountsStoreFuture(ObservableFuture<dynamic> value) {
    _$bankInfoBankAccountsStoreFutureAtom.reportWrite(value, super.bankInfoBankAccountsStoreFuture, () {
      super.bankInfoBankAccountsStoreFuture = value;
    });
  }

  final _$bankInfoBankAccountsStoreRangeFutureAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankInfoBankAccountsStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get bankInfoBankAccountsStoreRangeFuture {
    _$bankInfoBankAccountsStoreRangeFutureAtom.reportRead();
    return super.bankInfoBankAccountsStoreRangeFuture;
  }

  @override
  set bankInfoBankAccountsStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$bankInfoBankAccountsStoreRangeFutureAtom.reportWrite(value, super.bankInfoBankAccountsStoreRangeFuture, () {
      super.bankInfoBankAccountsStoreRangeFuture = value;
    });
  }

  final _$bankAccountsSortColumnIndexRangeAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSortColumnIndexRange');

  @override
  int get bankAccountsSortColumnIndexRange {
    _$bankAccountsSortColumnIndexRangeAtom.reportRead();
    return super.bankAccountsSortColumnIndexRange;
  }

  @override
  set bankAccountsSortColumnIndexRange(int value) {
    _$bankAccountsSortColumnIndexRangeAtom.reportWrite(value, super.bankAccountsSortColumnIndexRange, () {
      super.bankAccountsSortColumnIndexRange = value;
    });
  }

  final _$bankAccountsSortColumnNameRangeAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSortColumnNameRange');

  @override
  String get bankAccountsSortColumnNameRange {
    _$bankAccountsSortColumnNameRangeAtom.reportRead();
    return super.bankAccountsSortColumnNameRange;
  }

  @override
  set bankAccountsSortColumnNameRange(String value) {
    _$bankAccountsSortColumnNameRangeAtom.reportWrite(value, super.bankAccountsSortColumnNameRange, () {
      super.bankAccountsSortColumnNameRange = value;
    });
  }

  final _$bankAccountsSortAscRangeAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSortAscRange');

  @override
  bool get bankAccountsSortAscRange {
    _$bankAccountsSortAscRangeAtom.reportRead();
    return super.bankAccountsSortAscRange;
  }

  @override
  set bankAccountsSortAscRange(bool value) {
    _$bankAccountsSortAscRangeAtom.reportWrite(value, super.bankAccountsSortAscRange, () {
      super.bankAccountsSortAscRange = value;
    });
  }

  final _$bankAccountsStoreRangeListAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.bankAccountsStoreRangeList');

  @override
  List<BankAccountInfoStore> get bankAccountsStoreRangeList {
    _$bankAccountsStoreRangeListAtom.reportRead();
    return super.bankAccountsStoreRangeList;
  }

  @override
  set bankAccountsStoreRangeList(List<BankAccountInfoStore> value) {
    _$bankAccountsStoreRangeListAtom.reportWrite(value, super.bankAccountsStoreRangeList, () {
      super.bankAccountsStoreRangeList = value;
    });
  }

  final _$nextPageCounterForBankAccountsRangeAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.nextPageCounterForBankAccountsRange');

  @override
  int get nextPageCounterForBankAccountsRange {
    _$nextPageCounterForBankAccountsRangeAtom.reportRead();
    return super.nextPageCounterForBankAccountsRange;
  }

  @override
  set nextPageCounterForBankAccountsRange(int value) {
    _$nextPageCounterForBankAccountsRangeAtom.reportWrite(value, super.nextPageCounterForBankAccountsRange, () {
      super.nextPageCounterForBankAccountsRange = value;
    });
  }

  final _$nextPageIsEmptyForBankAccountsRangeAtom = Atom(name: '_BankInfoBankAccountsTablePageStore.nextPageIsEmptyForBankAccountsRange');

  @override
  bool get nextPageIsEmptyForBankAccountsRange {
    _$nextPageIsEmptyForBankAccountsRangeAtom.reportRead();
    return super.nextPageIsEmptyForBankAccountsRange;
  }

  @override
  set nextPageIsEmptyForBankAccountsRange(bool value) {
    _$nextPageIsEmptyForBankAccountsRangeAtom.reportWrite(value, super.nextPageIsEmptyForBankAccountsRange, () {
      super.nextPageIsEmptyForBankAccountsRange = value;
    });
  }

  final _$createBankAccountsAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.createBankAccounts');

  @override
  Future<BankAccountInfoStore> createBankAccounts(BankInfoStore ownerStore, BankAccountInfoStore targetStore) {
    return _$createBankAccountsAsyncAction.run(() => super.createBankAccounts(ownerStore, targetStore));
  }

  final _$addBankAccountsAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.addBankAccounts');

  @override
  Future<List<BankAccountInfoStore>> addBankAccounts(BankInfoStore ownerStore, List<BankAccountInfoStore> selectedStore) {
    return _$addBankAccountsAsyncAction.run(() => super.addBankAccounts(ownerStore, selectedStore));
  }

  final _$removeBankAccountsAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.removeBankAccounts');

  @override
  Future<void> removeBankAccounts(BankInfoStore ownerStore, BankAccountInfoStore selectedStore) {
    return _$removeBankAccountsAsyncAction.run(() => super.removeBankAccounts(ownerStore, selectedStore));
  }

  final _$getBankAccountsAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.getBankAccounts');

  @override
  Future<List<BankAccountInfoStore>> getBankAccounts(BankInfoStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getBankAccountsAsyncAction.run(() => super.getBankAccounts(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForBankAccountsAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.getRangeForBankAccounts');

  @override
  Future<List<BankAccountInfoStore>> getRangeForBankAccounts(BankInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForBankAccountsAsyncAction
        .run(() => super.getRangeForBankAccounts(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setBankAccountsAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.setBankAccounts');

  @override
  Future<void> setBankAccounts(BankInfoStore ownerStore, List<BankAccountInfoStore> selectedStore) {
    return _$setBankAccountsAsyncAction.run(() => super.setBankAccounts(ownerStore, selectedStore));
  }

  final _$deleteBankAccountInfoAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.deleteBankAccountInfo');

  @override
  Future<void> deleteBankAccountInfo(BankAccountInfoStore targetStore, BankInfoStore ownerStore) {
    return _$deleteBankAccountInfoAsyncAction.run(() => super.deleteBankAccountInfo(targetStore, ownerStore));
  }

  final _$updateBankAccountInfoAsyncAction = AsyncAction('_BankInfoBankAccountsTablePageStore.updateBankAccountInfo');

  @override
  Future<void> updateBankAccountInfo(BankInfoStore ownerStore, BankAccountInfoStore newTargetStore) {
    return _$updateBankAccountInfoAsyncAction.run(() => super.updateBankAccountInfo(ownerStore, newTargetStore));
  }

  final _$_BankInfoBankAccountsTablePageStoreActionController = ActionController(name: '_BankInfoBankAccountsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_BankInfoBankAccountsTablePageStoreActionController.startAction(name: '_BankInfoBankAccountsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_BankInfoBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BankInfoBankAccountsTablePageStoreActionController.startAction(name: '_BankInfoBankAccountsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BankInfoBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccountsQueryLimit(double queryLimit) {
    final _$actionInfo =
        _$_BankInfoBankAccountsTablePageStoreActionController.startAction(name: '_BankInfoBankAccountsTablePageStore.setBankAccountsQueryLimit');
    try {
      return super.setBankAccountsQueryLimit(queryLimit);
    } finally {
      _$_BankInfoBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(BankInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_BankInfoBankAccountsTablePageStoreActionController.startAction(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_BankInfoBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSortRange(BankInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo =
        _$_BankInfoBankAccountsTablePageStoreActionController.startAction(name: '_BankInfoBankAccountsTablePageStore.bankAccountsSetSortRange');
    try {
      return super.bankAccountsSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_BankInfoBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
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
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
bankAccountsSortColumnIndex: ${bankAccountsSortColumnIndex},
bankAccountsSortColumnName: ${bankAccountsSortColumnName},
bankAccountsSortAsc: ${bankAccountsSortAsc},
bankInfoBankAccountsStoreFuture: ${bankInfoBankAccountsStoreFuture},
bankInfoBankAccountsStoreRangeFuture: ${bankInfoBankAccountsStoreRangeFuture},
bankAccountsSortColumnIndexRange: ${bankAccountsSortColumnIndexRange},
bankAccountsSortColumnNameRange: ${bankAccountsSortColumnNameRange},
bankAccountsSortAscRange: ${bankAccountsSortAscRange},
bankAccountsStoreRangeList: ${bankAccountsStoreRangeList},
nextPageCounterForBankAccountsRange: ${nextPageCounterForBankAccountsRange},
nextPageIsEmptyForBankAccountsRange: ${nextPageIsEmptyForBankAccountsRange},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable},
bankAccountsTableForRangeItemsRangeStart: ${bankAccountsTableForRangeItemsRangeStart},
bankAccountsTableForRangeItemsRangeEnd: ${bankAccountsTableForRangeItemsRangeEnd},
nextButtonEnableForBankAccountsRange: ${nextButtonEnableForBankAccountsRange},
previousButtonEnableForBankAccountsRange: ${previousButtonEnableForBankAccountsRange}
    ''';
  }
}

mixin _$BankInfoBankAccountsTableDialogStore on _BankInfoBankAccountsTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_BankInfoBankAccountsTableDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_BankInfoBankAccountsTableDialogStore.searchButtonEnabled'))
          .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_BankInfoBankAccountsTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_BankInfoBankAccountsTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_BankInfoBankAccountsTableDialogStore.numberOfColumns');

  @override
  int get numberOfColumns {
    _$numberOfColumnsAtom.reportRead();
    return super.numberOfColumns;
  }

  @override
  set numberOfColumns(int value) {
    _$numberOfColumnsAtom.reportWrite(value, super.numberOfColumns, () {
      super.numberOfColumns = value;
    });
  }

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_BankInfoBankAccountsTableDialogStore.numberOfColumnsAfterFilterHorizontal');

  @override
  int get numberOfColumnsAfterFilterHorizontal {
    _$numberOfColumnsAfterFilterHorizontalAtom.reportRead();
    return super.numberOfColumnsAfterFilterHorizontal;
  }

  @override
  set numberOfColumnsAfterFilterHorizontal(int value) {
    _$numberOfColumnsAfterFilterHorizontalAtom.reportWrite(value, super.numberOfColumnsAfterFilterHorizontal, () {
      super.numberOfColumnsAfterFilterHorizontal = value;
    });
  }

  final _$_BankInfoBankAccountsTableDialogStoreActionController = ActionController(name: '_BankInfoBankAccountsTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BankInfoBankAccountsTableDialogStoreActionController.startAction(name: '_BankInfoBankAccountsTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BankInfoBankAccountsTableDialogStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
availableFilterList: ${availableFilterList},
numberOfColumns: ${numberOfColumns},
numberOfColumnsAfterFilterHorizontal: ${numberOfColumnsAfterFilterHorizontal},
getInputWidgetsHeight: ${getInputWidgetsHeight},
searchButtonEnabled: ${searchButtonEnabled},
filterWidgetsColumnHeight: ${filterWidgetsColumnHeight}
    ''';
  }
}
