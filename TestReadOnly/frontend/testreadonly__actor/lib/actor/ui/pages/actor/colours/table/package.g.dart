// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.colours.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorColoursTablePageStore on _ActorColoursTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorColoursTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorColoursTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorColoursTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorColoursTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorColoursTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorColoursTablePageStore.targetStore');

  @override
  ColourInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(ColourInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorColoursTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorColoursTablePageStore.availableFilterList');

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

  final _$coloursQueryLimitAtom = Atom(name: '_ActorColoursTablePageStore.coloursQueryLimit');

  @override
  int get coloursQueryLimit {
    _$coloursQueryLimitAtom.reportRead();
    return super.coloursQueryLimit;
  }

  @override
  set coloursQueryLimit(int value) {
    _$coloursQueryLimitAtom.reportWrite(value, super.coloursQueryLimit, () {
      super.coloursQueryLimit = value;
    });
  }

  final _$coloursStoreListAtom = Atom(name: '_ActorColoursTablePageStore.coloursStoreList');

  @override
  List<ColourInfoStore> get coloursStoreList {
    _$coloursStoreListAtom.reportRead();
    return super.coloursStoreList;
  }

  @override
  set coloursStoreList(List<ColourInfoStore> value) {
    _$coloursStoreListAtom.reportWrite(value, super.coloursStoreList, () {
      super.coloursStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorColoursTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorColoursTablePageStore.nextPageIsEmpty');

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

  final _$coloursSortColumnIndexAtom = Atom(name: '_ActorColoursTablePageStore.coloursSortColumnIndex');

  @override
  int get coloursSortColumnIndex {
    _$coloursSortColumnIndexAtom.reportRead();
    return super.coloursSortColumnIndex;
  }

  @override
  set coloursSortColumnIndex(int value) {
    _$coloursSortColumnIndexAtom.reportWrite(value, super.coloursSortColumnIndex, () {
      super.coloursSortColumnIndex = value;
    });
  }

  final _$coloursSortColumnNameAtom = Atom(name: '_ActorColoursTablePageStore.coloursSortColumnName');

  @override
  String get coloursSortColumnName {
    _$coloursSortColumnNameAtom.reportRead();
    return super.coloursSortColumnName;
  }

  @override
  set coloursSortColumnName(String value) {
    _$coloursSortColumnNameAtom.reportWrite(value, super.coloursSortColumnName, () {
      super.coloursSortColumnName = value;
    });
  }

  final _$coloursSortAscAtom = Atom(name: '_ActorColoursTablePageStore.coloursSortAsc');

  @override
  bool get coloursSortAsc {
    _$coloursSortAscAtom.reportRead();
    return super.coloursSortAsc;
  }

  @override
  set coloursSortAsc(bool value) {
    _$coloursSortAscAtom.reportWrite(value, super.coloursSortAsc, () {
      super.coloursSortAsc = value;
    });
  }

  final _$actorColoursStoreFutureAtom = Atom(name: '_ActorColoursTablePageStore.actorColoursStoreFuture');

  @override
  ObservableFuture<dynamic> get actorColoursStoreFuture {
    _$actorColoursStoreFutureAtom.reportRead();
    return super.actorColoursStoreFuture;
  }

  @override
  set actorColoursStoreFuture(ObservableFuture<dynamic> value) {
    _$actorColoursStoreFutureAtom.reportWrite(value, super.actorColoursStoreFuture, () {
      super.actorColoursStoreFuture = value;
    });
  }

  final _$createColoursAsyncAction = AsyncAction('_ActorColoursTablePageStore.createColours');

  @override
  Future<ColourInfoStore> createColours(ColourInfoStore targetStore) {
    return _$createColoursAsyncAction.run(() => super.createColours(targetStore));
  }

  final _$getColoursAsyncAction = AsyncAction('_ActorColoursTablePageStore.getColours');

  @override
  Future<List<ColourInfoStore>> getColours({int queryLimit, bool isNext}) {
    return _$getColoursAsyncAction.run(() => super.getColours(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteColourInfoAsyncAction = AsyncAction('_ActorColoursTablePageStore.deleteColourInfo');

  @override
  Future<void> deleteColourInfo(ColourInfoStore targetStore) {
    return _$deleteColourInfoAsyncAction.run(() => super.deleteColourInfo(targetStore));
  }

  final _$updateColourInfoAsyncAction = AsyncAction('_ActorColoursTablePageStore.updateColourInfo');

  @override
  Future<void> updateColourInfo(ColourInfoStore newTargetStore) {
    return _$updateColourInfoAsyncAction.run(() => super.updateColourInfo(newTargetStore));
  }

  final _$_ActorColoursTablePageStoreActionController = ActionController(name: '_ActorColoursTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorColoursTablePageStoreActionController.startAction(name: '_ActorColoursTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorColoursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorColoursTablePageStoreActionController.startAction(name: '_ActorColoursTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorColoursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setColoursQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorColoursTablePageStoreActionController.startAction(name: '_ActorColoursTablePageStore.setColoursQueryLimit');
    try {
      return super.setColoursQueryLimit(queryLimit);
    } finally {
      _$_ActorColoursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void coloursSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorColoursTablePageStoreActionController.startAction(name: '_ActorColoursTablePageStore.coloursSetSort');
    try {
      return super.coloursSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorColoursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
coloursQueryLimit: ${coloursQueryLimit},
coloursStoreList: ${coloursStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
coloursSortColumnIndex: ${coloursSortColumnIndex},
coloursSortColumnName: ${coloursSortColumnName},
coloursSortAsc: ${coloursSortAsc},
actorColoursStoreFuture: ${actorColoursStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
