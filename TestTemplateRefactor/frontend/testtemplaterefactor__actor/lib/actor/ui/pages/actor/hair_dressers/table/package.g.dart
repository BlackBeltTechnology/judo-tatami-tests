// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.hair_dressers.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorHairDressersTablePageStore on _ActorHairDressersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorHairDressersTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorHairDressersTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorHairDressersTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorHairDressersTablePageStore.previousButtonEnable'))
          .value;

  final _$errorMessageAtom = Atom(name: '_ActorHairDressersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorHairDressersTablePageStore.targetStore');

  @override
  HairDresserStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(HairDresserStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorHairDressersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorHairDressersTablePageStore.availableFilterList');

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

  final _$hairDressersQueryLimitAtom = Atom(name: '_ActorHairDressersTablePageStore.hairDressersQueryLimit');

  @override
  int get hairDressersQueryLimit {
    _$hairDressersQueryLimitAtom.reportRead();
    return super.hairDressersQueryLimit;
  }

  @override
  set hairDressersQueryLimit(int value) {
    _$hairDressersQueryLimitAtom.reportWrite(value, super.hairDressersQueryLimit, () {
      super.hairDressersQueryLimit = value;
    });
  }

  final _$hairDressersStoreListAtom = Atom(name: '_ActorHairDressersTablePageStore.hairDressersStoreList');

  @override
  List<HairDresserStore> get hairDressersStoreList {
    _$hairDressersStoreListAtom.reportRead();
    return super.hairDressersStoreList;
  }

  @override
  set hairDressersStoreList(List<HairDresserStore> value) {
    _$hairDressersStoreListAtom.reportWrite(value, super.hairDressersStoreList, () {
      super.hairDressersStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorHairDressersTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorHairDressersTablePageStore.nextPageIsEmpty');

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

  final _$hairDressersSortColumnIndexAtom = Atom(name: '_ActorHairDressersTablePageStore.hairDressersSortColumnIndex');

  @override
  int get hairDressersSortColumnIndex {
    _$hairDressersSortColumnIndexAtom.reportRead();
    return super.hairDressersSortColumnIndex;
  }

  @override
  set hairDressersSortColumnIndex(int value) {
    _$hairDressersSortColumnIndexAtom.reportWrite(value, super.hairDressersSortColumnIndex, () {
      super.hairDressersSortColumnIndex = value;
    });
  }

  final _$hairDressersSortColumnNameAtom = Atom(name: '_ActorHairDressersTablePageStore.hairDressersSortColumnName');

  @override
  String get hairDressersSortColumnName {
    _$hairDressersSortColumnNameAtom.reportRead();
    return super.hairDressersSortColumnName;
  }

  @override
  set hairDressersSortColumnName(String value) {
    _$hairDressersSortColumnNameAtom.reportWrite(value, super.hairDressersSortColumnName, () {
      super.hairDressersSortColumnName = value;
    });
  }

  final _$hairDressersSortAscAtom = Atom(name: '_ActorHairDressersTablePageStore.hairDressersSortAsc');

  @override
  bool get hairDressersSortAsc {
    _$hairDressersSortAscAtom.reportRead();
    return super.hairDressersSortAsc;
  }

  @override
  set hairDressersSortAsc(bool value) {
    _$hairDressersSortAscAtom.reportWrite(value, super.hairDressersSortAsc, () {
      super.hairDressersSortAsc = value;
    });
  }

  final _$actorHairDressersStoreFutureAtom = Atom(name: '_ActorHairDressersTablePageStore.actorHairDressersStoreFuture');

  @override
  ObservableFuture<dynamic> get actorHairDressersStoreFuture {
    _$actorHairDressersStoreFutureAtom.reportRead();
    return super.actorHairDressersStoreFuture;
  }

  @override
  set actorHairDressersStoreFuture(ObservableFuture<dynamic> value) {
    _$actorHairDressersStoreFutureAtom.reportWrite(value, super.actorHairDressersStoreFuture, () {
      super.actorHairDressersStoreFuture = value;
    });
  }

  final _$createHairDressersAsyncAction = AsyncAction('_ActorHairDressersTablePageStore.createHairDressers');

  @override
  Future<HairDresserStore> createHairDressers(HairDresserStore targetStore) {
    return _$createHairDressersAsyncAction.run(() => super.createHairDressers(targetStore));
  }

  final _$getHairDressersAsyncAction = AsyncAction('_ActorHairDressersTablePageStore.getHairDressers');

  @override
  Future<List<HairDresserStore>> getHairDressers({int queryLimit, bool isNext}) {
    return _$getHairDressersAsyncAction.run(() => super.getHairDressers(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteHairDresserAsyncAction = AsyncAction('_ActorHairDressersTablePageStore.deleteHairDresser');

  @override
  Future<void> deleteHairDresser(HairDresserStore targetStore) {
    return _$deleteHairDresserAsyncAction.run(() => super.deleteHairDresser(targetStore));
  }

  final _$updateHairDresserAsyncAction = AsyncAction('_ActorHairDressersTablePageStore.updateHairDresser');

  @override
  Future<void> updateHairDresser(HairDresserStore newTargetStore) {
    return _$updateHairDresserAsyncAction.run(() => super.updateHairDresser(newTargetStore));
  }

  final _$_ActorHairDressersTablePageStoreActionController = ActionController(name: '_ActorHairDressersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorHairDressersTablePageStoreActionController.startAction(name: '_ActorHairDressersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorHairDressersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorHairDressersTablePageStoreActionController.startAction(name: '_ActorHairDressersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorHairDressersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setHairDressersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorHairDressersTablePageStoreActionController.startAction(name: '_ActorHairDressersTablePageStore.setHairDressersQueryLimit');
    try {
      return super.setHairDressersQueryLimit(queryLimit);
    } finally {
      _$_ActorHairDressersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void hairDressersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorHairDressersTablePageStoreActionController.startAction(name: '_ActorHairDressersTablePageStore.hairDressersSetSort');
    try {
      return super.hairDressersSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorHairDressersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
hairDressersQueryLimit: ${hairDressersQueryLimit},
hairDressersStoreList: ${hairDressersStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
hairDressersSortColumnIndex: ${hairDressersSortColumnIndex},
hairDressersSortColumnName: ${hairDressersSortColumnName},
hairDressersSortAsc: ${hairDressersSortAsc},
actorHairDressersStoreFuture: ${actorHairDressersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
