// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank.bank_accounts.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankBankAccountsTablePageStore on _BankBankAccountsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_BankBankAccountsTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_BankBankAccountsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_BankBankAccountsTablePageStore.previousButtonEnable')).value;
  Computed<int> _$bankAccountsTableForRangeItemsRangeStartComputed;

  @override
  int get bankAccountsTableForRangeItemsRangeStart => (_$bankAccountsTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.bankAccountsTableForRangeItemsRangeStart, name: '_BankBankAccountsTablePageStore.bankAccountsTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$bankAccountsTableForRangeItemsRangeEndComputed;

  @override
  int get bankAccountsTableForRangeItemsRangeEnd => (_$bankAccountsTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableForRangeItemsRangeEnd, name: '_BankBankAccountsTablePageStore.bankAccountsTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForBankAccountsRangeComputed;

  @override
  bool get nextButtonEnableForBankAccountsRange => (_$nextButtonEnableForBankAccountsRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForBankAccountsRange, name: '_BankBankAccountsTablePageStore.nextButtonEnableForBankAccountsRange'))
      .value;
  Computed<bool> _$previousButtonEnableForBankAccountsRangeComputed;

  @override
  bool get previousButtonEnableForBankAccountsRange =>
      (_$previousButtonEnableForBankAccountsRangeComputed ??= Computed<bool>(() => super.previousButtonEnableForBankAccountsRange,
              name: '_BankBankAccountsTablePageStore.previousButtonEnableForBankAccountsRange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_BankBankAccountsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankBankAccountsTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_BankBankAccountsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_BankBankAccountsTablePageStore.availableFilterList');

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

  final _$bankAccountsQueryLimitAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsQueryLimit');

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

  final _$nextButtonEnableAtom = Atom(name: '_BankBankAccountsTablePageStore.nextButtonEnable');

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

  final _$nextPageCounterAtom = Atom(name: '_BankBankAccountsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_BankBankAccountsTablePageStore.nextPageIsEmpty');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsSortAsc');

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

  final _$bankBankAccountsStoreFutureAtom = Atom(name: '_BankBankAccountsTablePageStore.bankBankAccountsStoreFuture');

  @override
  ObservableFuture<dynamic> get bankBankAccountsStoreFuture {
    _$bankBankAccountsStoreFutureAtom.reportRead();
    return super.bankBankAccountsStoreFuture;
  }

  @override
  set bankBankAccountsStoreFuture(ObservableFuture<dynamic> value) {
    _$bankBankAccountsStoreFutureAtom.reportWrite(value, super.bankBankAccountsStoreFuture, () {
      super.bankBankAccountsStoreFuture = value;
    });
  }

  final _$bankBankAccountsStoreRangeFutureAtom = Atom(name: '_BankBankAccountsTablePageStore.bankBankAccountsStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get bankBankAccountsStoreRangeFuture {
    _$bankBankAccountsStoreRangeFutureAtom.reportRead();
    return super.bankBankAccountsStoreRangeFuture;
  }

  @override
  set bankBankAccountsStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$bankBankAccountsStoreRangeFutureAtom.reportWrite(value, super.bankBankAccountsStoreRangeFuture, () {
      super.bankBankAccountsStoreRangeFuture = value;
    });
  }

  final _$bankAccountsSortColumnIndexRangeAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsSortColumnIndexRange');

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

  final _$bankAccountsSortColumnNameRangeAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsSortColumnNameRange');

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

  final _$bankAccountsSortAscRangeAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsSortAscRange');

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

  final _$bankAccountsStoreRangeListAtom = Atom(name: '_BankBankAccountsTablePageStore.bankAccountsStoreRangeList');

  @override
  List<BankAccountStore> get bankAccountsStoreRangeList {
    _$bankAccountsStoreRangeListAtom.reportRead();
    return super.bankAccountsStoreRangeList;
  }

  @override
  set bankAccountsStoreRangeList(List<BankAccountStore> value) {
    _$bankAccountsStoreRangeListAtom.reportWrite(value, super.bankAccountsStoreRangeList, () {
      super.bankAccountsStoreRangeList = value;
    });
  }

  final _$nextPageCounterForBankAccountsRangeAtom = Atom(name: '_BankBankAccountsTablePageStore.nextPageCounterForBankAccountsRange');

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

  final _$nextPageIsEmptyForBankAccountsRangeAtom = Atom(name: '_BankBankAccountsTablePageStore.nextPageIsEmptyForBankAccountsRange');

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

  final _$addBankAccountsAsyncAction = AsyncAction('_BankBankAccountsTablePageStore.addBankAccounts');

  @override
  Future<List<BankAccountStore>> addBankAccounts(BankStore ownerStore, List<BankAccountStore> selectedStore) {
    return _$addBankAccountsAsyncAction.run(() => super.addBankAccounts(ownerStore, selectedStore));
  }

  final _$removeBankAccountsAsyncAction = AsyncAction('_BankBankAccountsTablePageStore.removeBankAccounts');

  @override
  Future<void> removeBankAccounts(BankStore ownerStore, BankAccountStore selectedStore) {
    return _$removeBankAccountsAsyncAction.run(() => super.removeBankAccounts(ownerStore, selectedStore));
  }

  final _$getBankAccountsAsyncAction = AsyncAction('_BankBankAccountsTablePageStore.getBankAccounts');

  @override
  Future<List<BankAccountStore>> getBankAccounts(BankStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getBankAccountsAsyncAction.run(() => super.getBankAccounts(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForBankAccountsAsyncAction = AsyncAction('_BankBankAccountsTablePageStore.getRangeForBankAccounts');

  @override
  Future<List<BankAccountStore>> getRangeForBankAccounts(BankStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForBankAccountsAsyncAction
        .run(() => super.getRangeForBankAccounts(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setBankAccountsAsyncAction = AsyncAction('_BankBankAccountsTablePageStore.setBankAccounts');

  @override
  Future<void> setBankAccounts(BankStore ownerStore, List<BankAccountStore> selectedStore) {
    return _$setBankAccountsAsyncAction.run(() => super.setBankAccounts(ownerStore, selectedStore));
  }

  final _$_BankBankAccountsTablePageStoreActionController = ActionController(name: '_BankBankAccountsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_BankBankAccountsTablePageStoreActionController.startAction(name: '_BankBankAccountsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_BankBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BankBankAccountsTablePageStoreActionController.startAction(name: '_BankBankAccountsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BankBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankAccountsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_BankBankAccountsTablePageStoreActionController.startAction(name: '_BankBankAccountsTablePageStore.setBankAccountsQueryLimit');
    try {
      return super.setBankAccountsQueryLimit(queryLimit);
    } finally {
      _$_BankBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(BankStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_BankBankAccountsTablePageStoreActionController.startAction(name: '_BankBankAccountsTablePageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_BankBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSortRange(BankStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_BankBankAccountsTablePageStoreActionController.startAction(name: '_BankBankAccountsTablePageStore.bankAccountsSetSortRange');
    try {
      return super.bankAccountsSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_BankBankAccountsTablePageStoreActionController.endAction(_$actionInfo);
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
bankBankAccountsStoreFuture: ${bankBankAccountsStoreFuture},
bankBankAccountsStoreRangeFuture: ${bankBankAccountsStoreRangeFuture},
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

mixin _$BankBankAccountsTableDialogStore on _BankBankAccountsTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight =>
      (_$getInputWidgetsHeightComputed ??= Computed<double>(() => super.getInputWidgetsHeight, name: '_BankBankAccountsTableDialogStore.getInputWidgetsHeight'))
          .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_BankBankAccountsTableDialogStore.searchButtonEnabled')).value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_BankBankAccountsTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_BankBankAccountsTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_BankBankAccountsTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_BankBankAccountsTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_BankBankAccountsTableDialogStoreActionController = ActionController(name: '_BankBankAccountsTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BankBankAccountsTableDialogStoreActionController.startAction(name: '_BankBankAccountsTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BankBankAccountsTableDialogStoreActionController.endAction(_$actionInfo);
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
