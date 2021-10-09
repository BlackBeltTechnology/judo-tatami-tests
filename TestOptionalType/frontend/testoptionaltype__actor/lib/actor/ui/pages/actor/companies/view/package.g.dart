// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.companies.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorCompaniesViewPageStore on _ActorCompaniesViewPageStore, Store {
  Computed<int> _$bankAccountsTableItemsRangeStartComputed;

  @override
  int get bankAccountsTableItemsRangeStart => (_$bankAccountsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeStart, name: '_ActorCompaniesViewPageStore.bankAccountsTableItemsRangeStart'))
      .value;
  Computed<int> _$bankAccountsTableItemsRangeEndComputed;

  @override
  int get bankAccountsTableItemsRangeEnd => (_$bankAccountsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeEnd, name: '_ActorCompaniesViewPageStore.bankAccountsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$bankAccountsTablePreviousEnableComputed;

  @override
  bool get bankAccountsTablePreviousEnable => (_$bankAccountsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTablePreviousEnable, name: '_ActorCompaniesViewPageStore.bankAccountsTablePreviousEnable'))
      .value;
  Computed<bool> _$bankAccountsTableNextEnableComputed;

  @override
  bool get bankAccountsTableNextEnable => (_$bankAccountsTableNextEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTableNextEnable, name: '_ActorCompaniesViewPageStore.bankAccountsTableNextEnable'))
      .value;
  Computed<List<BankAccountInfoStore>> _$bankAccountsTablePagingListComputed;

  @override
  List<BankAccountInfoStore> get bankAccountsTablePagingList => (_$bankAccountsTablePagingListComputed ??=
          Computed<List<BankAccountInfoStore>>(() => super.bankAccountsTablePagingList, name: '_ActorCompaniesViewPageStore.bankAccountsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorCompaniesViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorCompaniesViewPageStore.targetStore');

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

  final _$bankAccountsQueryLimitAtom = Atom(name: '_ActorCompaniesViewPageStore.bankAccountsQueryLimit');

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

  final _$bankAccountsTablePageNumberAtom = Atom(name: '_ActorCompaniesViewPageStore.bankAccountsTablePageNumber');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_ActorCompaniesViewPageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_ActorCompaniesViewPageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_ActorCompaniesViewPageStore.bankAccountsSortAsc');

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

  final _$bankAccountsSortCompareAtom = Atom(name: '_ActorCompaniesViewPageStore.bankAccountsSortCompare');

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

  final _$companyInfoBankAccountsStoreFutureAtom = Atom(name: '_ActorCompaniesViewPageStore.companyInfoBankAccountsStoreFuture');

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

  final _$companyInfoMainAccountStoreFutureAtom = Atom(name: '_ActorCompaniesViewPageStore.companyInfoMainAccountStoreFuture');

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

  final _$refreshCompanyInfoAsyncAction = AsyncAction('_ActorCompaniesViewPageStore.refreshCompanyInfo');

  @override
  Future<void> refreshCompanyInfo(CompanyInfoStore targetStore) {
    return _$refreshCompanyInfoAsyncAction.run(() => super.refreshCompanyInfo(targetStore));
  }

  final _$updateCompanyInfoAsyncAction = AsyncAction('_ActorCompaniesViewPageStore.updateCompanyInfo');

  @override
  Future<void> updateCompanyInfo(CompanyInfoStore newTargetStore, CompanyInfoStore oldTargetStore) {
    return _$updateCompanyInfoAsyncAction.run(() => super.updateCompanyInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteCompanyInfoAsyncAction = AsyncAction('_ActorCompaniesViewPageStore.deleteCompanyInfo');

  @override
  Future<void> deleteCompanyInfo(CompanyInfoStore targetStore) {
    return _$deleteCompanyInfoAsyncAction.run(() => super.deleteCompanyInfo(targetStore));
  }

  final _$testOptionalTypeCompanyInfoInitAsyncAction = AsyncAction('_ActorCompaniesViewPageStore.testOptionalTypeCompanyInfoInit');

  @override
  Future<void> testOptionalTypeCompanyInfoInit() {
    return _$testOptionalTypeCompanyInfoInitAsyncAction.run(() => super.testOptionalTypeCompanyInfoInit());
  }

  final _$_ActorCompaniesViewPageStoreActionController = ActionController(name: '_ActorCompaniesViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorCompaniesViewPageStoreActionController.startAction(name: '_ActorCompaniesViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorCompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTableNextPage() {
    final _$actionInfo = _$_ActorCompaniesViewPageStoreActionController.startAction(name: '_ActorCompaniesViewPageStore.bankAccountsTableNextPage');
    try {
      return super.bankAccountsTableNextPage();
    } finally {
      _$_ActorCompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTablePreviousPage() {
    final _$actionInfo = _$_ActorCompaniesViewPageStoreActionController.startAction(name: '_ActorCompaniesViewPageStore.bankAccountsTablePreviousPage');
    try {
      return super.bankAccountsTablePreviousPage();
    } finally {
      _$_ActorCompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CompanyInfoStore store) {
    final _$actionInfo = _$_ActorCompaniesViewPageStoreActionController.startAction(name: '_ActorCompaniesViewPageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorCompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
bankAccountsQueryLimit: ${bankAccountsQueryLimit},
bankAccountsTablePageNumber: ${bankAccountsTablePageNumber},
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
bankAccountsTablePagingList: ${bankAccountsTablePagingList}
    ''';
  }
}
