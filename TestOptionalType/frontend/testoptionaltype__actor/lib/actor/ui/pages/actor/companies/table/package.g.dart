// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.companies.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorCompaniesTablePageStore on _ActorCompaniesTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorCompaniesTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorCompaniesTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorCompaniesTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorCompaniesTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorCompaniesTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorCompaniesTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_ActorCompaniesTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorCompaniesTablePageStore.availableFilterList');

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

  final _$companiesQueryLimitAtom = Atom(name: '_ActorCompaniesTablePageStore.companiesQueryLimit');

  @override
  int get companiesQueryLimit {
    _$companiesQueryLimitAtom.reportRead();
    return super.companiesQueryLimit;
  }

  @override
  set companiesQueryLimit(int value) {
    _$companiesQueryLimitAtom.reportWrite(value, super.companiesQueryLimit, () {
      super.companiesQueryLimit = value;
    });
  }

  final _$companiesStoreListAtom = Atom(name: '_ActorCompaniesTablePageStore.companiesStoreList');

  @override
  List<CompanyInfoStore> get companiesStoreList {
    _$companiesStoreListAtom.reportRead();
    return super.companiesStoreList;
  }

  @override
  set companiesStoreList(List<CompanyInfoStore> value) {
    _$companiesStoreListAtom.reportWrite(value, super.companiesStoreList, () {
      super.companiesStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorCompaniesTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorCompaniesTablePageStore.nextPageIsEmpty');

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

  final _$companiesSortColumnIndexAtom = Atom(name: '_ActorCompaniesTablePageStore.companiesSortColumnIndex');

  @override
  int get companiesSortColumnIndex {
    _$companiesSortColumnIndexAtom.reportRead();
    return super.companiesSortColumnIndex;
  }

  @override
  set companiesSortColumnIndex(int value) {
    _$companiesSortColumnIndexAtom.reportWrite(value, super.companiesSortColumnIndex, () {
      super.companiesSortColumnIndex = value;
    });
  }

  final _$companiesSortColumnNameAtom = Atom(name: '_ActorCompaniesTablePageStore.companiesSortColumnName');

  @override
  String get companiesSortColumnName {
    _$companiesSortColumnNameAtom.reportRead();
    return super.companiesSortColumnName;
  }

  @override
  set companiesSortColumnName(String value) {
    _$companiesSortColumnNameAtom.reportWrite(value, super.companiesSortColumnName, () {
      super.companiesSortColumnName = value;
    });
  }

  final _$companiesSortAscAtom = Atom(name: '_ActorCompaniesTablePageStore.companiesSortAsc');

  @override
  bool get companiesSortAsc {
    _$companiesSortAscAtom.reportRead();
    return super.companiesSortAsc;
  }

  @override
  set companiesSortAsc(bool value) {
    _$companiesSortAscAtom.reportWrite(value, super.companiesSortAsc, () {
      super.companiesSortAsc = value;
    });
  }

  final _$actorCompaniesStoreFutureAtom = Atom(name: '_ActorCompaniesTablePageStore.actorCompaniesStoreFuture');

  @override
  ObservableFuture<dynamic> get actorCompaniesStoreFuture {
    _$actorCompaniesStoreFutureAtom.reportRead();
    return super.actorCompaniesStoreFuture;
  }

  @override
  set actorCompaniesStoreFuture(ObservableFuture<dynamic> value) {
    _$actorCompaniesStoreFutureAtom.reportWrite(value, super.actorCompaniesStoreFuture, () {
      super.actorCompaniesStoreFuture = value;
    });
  }

  final _$createCompaniesAsyncAction = AsyncAction('_ActorCompaniesTablePageStore.createCompanies');

  @override
  Future<CompanyInfoStore> createCompanies(CompanyInfoStore targetStore) {
    return _$createCompaniesAsyncAction.run(() => super.createCompanies(targetStore));
  }

  final _$getCompaniesAsyncAction = AsyncAction('_ActorCompaniesTablePageStore.getCompanies');

  @override
  Future<List<CompanyInfoStore>> getCompanies({int queryLimit, bool isNext}) {
    return _$getCompaniesAsyncAction.run(() => super.getCompanies(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteCompanyInfoAsyncAction = AsyncAction('_ActorCompaniesTablePageStore.deleteCompanyInfo');

  @override
  Future<void> deleteCompanyInfo(CompanyInfoStore targetStore) {
    return _$deleteCompanyInfoAsyncAction.run(() => super.deleteCompanyInfo(targetStore));
  }

  final _$updateCompanyInfoAsyncAction = AsyncAction('_ActorCompaniesTablePageStore.updateCompanyInfo');

  @override
  Future<void> updateCompanyInfo(CompanyInfoStore newTargetStore) {
    return _$updateCompanyInfoAsyncAction.run(() => super.updateCompanyInfo(newTargetStore));
  }

  final _$_ActorCompaniesTablePageStoreActionController = ActionController(name: '_ActorCompaniesTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorCompaniesTablePageStoreActionController.startAction(name: '_ActorCompaniesTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorCompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorCompaniesTablePageStoreActionController.startAction(name: '_ActorCompaniesTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorCompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCompaniesQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorCompaniesTablePageStoreActionController.startAction(name: '_ActorCompaniesTablePageStore.setCompaniesQueryLimit');
    try {
      return super.setCompaniesQueryLimit(queryLimit);
    } finally {
      _$_ActorCompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void companiesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorCompaniesTablePageStoreActionController.startAction(name: '_ActorCompaniesTablePageStore.companiesSetSort');
    try {
      return super.companiesSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorCompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
companiesQueryLimit: ${companiesQueryLimit},
companiesStoreList: ${companiesStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
companiesSortColumnIndex: ${companiesSortColumnIndex},
companiesSortColumnName: ${companiesSortColumnName},
companiesSortAsc: ${companiesSortAsc},
actorCompaniesStoreFuture: ${actorCompaniesStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
