// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.company.main_bank_account.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CompanyMainBankAccountTablePageStore on _CompanyMainBankAccountTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_CompanyMainBankAccountTablePageStore.getPlusRowSize')).value;
  Computed<int> _$mainBankAccountTableForRangeItemsRangeStartComputed;

  @override
  int get mainBankAccountTableForRangeItemsRangeStart =>
      (_$mainBankAccountTableForRangeItemsRangeStartComputed ??= Computed<int>(() => super.mainBankAccountTableForRangeItemsRangeStart,
              name: '_CompanyMainBankAccountTablePageStore.mainBankAccountTableForRangeItemsRangeStart'))
          .value;
  Computed<int> _$mainBankAccountTableForRangeItemsRangeEndComputed;

  @override
  int get mainBankAccountTableForRangeItemsRangeEnd =>
      (_$mainBankAccountTableForRangeItemsRangeEndComputed ??= Computed<int>(() => super.mainBankAccountTableForRangeItemsRangeEnd,
              name: '_CompanyMainBankAccountTablePageStore.mainBankAccountTableForRangeItemsRangeEnd'))
          .value;
  Computed<bool> _$nextButtonEnableForMainBankAccountRangeComputed;

  @override
  bool get nextButtonEnableForMainBankAccountRange =>
      (_$nextButtonEnableForMainBankAccountRangeComputed ??= Computed<bool>(() => super.nextButtonEnableForMainBankAccountRange,
              name: '_CompanyMainBankAccountTablePageStore.nextButtonEnableForMainBankAccountRange'))
          .value;
  Computed<bool> _$previousButtonEnableForMainBankAccountRangeComputed;

  @override
  bool get previousButtonEnableForMainBankAccountRange =>
      (_$previousButtonEnableForMainBankAccountRangeComputed ??= Computed<bool>(() => super.previousButtonEnableForMainBankAccountRange,
              name: '_CompanyMainBankAccountTablePageStore.previousButtonEnableForMainBankAccountRange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.availableFilterList');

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

  final _$mainBankAccountQueryLimitAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.mainBankAccountQueryLimit');

  @override
  int get mainBankAccountQueryLimit {
    _$mainBankAccountQueryLimitAtom.reportRead();
    return super.mainBankAccountQueryLimit;
  }

  @override
  set mainBankAccountQueryLimit(int value) {
    _$mainBankAccountQueryLimitAtom.reportWrite(value, super.mainBankAccountQueryLimit, () {
      super.mainBankAccountQueryLimit = value;
    });
  }

  final _$companyMainBankAccountStoreFutureAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.companyMainBankAccountStoreFuture');

  @override
  ObservableFuture<dynamic> get companyMainBankAccountStoreFuture {
    _$companyMainBankAccountStoreFutureAtom.reportRead();
    return super.companyMainBankAccountStoreFuture;
  }

  @override
  set companyMainBankAccountStoreFuture(ObservableFuture<dynamic> value) {
    _$companyMainBankAccountStoreFutureAtom.reportWrite(value, super.companyMainBankAccountStoreFuture, () {
      super.companyMainBankAccountStoreFuture = value;
    });
  }

  final _$companyMainBankAccountStoreRangeFutureAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.companyMainBankAccountStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get companyMainBankAccountStoreRangeFuture {
    _$companyMainBankAccountStoreRangeFutureAtom.reportRead();
    return super.companyMainBankAccountStoreRangeFuture;
  }

  @override
  set companyMainBankAccountStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$companyMainBankAccountStoreRangeFutureAtom.reportWrite(value, super.companyMainBankAccountStoreRangeFuture, () {
      super.companyMainBankAccountStoreRangeFuture = value;
    });
  }

  final _$mainBankAccountSortColumnIndexRangeAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.mainBankAccountSortColumnIndexRange');

  @override
  int get mainBankAccountSortColumnIndexRange {
    _$mainBankAccountSortColumnIndexRangeAtom.reportRead();
    return super.mainBankAccountSortColumnIndexRange;
  }

  @override
  set mainBankAccountSortColumnIndexRange(int value) {
    _$mainBankAccountSortColumnIndexRangeAtom.reportWrite(value, super.mainBankAccountSortColumnIndexRange, () {
      super.mainBankAccountSortColumnIndexRange = value;
    });
  }

  final _$mainBankAccountSortColumnNameRangeAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.mainBankAccountSortColumnNameRange');

  @override
  String get mainBankAccountSortColumnNameRange {
    _$mainBankAccountSortColumnNameRangeAtom.reportRead();
    return super.mainBankAccountSortColumnNameRange;
  }

  @override
  set mainBankAccountSortColumnNameRange(String value) {
    _$mainBankAccountSortColumnNameRangeAtom.reportWrite(value, super.mainBankAccountSortColumnNameRange, () {
      super.mainBankAccountSortColumnNameRange = value;
    });
  }

  final _$mainBankAccountSortAscRangeAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.mainBankAccountSortAscRange');

  @override
  bool get mainBankAccountSortAscRange {
    _$mainBankAccountSortAscRangeAtom.reportRead();
    return super.mainBankAccountSortAscRange;
  }

  @override
  set mainBankAccountSortAscRange(bool value) {
    _$mainBankAccountSortAscRangeAtom.reportWrite(value, super.mainBankAccountSortAscRange, () {
      super.mainBankAccountSortAscRange = value;
    });
  }

  final _$mainBankAccountStoreRangeListAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.mainBankAccountStoreRangeList');

  @override
  List<BankAccountStore> get mainBankAccountStoreRangeList {
    _$mainBankAccountStoreRangeListAtom.reportRead();
    return super.mainBankAccountStoreRangeList;
  }

  @override
  set mainBankAccountStoreRangeList(List<BankAccountStore> value) {
    _$mainBankAccountStoreRangeListAtom.reportWrite(value, super.mainBankAccountStoreRangeList, () {
      super.mainBankAccountStoreRangeList = value;
    });
  }

  final _$nextPageCounterForMainBankAccountRangeAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.nextPageCounterForMainBankAccountRange');

  @override
  int get nextPageCounterForMainBankAccountRange {
    _$nextPageCounterForMainBankAccountRangeAtom.reportRead();
    return super.nextPageCounterForMainBankAccountRange;
  }

  @override
  set nextPageCounterForMainBankAccountRange(int value) {
    _$nextPageCounterForMainBankAccountRangeAtom.reportWrite(value, super.nextPageCounterForMainBankAccountRange, () {
      super.nextPageCounterForMainBankAccountRange = value;
    });
  }

  final _$nextPageIsEmptyForMainBankAccountRangeAtom = Atom(name: '_CompanyMainBankAccountTablePageStore.nextPageIsEmptyForMainBankAccountRange');

  @override
  bool get nextPageIsEmptyForMainBankAccountRange {
    _$nextPageIsEmptyForMainBankAccountRangeAtom.reportRead();
    return super.nextPageIsEmptyForMainBankAccountRange;
  }

  @override
  set nextPageIsEmptyForMainBankAccountRange(bool value) {
    _$nextPageIsEmptyForMainBankAccountRangeAtom.reportWrite(value, super.nextPageIsEmptyForMainBankAccountRange, () {
      super.nextPageIsEmptyForMainBankAccountRange = value;
    });
  }

  final _$getMainBankAccountAsyncAction = AsyncAction('_CompanyMainBankAccountTablePageStore.getMainBankAccount');

  @override
  Future<BankAccountStore> getMainBankAccount(CompanyStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getMainBankAccountAsyncAction.run(() => super.getMainBankAccount(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForMainBankAccountAsyncAction = AsyncAction('_CompanyMainBankAccountTablePageStore.getRangeForMainBankAccount');

  @override
  Future<List<BankAccountStore>> getRangeForMainBankAccount(CompanyStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForMainBankAccountAsyncAction
        .run(() => super.getRangeForMainBankAccount(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setMainBankAccountAsyncAction = AsyncAction('_CompanyMainBankAccountTablePageStore.setMainBankAccount');

  @override
  Future<void> setMainBankAccount(CompanyStore ownerStore, BankAccountStore selectedStore) {
    return _$setMainBankAccountAsyncAction.run(() => super.setMainBankAccount(ownerStore, selectedStore));
  }

  final _$unsetMainBankAccountAsyncAction = AsyncAction('_CompanyMainBankAccountTablePageStore.unsetMainBankAccount');

  @override
  Future<void> unsetMainBankAccount(CompanyStore ownerStore) {
    return _$unsetMainBankAccountAsyncAction.run(() => super.unsetMainBankAccount(ownerStore));
  }

  final _$_CompanyMainBankAccountTablePageStoreActionController = ActionController(name: '_CompanyMainBankAccountTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_CompanyMainBankAccountTablePageStoreActionController.startAction(name: '_CompanyMainBankAccountTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_CompanyMainBankAccountTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_CompanyMainBankAccountTablePageStoreActionController.startAction(name: '_CompanyMainBankAccountTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_CompanyMainBankAccountTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMainBankAccountQueryLimit(double queryLimit) {
    final _$actionInfo =
        _$_CompanyMainBankAccountTablePageStoreActionController.startAction(name: '_CompanyMainBankAccountTablePageStore.setMainBankAccountQueryLimit');
    try {
      return super.setMainBankAccountQueryLimit(queryLimit);
    } finally {
      _$_CompanyMainBankAccountTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void mainBankAccountSetSortRange(CompanyStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo =
        _$_CompanyMainBankAccountTablePageStoreActionController.startAction(name: '_CompanyMainBankAccountTablePageStore.mainBankAccountSetSortRange');
    try {
      return super.mainBankAccountSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_CompanyMainBankAccountTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
mainBankAccountQueryLimit: ${mainBankAccountQueryLimit},
companyMainBankAccountStoreFuture: ${companyMainBankAccountStoreFuture},
companyMainBankAccountStoreRangeFuture: ${companyMainBankAccountStoreRangeFuture},
mainBankAccountSortColumnIndexRange: ${mainBankAccountSortColumnIndexRange},
mainBankAccountSortColumnNameRange: ${mainBankAccountSortColumnNameRange},
mainBankAccountSortAscRange: ${mainBankAccountSortAscRange},
mainBankAccountStoreRangeList: ${mainBankAccountStoreRangeList},
nextPageCounterForMainBankAccountRange: ${nextPageCounterForMainBankAccountRange},
nextPageIsEmptyForMainBankAccountRange: ${nextPageIsEmptyForMainBankAccountRange},
getPlusRowSize: ${getPlusRowSize},
mainBankAccountTableForRangeItemsRangeStart: ${mainBankAccountTableForRangeItemsRangeStart},
mainBankAccountTableForRangeItemsRangeEnd: ${mainBankAccountTableForRangeItemsRangeEnd},
nextButtonEnableForMainBankAccountRange: ${nextButtonEnableForMainBankAccountRange},
previousButtonEnableForMainBankAccountRange: ${previousButtonEnableForMainBankAccountRange}
    ''';
  }
}

mixin _$CompanyMainBankAccountTableDialogStore on _CompanyMainBankAccountTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_CompanyMainBankAccountTableDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_CompanyMainBankAccountTableDialogStore.searchButtonEnabled'))
          .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_CompanyMainBankAccountTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_CompanyMainBankAccountTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_CompanyMainBankAccountTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_CompanyMainBankAccountTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_CompanyMainBankAccountTableDialogStoreActionController = ActionController(name: '_CompanyMainBankAccountTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_CompanyMainBankAccountTableDialogStoreActionController.startAction(name: '_CompanyMainBankAccountTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_CompanyMainBankAccountTableDialogStoreActionController.endAction(_$actionInfo);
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
