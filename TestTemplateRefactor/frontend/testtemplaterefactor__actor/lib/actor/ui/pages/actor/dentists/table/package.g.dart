// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.dentists.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorDentistsTablePageStore on _ActorDentistsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorDentistsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorDentistsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorDentistsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorDentistsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorDentistsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorDentistsTablePageStore.targetStore');

  @override
  DentistStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(DentistStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorDentistsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorDentistsTablePageStore.availableFilterList');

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

  final _$dentistsQueryLimitAtom = Atom(name: '_ActorDentistsTablePageStore.dentistsQueryLimit');

  @override
  int get dentistsQueryLimit {
    _$dentistsQueryLimitAtom.reportRead();
    return super.dentistsQueryLimit;
  }

  @override
  set dentistsQueryLimit(int value) {
    _$dentistsQueryLimitAtom.reportWrite(value, super.dentistsQueryLimit, () {
      super.dentistsQueryLimit = value;
    });
  }

  final _$dentistsStoreListAtom = Atom(name: '_ActorDentistsTablePageStore.dentistsStoreList');

  @override
  List<DentistStore> get dentistsStoreList {
    _$dentistsStoreListAtom.reportRead();
    return super.dentistsStoreList;
  }

  @override
  set dentistsStoreList(List<DentistStore> value) {
    _$dentistsStoreListAtom.reportWrite(value, super.dentistsStoreList, () {
      super.dentistsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorDentistsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorDentistsTablePageStore.nextPageIsEmpty');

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

  final _$dentistsSortColumnIndexAtom = Atom(name: '_ActorDentistsTablePageStore.dentistsSortColumnIndex');

  @override
  int get dentistsSortColumnIndex {
    _$dentistsSortColumnIndexAtom.reportRead();
    return super.dentistsSortColumnIndex;
  }

  @override
  set dentistsSortColumnIndex(int value) {
    _$dentistsSortColumnIndexAtom.reportWrite(value, super.dentistsSortColumnIndex, () {
      super.dentistsSortColumnIndex = value;
    });
  }

  final _$dentistsSortColumnNameAtom = Atom(name: '_ActorDentistsTablePageStore.dentistsSortColumnName');

  @override
  String get dentistsSortColumnName {
    _$dentistsSortColumnNameAtom.reportRead();
    return super.dentistsSortColumnName;
  }

  @override
  set dentistsSortColumnName(String value) {
    _$dentistsSortColumnNameAtom.reportWrite(value, super.dentistsSortColumnName, () {
      super.dentistsSortColumnName = value;
    });
  }

  final _$dentistsSortAscAtom = Atom(name: '_ActorDentistsTablePageStore.dentistsSortAsc');

  @override
  bool get dentistsSortAsc {
    _$dentistsSortAscAtom.reportRead();
    return super.dentistsSortAsc;
  }

  @override
  set dentistsSortAsc(bool value) {
    _$dentistsSortAscAtom.reportWrite(value, super.dentistsSortAsc, () {
      super.dentistsSortAsc = value;
    });
  }

  final _$actorDentistsStoreFutureAtom = Atom(name: '_ActorDentistsTablePageStore.actorDentistsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorDentistsStoreFuture {
    _$actorDentistsStoreFutureAtom.reportRead();
    return super.actorDentistsStoreFuture;
  }

  @override
  set actorDentistsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorDentistsStoreFutureAtom.reportWrite(value, super.actorDentistsStoreFuture, () {
      super.actorDentistsStoreFuture = value;
    });
  }

  final _$createDentistsAsyncAction = AsyncAction('_ActorDentistsTablePageStore.createDentists');

  @override
  Future<DentistStore> createDentists(DentistStore targetStore) {
    return _$createDentistsAsyncAction.run(() => super.createDentists(targetStore));
  }

  final _$getDentistsAsyncAction = AsyncAction('_ActorDentistsTablePageStore.getDentists');

  @override
  Future<List<DentistStore>> getDentists({int queryLimit, bool isNext}) {
    return _$getDentistsAsyncAction.run(() => super.getDentists(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteDentistAsyncAction = AsyncAction('_ActorDentistsTablePageStore.deleteDentist');

  @override
  Future<void> deleteDentist(DentistStore targetStore) {
    return _$deleteDentistAsyncAction.run(() => super.deleteDentist(targetStore));
  }

  final _$updateDentistAsyncAction = AsyncAction('_ActorDentistsTablePageStore.updateDentist');

  @override
  Future<void> updateDentist(DentistStore newTargetStore) {
    return _$updateDentistAsyncAction.run(() => super.updateDentist(newTargetStore));
  }

  final _$_ActorDentistsTablePageStoreActionController = ActionController(name: '_ActorDentistsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorDentistsTablePageStoreActionController.startAction(name: '_ActorDentistsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorDentistsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorDentistsTablePageStoreActionController.startAction(name: '_ActorDentistsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorDentistsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDentistsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorDentistsTablePageStoreActionController.startAction(name: '_ActorDentistsTablePageStore.setDentistsQueryLimit');
    try {
      return super.setDentistsQueryLimit(queryLimit);
    } finally {
      _$_ActorDentistsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void dentistsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorDentistsTablePageStoreActionController.startAction(name: '_ActorDentistsTablePageStore.dentistsSetSort');
    try {
      return super.dentistsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorDentistsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
dentistsQueryLimit: ${dentistsQueryLimit},
dentistsStoreList: ${dentistsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
dentistsSortColumnIndex: ${dentistsSortColumnIndex},
dentistsSortColumnName: ${dentistsSortColumnName},
dentistsSortAsc: ${dentistsSortAsc},
actorDentistsStoreFuture: ${actorDentistsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
