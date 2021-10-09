// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_companies.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorECompaniesViewPageStore on _ActorECompaniesViewPageStore, Store {
  Computed<int> _$bankAccountsTableItemsRangeStartComputed;

  @override
  int get bankAccountsTableItemsRangeStart => (_$bankAccountsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeStart, name: '_ActorECompaniesViewPageStore.bankAccountsTableItemsRangeStart'))
      .value;
  Computed<int> _$bankAccountsTableItemsRangeEndComputed;

  @override
  int get bankAccountsTableItemsRangeEnd => (_$bankAccountsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeEnd, name: '_ActorECompaniesViewPageStore.bankAccountsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$bankAccountsTablePreviousEnableComputed;

  @override
  bool get bankAccountsTablePreviousEnable => (_$bankAccountsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTablePreviousEnable, name: '_ActorECompaniesViewPageStore.bankAccountsTablePreviousEnable'))
      .value;
  Computed<bool> _$bankAccountsTableNextEnableComputed;

  @override
  bool get bankAccountsTableNextEnable => (_$bankAccountsTableNextEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTableNextEnable, name: '_ActorECompaniesViewPageStore.bankAccountsTableNextEnable'))
      .value;
  Computed<List<BankAccountStore>> _$bankAccountsTablePagingListComputed;

  @override
  List<BankAccountStore> get bankAccountsTablePagingList => (_$bankAccountsTablePagingListComputed ??=
          Computed<List<BankAccountStore>>(() => super.bankAccountsTablePagingList, name: '_ActorECompaniesViewPageStore.bankAccountsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorECompaniesViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorECompaniesViewPageStore.targetStore');

  @override
  CompanyStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(CompanyStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$bankAccountsQueryLimitAtom = Atom(name: '_ActorECompaniesViewPageStore.bankAccountsQueryLimit');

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

  final _$bankAccountsTablePageNumberAtom = Atom(name: '_ActorECompaniesViewPageStore.bankAccountsTablePageNumber');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_ActorECompaniesViewPageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_ActorECompaniesViewPageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_ActorECompaniesViewPageStore.bankAccountsSortAsc');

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

  final _$bankAccountsSortCompareAtom = Atom(name: '_ActorECompaniesViewPageStore.bankAccountsSortCompare');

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

  final _$companyBankAccountsStoreFutureAtom = Atom(name: '_ActorECompaniesViewPageStore.companyBankAccountsStoreFuture');

  @override
  ObservableFuture<dynamic> get companyBankAccountsStoreFuture {
    _$companyBankAccountsStoreFutureAtom.reportRead();
    return super.companyBankAccountsStoreFuture;
  }

  @override
  set companyBankAccountsStoreFuture(ObservableFuture<dynamic> value) {
    _$companyBankAccountsStoreFutureAtom.reportWrite(value, super.companyBankAccountsStoreFuture, () {
      super.companyBankAccountsStoreFuture = value;
    });
  }

  final _$refreshCompanyAsyncAction = AsyncAction('_ActorECompaniesViewPageStore.refreshCompany');

  @override
  Future<void> refreshCompany(CompanyStore targetStore) {
    return _$refreshCompanyAsyncAction.run(() => super.refreshCompany(targetStore));
  }

  final _$updateCompanyAsyncAction = AsyncAction('_ActorECompaniesViewPageStore.updateCompany');

  @override
  Future<void> updateCompany(CompanyStore newTargetStore, CompanyStore oldTargetStore) {
    return _$updateCompanyAsyncAction.run(() => super.updateCompany(newTargetStore, oldTargetStore));
  }

  final _$deleteCompanyAsyncAction = AsyncAction('_ActorECompaniesViewPageStore.deleteCompany');

  @override
  Future<void> deleteCompany(CompanyStore targetStore) {
    return _$deleteCompanyAsyncAction.run(() => super.deleteCompany(targetStore));
  }

  final _$_ActorECompaniesViewPageStoreActionController = ActionController(name: '_ActorECompaniesViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorECompaniesViewPageStoreActionController.startAction(name: '_ActorECompaniesViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorECompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTableNextPage() {
    final _$actionInfo = _$_ActorECompaniesViewPageStoreActionController.startAction(name: '_ActorECompaniesViewPageStore.bankAccountsTableNextPage');
    try {
      return super.bankAccountsTableNextPage();
    } finally {
      _$_ActorECompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTablePreviousPage() {
    final _$actionInfo = _$_ActorECompaniesViewPageStoreActionController.startAction(name: '_ActorECompaniesViewPageStore.bankAccountsTablePreviousPage');
    try {
      return super.bankAccountsTablePreviousPage();
    } finally {
      _$_ActorECompaniesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CompanyStore store) {
    final _$actionInfo = _$_ActorECompaniesViewPageStoreActionController.startAction(name: '_ActorECompaniesViewPageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorECompaniesViewPageStoreActionController.endAction(_$actionInfo);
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
companyBankAccountsStoreFuture: ${companyBankAccountsStoreFuture},
bankAccountsTableItemsRangeStart: ${bankAccountsTableItemsRangeStart},
bankAccountsTableItemsRangeEnd: ${bankAccountsTableItemsRangeEnd},
bankAccountsTablePreviousEnable: ${bankAccountsTablePreviousEnable},
bankAccountsTableNextEnable: ${bankAccountsTableNextEnable},
bankAccountsTablePagingList: ${bankAccountsTablePagingList}
    ''';
  }
}
