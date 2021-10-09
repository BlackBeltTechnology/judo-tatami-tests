// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_companies.create;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorECompaniesCreatePageStore on _ActorECompaniesCreatePageStore, Store {
  Computed<int> _$bankAccountsTableItemsRangeStartComputed;

  @override
  int get bankAccountsTableItemsRangeStart => (_$bankAccountsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeStart, name: '_ActorECompaniesCreatePageStore.bankAccountsTableItemsRangeStart'))
      .value;
  Computed<int> _$bankAccountsTableItemsRangeEndComputed;

  @override
  int get bankAccountsTableItemsRangeEnd => (_$bankAccountsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.bankAccountsTableItemsRangeEnd, name: '_ActorECompaniesCreatePageStore.bankAccountsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$bankAccountsTablePreviousEnableComputed;

  @override
  bool get bankAccountsTablePreviousEnable => (_$bankAccountsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTablePreviousEnable, name: '_ActorECompaniesCreatePageStore.bankAccountsTablePreviousEnable'))
      .value;
  Computed<bool> _$bankAccountsTableNextEnableComputed;

  @override
  bool get bankAccountsTableNextEnable => (_$bankAccountsTableNextEnableComputed ??=
          Computed<bool>(() => super.bankAccountsTableNextEnable, name: '_ActorECompaniesCreatePageStore.bankAccountsTableNextEnable'))
      .value;
  Computed<List<BankAccountStore>> _$bankAccountsTablePagingListComputed;

  @override
  List<BankAccountStore> get bankAccountsTablePagingList => (_$bankAccountsTablePagingListComputed ??=
          Computed<List<BankAccountStore>>(() => super.bankAccountsTablePagingList, name: '_ActorECompaniesCreatePageStore.bankAccountsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorECompaniesCreatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorECompaniesCreatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorECompaniesCreatePageStore.validationAttributeErrorMessageMap');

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

  final _$bankAccountsQueryLimitAtom = Atom(name: '_ActorECompaniesCreatePageStore.bankAccountsQueryLimit');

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

  final _$bankAccountsTablePageNumberAtom = Atom(name: '_ActorECompaniesCreatePageStore.bankAccountsTablePageNumber');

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

  final _$bankAccountsSortColumnIndexAtom = Atom(name: '_ActorECompaniesCreatePageStore.bankAccountsSortColumnIndex');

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

  final _$bankAccountsSortColumnNameAtom = Atom(name: '_ActorECompaniesCreatePageStore.bankAccountsSortColumnName');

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

  final _$bankAccountsSortAscAtom = Atom(name: '_ActorECompaniesCreatePageStore.bankAccountsSortAsc');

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

  final _$bankAccountsSortCompareAtom = Atom(name: '_ActorECompaniesCreatePageStore.bankAccountsSortCompare');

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

  final _$companyBankAccountsStoreFutureAtom = Atom(name: '_ActorECompaniesCreatePageStore.companyBankAccountsStoreFuture');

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

  final _$getDefaultsAsyncAction = AsyncAction('_ActorECompaniesCreatePageStore.getDefaults');

  @override
  Future<CompanyStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$validateAsyncAction = AsyncAction('_ActorECompaniesCreatePageStore.validate');

  @override
  Future<CompanyStore> validate(CompanyStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_ActorECompaniesCreatePageStoreActionController = ActionController(name: '_ActorECompaniesCreatePageStore');

  @override
  void bankAccountsTableNextPage() {
    final _$actionInfo = _$_ActorECompaniesCreatePageStoreActionController.startAction(name: '_ActorECompaniesCreatePageStore.bankAccountsTableNextPage');
    try {
      return super.bankAccountsTableNextPage();
    } finally {
      _$_ActorECompaniesCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsTablePreviousPage() {
    final _$actionInfo = _$_ActorECompaniesCreatePageStoreActionController.startAction(name: '_ActorECompaniesCreatePageStore.bankAccountsTablePreviousPage');
    try {
      return super.bankAccountsTablePreviousPage();
    } finally {
      _$_ActorECompaniesCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CompanyStore store) {
    final _$actionInfo = _$_ActorECompaniesCreatePageStoreActionController.startAction(name: '_ActorECompaniesCreatePageStore.bankAccountsSetSort');
    try {
      return super.bankAccountsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorECompaniesCreatePageStoreActionController.endAction(_$actionInfo);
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
