// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_companies.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorECompaniesUpdatePageStore on _ActorECompaniesUpdatePageStore, Store {
  Computed<int> _$bankAccountsTableItemsRangeStartComputed;

  @override
  int get bankAccountsTableItemsRangeStart => (_$bankAccountsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeStart, name: '_ActorECompaniesUpdatePageStore.bankAccountsTableItemsRangeStart'))
      .value;
  Computed<int> _$bankAccountsTableItemsRangeEndComputed;

  @override
  int get bankAccountsTableItemsRangeEnd => (_$bankAccountsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeEnd, name: '_ActorECompaniesUpdatePageStore.bankAccountsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$bankAccountsTablePreviousEnableComputed;

  @override
  bool get bankAccountsTablePreviousEnable => (_$bankAccountsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTablePreviousEnable, name: '_ActorECompaniesUpdatePageStore.bankAccountsTablePreviousEnable'))
      .value;
  Computed<bool> _$bankAccountsTableNextEnableComputed;

  @override
  bool get bankAccountsTableNextEnable => (_$bankAccountsTableNextEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTableNextEnable, name: '_ActorECompaniesUpdatePageStore.bankAccountsTableNextEnable'))
      .value;
  Computed<List<BankAccountStore>> _$bankAccountsTablePagingListComputed;

  @override
  List<BankAccountStore> get bankAccountsTablePagingList => (_$bankAccountsTablePagingListComputed ??=
          Computed<List<BankAccountStore>>(() => super.bankAccountsTablePagingList, name: '_ActorECompaniesUpdatePageStore.bankAccountsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorECompaniesUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorECompaniesUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorECompaniesUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$bankAccountsQueryLimitAtom = Atom(name: '_ActorECompaniesUpdatePageStore.bankAccountsQueryLimit');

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

  final _$bankAccountsTablePageNumberAtom = Atom(name: '_ActorECompaniesUpdatePageStore.bankAccountsTablePageNumber');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_ActorECompaniesUpdatePageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_ActorECompaniesUpdatePageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_ActorECompaniesUpdatePageStore.bankAccountsSortAsc');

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

  final _$bankAccountsSortCompareAtom = Atom(name: '_ActorECompaniesUpdatePageStore.bankAccountsSortCompare');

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

  final _$companyBankAccountsStoreFutureAtom = Atom(name: '_ActorECompaniesUpdatePageStore.companyBankAccountsStoreFuture');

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

  final _$refreshCompanyAsyncAction = AsyncAction('_ActorECompaniesUpdatePageStore.refreshCompany');

  @override
  Future<void> refreshCompany(CompanyStore targetStore) {
    return _$refreshCompanyAsyncAction.run(() => super.refreshCompany(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorECompaniesUpdatePageStore.validate');

  @override
  Future<CompanyStore> validate(CompanyStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_ActorECompaniesUpdatePageStoreActionController = ActionController(name: '_ActorECompaniesUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorECompaniesUpdatePageStoreActionController.startAction(name: '_ActorECompaniesUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorECompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTableNextPage() {
    final _$actionInfo = _$_ActorECompaniesUpdatePageStoreActionController.startAction(name: '_ActorECompaniesUpdatePageStore.bankAccountsTableNextPage');
    try {
      return super.bankAccountsTableNextPage();
    } finally {
      _$_ActorECompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTablePreviousPage() {
    final _$actionInfo = _$_ActorECompaniesUpdatePageStoreActionController.startAction(name: '_ActorECompaniesUpdatePageStore.bankAccountsTablePreviousPage');
    try {
      return super.bankAccountsTablePreviousPage();
    } finally {
      _$_ActorECompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CompanyStore store) {
    final _$actionInfo = _$_ActorECompaniesUpdatePageStoreActionController.startAction(name: '_ActorECompaniesUpdatePageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorECompaniesUpdatePageStoreActionController.endAction(_$actionInfo);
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
