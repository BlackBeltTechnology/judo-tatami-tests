// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_companies.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorECompaniesTablePageStore on _ActorECompaniesTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorECompaniesTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorECompaniesTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorECompaniesTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorECompaniesTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorECompaniesTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorECompaniesTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_ActorECompaniesTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorECompaniesTablePageStore.availableFilterList');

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

  final _$eCompaniesQueryLimitAtom = Atom(name: '_ActorECompaniesTablePageStore.eCompaniesQueryLimit');

  @override
  int get eCompaniesQueryLimit {
    _$eCompaniesQueryLimitAtom.reportRead();
    return super.eCompaniesQueryLimit;
  }

  @override
  set eCompaniesQueryLimit(int value) {
    _$eCompaniesQueryLimitAtom.reportWrite(value, super.eCompaniesQueryLimit, () {
      super.eCompaniesQueryLimit = value;
    });
  }

  final _$eCompaniesStoreListAtom = Atom(name: '_ActorECompaniesTablePageStore.eCompaniesStoreList');

  @override
  List<CompanyStore> get eCompaniesStoreList {
    _$eCompaniesStoreListAtom.reportRead();
    return super.eCompaniesStoreList;
  }

  @override
  set eCompaniesStoreList(List<CompanyStore> value) {
    _$eCompaniesStoreListAtom.reportWrite(value, super.eCompaniesStoreList, () {
      super.eCompaniesStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorECompaniesTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorECompaniesTablePageStore.nextPageIsEmpty');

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

  final _$eCompaniesSortColumnIndexAtom = Atom(name: '_ActorECompaniesTablePageStore.eCompaniesSortColumnIndex');

  @override
  int get eCompaniesSortColumnIndex {
    _$eCompaniesSortColumnIndexAtom.reportRead();
    return super.eCompaniesSortColumnIndex;
  }

  @override
  set eCompaniesSortColumnIndex(int value) {
    _$eCompaniesSortColumnIndexAtom.reportWrite(value, super.eCompaniesSortColumnIndex, () {
      super.eCompaniesSortColumnIndex = value;
    });
  }

  final _$eCompaniesSortColumnNameAtom = Atom(name: '_ActorECompaniesTablePageStore.eCompaniesSortColumnName');

  @override
  String get eCompaniesSortColumnName {
    _$eCompaniesSortColumnNameAtom.reportRead();
    return super.eCompaniesSortColumnName;
  }

  @override
  set eCompaniesSortColumnName(String value) {
    _$eCompaniesSortColumnNameAtom.reportWrite(value, super.eCompaniesSortColumnName, () {
      super.eCompaniesSortColumnName = value;
    });
  }

  final _$eCompaniesSortAscAtom = Atom(name: '_ActorECompaniesTablePageStore.eCompaniesSortAsc');

  @override
  bool get eCompaniesSortAsc {
    _$eCompaniesSortAscAtom.reportRead();
    return super.eCompaniesSortAsc;
  }

  @override
  set eCompaniesSortAsc(bool value) {
    _$eCompaniesSortAscAtom.reportWrite(value, super.eCompaniesSortAsc, () {
      super.eCompaniesSortAsc = value;
    });
  }

  final _$actorECompaniesStoreFutureAtom = Atom(name: '_ActorECompaniesTablePageStore.actorECompaniesStoreFuture');

  @override
  ObservableFuture<dynamic> get actorECompaniesStoreFuture {
    _$actorECompaniesStoreFutureAtom.reportRead();
    return super.actorECompaniesStoreFuture;
  }

  @override
  set actorECompaniesStoreFuture(ObservableFuture<dynamic> value) {
    _$actorECompaniesStoreFutureAtom.reportWrite(value, super.actorECompaniesStoreFuture, () {
      super.actorECompaniesStoreFuture = value;
    });
  }

  final _$createECompaniesAsyncAction = AsyncAction('_ActorECompaniesTablePageStore.createECompanies');

  @override
  Future<CompanyStore> createECompanies(CompanyStore targetStore) {
    return _$createECompaniesAsyncAction.run(() => super.createECompanies(targetStore));
  }

  final _$getECompaniesAsyncAction = AsyncAction('_ActorECompaniesTablePageStore.getECompanies');

  @override
  Future<List<CompanyStore>> getECompanies({int queryLimit, bool isNext}) {
    return _$getECompaniesAsyncAction.run(() => super.getECompanies(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteCompanyAsyncAction = AsyncAction('_ActorECompaniesTablePageStore.deleteCompany');

  @override
  Future<void> deleteCompany(CompanyStore targetStore) {
    return _$deleteCompanyAsyncAction.run(() => super.deleteCompany(targetStore));
  }

  final _$updateCompanyAsyncAction = AsyncAction('_ActorECompaniesTablePageStore.updateCompany');

  @override
  Future<void> updateCompany(CompanyStore newTargetStore) {
    return _$updateCompanyAsyncAction.run(() => super.updateCompany(newTargetStore));
  }

  final _$_ActorECompaniesTablePageStoreActionController = ActionController(name: '_ActorECompaniesTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorECompaniesTablePageStoreActionController.startAction(name: '_ActorECompaniesTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorECompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorECompaniesTablePageStoreActionController.startAction(name: '_ActorECompaniesTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorECompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setECompaniesQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorECompaniesTablePageStoreActionController.startAction(name: '_ActorECompaniesTablePageStore.setECompaniesQueryLimit');
    try {
      return super.setECompaniesQueryLimit(queryLimit);
    } finally {
      _$_ActorECompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void eCompaniesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorECompaniesTablePageStoreActionController.startAction(name: '_ActorECompaniesTablePageStore.eCompaniesSetSort');
    try {
      return super.eCompaniesSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorECompaniesTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
eCompaniesQueryLimit: ${eCompaniesQueryLimit},
eCompaniesStoreList: ${eCompaniesStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
eCompaniesSortColumnIndex: ${eCompaniesSortColumnIndex},
eCompaniesSortColumnName: ${eCompaniesSortColumnName},
eCompaniesSortAsc: ${eCompaniesSortAsc},
actorECompaniesStoreFuture: ${actorECompaniesStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
