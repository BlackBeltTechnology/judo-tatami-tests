// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank_account.bank.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankAccountBankTablePageStore on _BankAccountBankTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_BankAccountBankTablePageStore.getPlusRowSize')).value;
  Computed<int> _$bankTableForRangeItemsRangeStartComputed;

  @override
  int get bankTableForRangeItemsRangeStart => (_$bankTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.bankTableForRangeItemsRangeStart, name: '_BankAccountBankTablePageStore.bankTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$bankTableForRangeItemsRangeEndComputed;

  @override
  int get bankTableForRangeItemsRangeEnd => (_$bankTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.bankTableForRangeItemsRangeEnd, name: '_BankAccountBankTablePageStore.bankTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForBankRangeComputed;

  @override
  bool get nextButtonEnableForBankRange => (_$nextButtonEnableForBankRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForBankRange, name: '_BankAccountBankTablePageStore.nextButtonEnableForBankRange'))
      .value;
  Computed<bool> _$previousButtonEnableForBankRangeComputed;

  @override
  bool get previousButtonEnableForBankRange => (_$previousButtonEnableForBankRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForBankRange, name: '_BankAccountBankTablePageStore.previousButtonEnableForBankRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_BankAccountBankTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankAccountBankTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_BankAccountBankTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_BankAccountBankTablePageStore.availableFilterList');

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

  final _$bankQueryLimitAtom = Atom(name: '_BankAccountBankTablePageStore.bankQueryLimit');

  @override
  int get bankQueryLimit {
    _$bankQueryLimitAtom.reportRead();
    return super.bankQueryLimit;
  }

  @override
  set bankQueryLimit(int value) {
    _$bankQueryLimitAtom.reportWrite(value, super.bankQueryLimit, () {
      super.bankQueryLimit = value;
    });
  }

  final _$bankAccountBankStoreFutureAtom = Atom(name: '_BankAccountBankTablePageStore.bankAccountBankStoreFuture');

  @override
  ObservableFuture<dynamic> get bankAccountBankStoreFuture {
    _$bankAccountBankStoreFutureAtom.reportRead();
    return super.bankAccountBankStoreFuture;
  }

  @override
  set bankAccountBankStoreFuture(ObservableFuture<dynamic> value) {
    _$bankAccountBankStoreFutureAtom.reportWrite(value, super.bankAccountBankStoreFuture, () {
      super.bankAccountBankStoreFuture = value;
    });
  }

  final _$bankAccountBankStoreRangeFutureAtom = Atom(name: '_BankAccountBankTablePageStore.bankAccountBankStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get bankAccountBankStoreRangeFuture {
    _$bankAccountBankStoreRangeFutureAtom.reportRead();
    return super.bankAccountBankStoreRangeFuture;
  }

  @override
  set bankAccountBankStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$bankAccountBankStoreRangeFutureAtom.reportWrite(value, super.bankAccountBankStoreRangeFuture, () {
      super.bankAccountBankStoreRangeFuture = value;
    });
  }

  final _$bankSortColumnIndexRangeAtom = Atom(name: '_BankAccountBankTablePageStore.bankSortColumnIndexRange');

  @override
  int get bankSortColumnIndexRange {
    _$bankSortColumnIndexRangeAtom.reportRead();
    return super.bankSortColumnIndexRange;
  }

  @override
  set bankSortColumnIndexRange(int value) {
    _$bankSortColumnIndexRangeAtom.reportWrite(value, super.bankSortColumnIndexRange, () {
      super.bankSortColumnIndexRange = value;
    });
  }

  final _$bankSortColumnNameRangeAtom = Atom(name: '_BankAccountBankTablePageStore.bankSortColumnNameRange');

  @override
  String get bankSortColumnNameRange {
    _$bankSortColumnNameRangeAtom.reportRead();
    return super.bankSortColumnNameRange;
  }

  @override
  set bankSortColumnNameRange(String value) {
    _$bankSortColumnNameRangeAtom.reportWrite(value, super.bankSortColumnNameRange, () {
      super.bankSortColumnNameRange = value;
    });
  }

  final _$bankSortAscRangeAtom = Atom(name: '_BankAccountBankTablePageStore.bankSortAscRange');

  @override
  bool get bankSortAscRange {
    _$bankSortAscRangeAtom.reportRead();
    return super.bankSortAscRange;
  }

  @override
  set bankSortAscRange(bool value) {
    _$bankSortAscRangeAtom.reportWrite(value, super.bankSortAscRange, () {
      super.bankSortAscRange = value;
    });
  }

  final _$bankStoreRangeListAtom = Atom(name: '_BankAccountBankTablePageStore.bankStoreRangeList');

  @override
  List<BankStore> get bankStoreRangeList {
    _$bankStoreRangeListAtom.reportRead();
    return super.bankStoreRangeList;
  }

  @override
  set bankStoreRangeList(List<BankStore> value) {
    _$bankStoreRangeListAtom.reportWrite(value, super.bankStoreRangeList, () {
      super.bankStoreRangeList = value;
    });
  }

  final _$nextPageCounterForBankRangeAtom = Atom(name: '_BankAccountBankTablePageStore.nextPageCounterForBankRange');

  @override
  int get nextPageCounterForBankRange {
    _$nextPageCounterForBankRangeAtom.reportRead();
    return super.nextPageCounterForBankRange;
  }

  @override
  set nextPageCounterForBankRange(int value) {
    _$nextPageCounterForBankRangeAtom.reportWrite(value, super.nextPageCounterForBankRange, () {
      super.nextPageCounterForBankRange = value;
    });
  }

  final _$nextPageIsEmptyForBankRangeAtom = Atom(name: '_BankAccountBankTablePageStore.nextPageIsEmptyForBankRange');

  @override
  bool get nextPageIsEmptyForBankRange {
    _$nextPageIsEmptyForBankRangeAtom.reportRead();
    return super.nextPageIsEmptyForBankRange;
  }

  @override
  set nextPageIsEmptyForBankRange(bool value) {
    _$nextPageIsEmptyForBankRangeAtom.reportWrite(value, super.nextPageIsEmptyForBankRange, () {
      super.nextPageIsEmptyForBankRange = value;
    });
  }

  final _$getBankAsyncAction = AsyncAction('_BankAccountBankTablePageStore.getBank');

  @override
  Future<BankStore> getBank(BankAccountStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getBankAsyncAction.run(() => super.getBank(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForBankAsyncAction = AsyncAction('_BankAccountBankTablePageStore.getRangeForBank');

  @override
  Future<List<BankStore>> getRangeForBank(BankAccountStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForBankAsyncAction
        .run(() => super.getRangeForBank(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setBankAsyncAction = AsyncAction('_BankAccountBankTablePageStore.setBank');

  @override
  Future<void> setBank(BankAccountStore ownerStore, BankStore selectedStore) {
    return _$setBankAsyncAction.run(() => super.setBank(ownerStore, selectedStore));
  }

  final _$unsetBankAsyncAction = AsyncAction('_BankAccountBankTablePageStore.unsetBank');

  @override
  Future<void> unsetBank(BankAccountStore ownerStore) {
    return _$unsetBankAsyncAction.run(() => super.unsetBank(ownerStore));
  }

  final _$_BankAccountBankTablePageStoreActionController = ActionController(name: '_BankAccountBankTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_BankAccountBankTablePageStoreActionController.startAction(name: '_BankAccountBankTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_BankAccountBankTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BankAccountBankTablePageStoreActionController.startAction(name: '_BankAccountBankTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BankAccountBankTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBankQueryLimit(double queryLimit) {
    final _$actionInfo = _$_BankAccountBankTablePageStoreActionController.startAction(name: '_BankAccountBankTablePageStore.setBankQueryLimit');
    try {
      return super.setBankQueryLimit(queryLimit);
    } finally {
      _$_BankAccountBankTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankSetSortRange(BankAccountStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_BankAccountBankTablePageStoreActionController.startAction(name: '_BankAccountBankTablePageStore.bankSetSortRange');
    try {
      return super.bankSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_BankAccountBankTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
bankQueryLimit: ${bankQueryLimit},
bankAccountBankStoreFuture: ${bankAccountBankStoreFuture},
bankAccountBankStoreRangeFuture: ${bankAccountBankStoreRangeFuture},
bankSortColumnIndexRange: ${bankSortColumnIndexRange},
bankSortColumnNameRange: ${bankSortColumnNameRange},
bankSortAscRange: ${bankSortAscRange},
bankStoreRangeList: ${bankStoreRangeList},
nextPageCounterForBankRange: ${nextPageCounterForBankRange},
nextPageIsEmptyForBankRange: ${nextPageIsEmptyForBankRange},
getPlusRowSize: ${getPlusRowSize},
bankTableForRangeItemsRangeStart: ${bankTableForRangeItemsRangeStart},
bankTableForRangeItemsRangeEnd: ${bankTableForRangeItemsRangeEnd},
nextButtonEnableForBankRange: ${nextButtonEnableForBankRange},
previousButtonEnableForBankRange: ${previousButtonEnableForBankRange}
    ''';
  }
}

mixin _$BankAccountBankTableDialogStore on _BankAccountBankTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight =>
      (_$getInputWidgetsHeightComputed ??= Computed<double>(() => super.getInputWidgetsHeight, name: '_BankAccountBankTableDialogStore.getInputWidgetsHeight'))
          .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_BankAccountBankTableDialogStore.searchButtonEnabled')).value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_BankAccountBankTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_BankAccountBankTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_BankAccountBankTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_BankAccountBankTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_BankAccountBankTableDialogStoreActionController = ActionController(name: '_BankAccountBankTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BankAccountBankTableDialogStoreActionController.startAction(name: '_BankAccountBankTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BankAccountBankTableDialogStoreActionController.endAction(_$actionInfo);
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
