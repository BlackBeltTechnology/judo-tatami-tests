// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.companies.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorCompaniesUpdatePageStore on _ActorCompaniesUpdatePageStore, Store {
  Computed<int> _$bankAccountsTableItemsRangeStartComputed;

  @override
  int get bankAccountsTableItemsRangeStart => (_$bankAccountsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeStart, name: '_ActorCompaniesUpdatePageStore.bankAccountsTableItemsRangeStart'))
      .value;
  Computed<int> _$bankAccountsTableItemsRangeEndComputed;

  @override
  int get bankAccountsTableItemsRangeEnd => (_$bankAccountsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeEnd, name: '_ActorCompaniesUpdatePageStore.bankAccountsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$bankAccountsTablePreviousEnableComputed;

  @override
  bool get bankAccountsTablePreviousEnable => (_$bankAccountsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTablePreviousEnable, name: '_ActorCompaniesUpdatePageStore.bankAccountsTablePreviousEnable'))
      .value;
  Computed<bool> _$bankAccountsTableNextEnableComputed;

  @override
  bool get bankAccountsTableNextEnable => (_$bankAccountsTableNextEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTableNextEnable, name: '_ActorCompaniesUpdatePageStore.bankAccountsTableNextEnable'))
      .value;
  Computed<List<BankAccountInfoStore>> _$bankAccountsTablePagingListComputed;

  @override
  List<BankAccountInfoStore> get bankAccountsTablePagingList => (_$bankAccountsTablePagingListComputed ??=
          Computed<List<BankAccountInfoStore>>(() => super.bankAccountsTablePagingList, name: '_ActorCompaniesUpdatePageStore.bankAccountsTablePagingList'))
      .value;
  Computed<int> _$mainAccountTableForRangeItemsRangeStartComputed;

  @override
  int get mainAccountTableForRangeItemsRangeStart => (_$mainAccountTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.mainAccountTableForRangeItemsRangeStart, name: '_ActorCompaniesUpdatePageStore.mainAccountTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$mainAccountTableForRangeItemsRangeEndComputed;

  @override
  int get mainAccountTableForRangeItemsRangeEnd => (_$mainAccountTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.mainAccountTableForRangeItemsRangeEnd, name: '_ActorCompaniesUpdatePageStore.mainAccountTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForMainAccountRangeComputed;

  @override
  bool get nextButtonEnableForMainAccountRange => (_$nextButtonEnableForMainAccountRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForMainAccountRange, name: '_ActorCompaniesUpdatePageStore.nextButtonEnableForMainAccountRange'))
      .value;
  Computed<bool> _$previousButtonEnableForMainAccountRangeComputed;

  @override
  bool get previousButtonEnableForMainAccountRange => (_$previousButtonEnableForMainAccountRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForMainAccountRange, name: '_ActorCompaniesUpdatePageStore.previousButtonEnableForMainAccountRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorCompaniesUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorCompaniesUpdatePageStore.targetStore');

  @override
  CompanyInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(CompanyInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorCompaniesUpdatePageStore.validationAttributeErrorMessageMap');

  @override
  ObservableMap<String, ErrorMessage> get validationAttributeErrorMessageMap {
    _$validationAttributeErrorMessageMapAtom.reportRead();
    return super.validationAttributeErrorMessageMap;
  }

  @override
  set validationAttributeErrorMessageMap(ObservableMap<String, ErrorMessage> value) {
    _$validationAttributeErrorMessageMapAtom.reportWrite(value, super.validationAttributeErrorMessageMap, () {
      super.validationAttributeErrorMessageMap = value;
    });
  }

  final _$bankAccountsQueryLimitAtom = Atom(name: '_ActorCompaniesUpdatePageStore.bankAccountsQueryLimit');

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

  final _$bankAccountsTablePageNumberAtom = Atom(name: '_ActorCompaniesUpdatePageStore.bankAccountsTablePageNumber');

  @override
  int get bankAccountsTablePageNumber {
    _$bankAccountsTablePageNumberAtom.reportRead();
    return super.bankAccountsTablePageNumber;
  }

  @override
  set bankAccountsTablePageNumber(int value) {
    _$bankAccountsTablePageNumberAtom.reportWrite(value, super.bankAccountsTablePageNumber, () {
      super.bankAccountsTablePageNumber = value;
    });
  }

  final _$mainAccountQueryLimitAtom = Atom(name: '_ActorCompaniesUpdatePageStore.mainAccountQueryLimit');

  @override
  int get mainAccountQueryLimit {
    _$mainAccountQueryLimitAtom.reportRead();
    return super.mainAccountQueryLimit;
  }

  @override
  set mainAccountQueryLimit(int value) {
    _$mainAccountQueryLimitAtom.reportWrite(value, super.mainAccountQueryLimit, () {
      super.mainAccountQueryLimit = value;
    });
  }

  final _$companyInfoMainAccountStoreRangeFutureAtom = Atom(name: '_ActorCompaniesUpdatePageStore.companyInfoMainAccountStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get companyInfoMainAccountStoreRangeFuture {
    _$companyInfoMainAccountStoreRangeFutureAtom.reportRead();
    return super.companyInfoMainAccountStoreRangeFuture;
  }

  @override
  set companyInfoMainAccountStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$companyInfoMainAccountStoreRangeFutureAtom.reportWrite(value, super.companyInfoMainAccountStoreRangeFuture, () {
      super.companyInfoMainAccountStoreRangeFuture = value;
    });
  }

  final _$mainAccountSortColumnIndexRangeAtom = Atom(name: '_ActorCompaniesUpdatePageStore.mainAccountSortColumnIndexRange');

  @override
  int get mainAccountSortColumnIndexRange {
    _$mainAccountSortColumnIndexRangeAtom.reportRead();
    return super.mainAccountSortColumnIndexRange;
  }

  @override
  set mainAccountSortColumnIndexRange(int value) {
    _$mainAccountSortColumnIndexRangeAtom.reportWrite(value, super.mainAccountSortColumnIndexRange, () {
      super.mainAccountSortColumnIndexRange = value;
    });
  }

  final _$mainAccountSortColumnNameRangeAtom = Atom(name: '_ActorCompaniesUpdatePageStore.mainAccountSortColumnNameRange');

  @override
  String get mainAccountSortColumnNameRange {
    _$mainAccountSortColumnNameRangeAtom.reportRead();
    return super.mainAccountSortColumnNameRange;
  }

  @override
  set mainAccountSortColumnNameRange(String value) {
    _$mainAccountSortColumnNameRangeAtom.reportWrite(value, super.mainAccountSortColumnNameRange, () {
      super.mainAccountSortColumnNameRange = value;
    });
  }

  final _$mainAccountSortAscRangeAtom = Atom(name: '_ActorCompaniesUpdatePageStore.mainAccountSortAscRange');

  @override
  bool get mainAccountSortAscRange {
    _$mainAccountSortAscRangeAtom.reportRead();
    return super.mainAccountSortAscRange;
  }

  @override
  set mainAccountSortAscRange(bool value) {
    _$mainAccountSortAscRangeAtom.reportWrite(value, super.mainAccountSortAscRange, () {
      super.mainAccountSortAscRange = value;
    });
  }

  final _$mainAccountStoreRangeListAtom = Atom(name: '_ActorCompaniesUpdatePageStore.mainAccountStoreRangeList');

  @override
  List<BankAccountInfoStore> get mainAccountStoreRangeList {
    _$mainAccountStoreRangeListAtom.reportRead();
    return super.mainAccountStoreRangeList;
  }

  @override
  set mainAccountStoreRangeList(List<BankAccountInfoStore> value) {
    _$mainAccountStoreRangeListAtom.reportWrite(value, super.mainAccountStoreRangeList, () {
      super.mainAccountStoreRangeList = value;
    });
  }

  final _$nextPageCounterForMainAccountRangeAtom = Atom(name: '_ActorCompaniesUpdatePageStore.nextPageCounterForMainAccountRange');

  @override
  int get nextPageCounterForMainAccountRange {
    _$nextPageCounterForMainAccountRangeAtom.reportRead();
    return super.nextPageCounterForMainAccountRange;
  }

  @override
  set nextPageCounterForMainAccountRange(int value) {
    _$nextPageCounterForMainAccountRangeAtom.reportWrite(value, super.nextPageCounterForMainAccountRange, () {
      super.nextPageCounterForMainAccountRange = value;
    });
  }

  final _$nextPageIsEmptyForMainAccountRangeAtom = Atom(name: '_ActorCompaniesUpdatePageStore.nextPageIsEmptyForMainAccountRange');

  @override
  bool get nextPageIsEmptyForMainAccountRange {
    _$nextPageIsEmptyForMainAccountRangeAtom.reportRead();
    return super.nextPageIsEmptyForMainAccountRange;
  }

  @override
  set nextPageIsEmptyForMainAccountRange(bool value) {
    _$nextPageIsEmptyForMainAccountRangeAtom.reportWrite(value, super.nextPageIsEmptyForMainAccountRange, () {
      super.nextPageIsEmptyForMainAccountRange = value;
    });
  }

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_ActorCompaniesUpdatePageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_ActorCompaniesUpdatePageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_ActorCompaniesUpdatePageStore.bankAccountsSortAsc');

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

  final _$bankAccountsSortCompareAtom = Atom(name: '_ActorCompaniesUpdatePageStore.bankAccountsSortCompare');

  @override
  Comparator<dynamic> get bankAccountsSortCompare {
    _$bankAccountsSortCompareAtom.reportRead();
    return super.bankAccountsSortCompare;
  }

  @override
  set bankAccountsSortCompare(Comparator<dynamic> value) {
    _$bankAccountsSortCompareAtom.reportWrite(value, super.bankAccountsSortCompare, () {
      super.bankAccountsSortCompare = value;
    });
  }

  final _$companyInfoBankAccountsStoreFutureAtom = Atom(name: '_ActorCompaniesUpdatePageStore.companyInfoBankAccountsStoreFuture');

  @override
  ObservableFuture<dynamic> get companyInfoBankAccountsStoreFuture {
    _$companyInfoBankAccountsStoreFutureAtom.reportRead();
    return super.companyInfoBankAccountsStoreFuture;
  }

  @override
  set companyInfoBankAccountsStoreFuture(ObservableFuture<dynamic> value) {
    _$companyInfoBankAccountsStoreFutureAtom.reportWrite(value, super.companyInfoBankAccountsStoreFuture, () {
      super.companyInfoBankAccountsStoreFuture = value;
    });
  }

  final _$companyInfoMainAccountStoreFutureAtom = Atom(name: '_ActorCompaniesUpdatePageStore.companyInfoMainAccountStoreFuture');

  @override
  ObservableFuture<dynamic> get companyInfoMainAccountStoreFuture {
    _$companyInfoMainAccountStoreFutureAtom.reportRead();
    return super.companyInfoMainAccountStoreFuture;
  }

  @override
  set companyInfoMainAccountStoreFuture(ObservableFuture<dynamic> value) {
    _$companyInfoMainAccountStoreFutureAtom.reportWrite(value, super.companyInfoMainAccountStoreFuture, () {
      super.companyInfoMainAccountStoreFuture = value;
    });
  }

  final _$refreshCompanyInfoAsyncAction = AsyncAction('_ActorCompaniesUpdatePageStore.refreshCompanyInfo');

  @override
  Future<void> refreshCompanyInfo(CompanyInfoStore targetStore) {
    return _$refreshCompanyInfoAsyncAction.run(() => super.refreshCompanyInfo(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorCompaniesUpdatePageStore.validate');

  @override
  Future<CompanyInfoStore> validate(CompanyInfoStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$getRangeForMainAccountAsyncAction = AsyncAction('_ActorCompaniesUpdatePageStore.getRangeForMainAccount');

  @override
  Future<List<BankAccountInfoStore>> getRangeForMainAccount(CompanyInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForMainAccountAsyncAction
        .run(() => super.getRangeForMainAccount(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setMainAccountAsyncAction = AsyncAction('_ActorCompaniesUpdatePageStore.setMainAccount');

  @override
  Future<void> setMainAccount(CompanyInfoStore ownerStore, BankAccountInfoStore selectedStore) {
    return _$setMainAccountAsyncAction.run(() => super.setMainAccount(ownerStore, selectedStore));
  }

  final _$unsetMainAccountAsyncAction = AsyncAction('_ActorCompaniesUpdatePageStore.unsetMainAccount');

  @override
  Future<void> unsetMainAccount(CompanyInfoStore ownerStore) {
    return _$unsetMainAccountAsyncAction.run(() => super.unsetMainAccount(ownerStore));
  }

  final _$_ActorCompaniesUpdatePageStoreActionController = ActionController(name: '_ActorCompaniesUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorCompaniesUpdatePageStoreActionController.startAction(name: '_ActorCompaniesUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorCompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTableNextPage() {
    final _$actionInfo = _$_ActorCompaniesUpdatePageStoreActionController.startAction(name: '_ActorCompaniesUpdatePageStore.bankAccountsTableNextPage');
    try {
      return super.bankAccountsTableNextPage();
    } finally {
      _$_ActorCompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTablePreviousPage() {
    final _$actionInfo = _$_ActorCompaniesUpdatePageStoreActionController.startAction(name: '_ActorCompaniesUpdatePageStore.bankAccountsTablePreviousPage');
    try {
      return super.bankAccountsTablePreviousPage();
    } finally {
      _$_ActorCompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void mainAccountSetSortRange(CompanyInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_ActorCompaniesUpdatePageStoreActionController.startAction(name: '_ActorCompaniesUpdatePageStore.mainAccountSetSortRange');
    try {
      return super.mainAccountSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_ActorCompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CompanyInfoStore store) {
    final _$actionInfo = _$_ActorCompaniesUpdatePageStoreActionController.startAction(name: '_ActorCompaniesUpdatePageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorCompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
bankAccountsQueryLimit: ${bankAccountsQueryLimit},
bankAccountsTablePageNumber: ${bankAccountsTablePageNumber},
mainAccountQueryLimit: ${mainAccountQueryLimit},
companyInfoMainAccountStoreRangeFuture: ${companyInfoMainAccountStoreRangeFuture},
mainAccountSortColumnIndexRange: ${mainAccountSortColumnIndexRange},
mainAccountSortColumnNameRange: ${mainAccountSortColumnNameRange},
mainAccountSortAscRange: ${mainAccountSortAscRange},
mainAccountStoreRangeList: ${mainAccountStoreRangeList},
nextPageCounterForMainAccountRange: ${nextPageCounterForMainAccountRange},
nextPageIsEmptyForMainAccountRange: ${nextPageIsEmptyForMainAccountRange},
bankAccountsSortColumnIndex: ${bankAccountsSortColumnIndex},
bankAccountsSortColumnName: ${bankAccountsSortColumnName},
bankAccountsSortAsc: ${bankAccountsSortAsc},
bankAccountsSortCompare: ${bankAccountsSortCompare},
companyInfoBankAccountsStoreFuture: ${companyInfoBankAccountsStoreFuture},
companyInfoMainAccountStoreFuture: ${companyInfoMainAccountStoreFuture},
bankAccountsTableItemsRangeStart: ${bankAccountsTableItemsRangeStart},
bankAccountsTableItemsRangeEnd: ${bankAccountsTableItemsRangeEnd},
bankAccountsTablePreviousEnable: ${bankAccountsTablePreviousEnable},
bankAccountsTableNextEnable: ${bankAccountsTableNextEnable},
bankAccountsTablePagingList: ${bankAccountsTablePagingList},
mainAccountTableForRangeItemsRangeStart: ${mainAccountTableForRangeItemsRangeStart},
mainAccountTableForRangeItemsRangeEnd: ${mainAccountTableForRangeItemsRangeEnd},
nextButtonEnableForMainAccountRange: ${nextButtonEnableForMainAccountRange},
previousButtonEnableForMainAccountRange: ${previousButtonEnableForMainAccountRange}
    ''';
  }
}

mixin _$ActorCompaniesUpdateMainAccountDialogStore on _ActorCompaniesUpdateMainAccountDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_ActorCompaniesUpdateMainAccountDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled => (_$searchButtonEnabledComputed ??=
          Computed<bool>(() => super.searchButtonEnabled, name: '_ActorCompaniesUpdateMainAccountDialogStore.searchButtonEnabled'))
      .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_ActorCompaniesUpdateMainAccountDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_ActorCompaniesUpdateMainAccountDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_ActorCompaniesUpdateMainAccountDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_ActorCompaniesUpdateMainAccountDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_ActorCompaniesUpdateMainAccountDialogStoreActionController = ActionController(name: '_ActorCompaniesUpdateMainAccountDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_ActorCompaniesUpdateMainAccountDialogStoreActionController.startAction(name: '_ActorCompaniesUpdateMainAccountDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorCompaniesUpdateMainAccountDialogStoreActionController.endAction(_$actionInfo);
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
