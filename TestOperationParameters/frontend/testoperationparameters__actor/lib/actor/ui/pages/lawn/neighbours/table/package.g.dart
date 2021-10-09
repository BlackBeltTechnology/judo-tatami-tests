// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.lawn.neighbours.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$LawnNeighboursTablePageStore on _LawnNeighboursTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_LawnNeighboursTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_LawnNeighboursTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_LawnNeighboursTablePageStore.previousButtonEnable')).value;
  Computed<int> _$neighboursTableForRangeItemsRangeStartComputed;

  @override
  int get neighboursTableForRangeItemsRangeStart => (_$neighboursTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.neighboursTableForRangeItemsRangeStart, name: '_LawnNeighboursTablePageStore.neighboursTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$neighboursTableForRangeItemsRangeEndComputed;

  @override
  int get neighboursTableForRangeItemsRangeEnd => (_$neighboursTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.neighboursTableForRangeItemsRangeEnd, name: '_LawnNeighboursTablePageStore.neighboursTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForNeighboursRangeComputed;

  @override
  bool get nextButtonEnableForNeighboursRange => (_$nextButtonEnableForNeighboursRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForNeighboursRange, name: '_LawnNeighboursTablePageStore.nextButtonEnableForNeighboursRange'))
      .value;
  Computed<bool> _$previousButtonEnableForNeighboursRangeComputed;

  @override
  bool get previousButtonEnableForNeighboursRange => (_$previousButtonEnableForNeighboursRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForNeighboursRange, name: '_LawnNeighboursTablePageStore.previousButtonEnableForNeighboursRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_LawnNeighboursTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_LawnNeighboursTablePageStore.targetStore');

  @override
  LawnStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(LawnStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_LawnNeighboursTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_LawnNeighboursTablePageStore.availableFilterList');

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

  final _$neighboursQueryLimitAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursQueryLimit');

  @override
  int get neighboursQueryLimit {
    _$neighboursQueryLimitAtom.reportRead();
    return super.neighboursQueryLimit;
  }

  @override
  set neighboursQueryLimit(int value) {
    _$neighboursQueryLimitAtom.reportWrite(value, super.neighboursQueryLimit, () {
      super.neighboursQueryLimit = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_LawnNeighboursTablePageStore.nextButtonEnable');

  @override
  bool get nextButtonEnable {
    _$nextButtonEnableAtom.reportRead();
    return super.nextButtonEnable;
  }

  @override
  set nextButtonEnable(bool value) {
    _$nextButtonEnableAtom.reportWrite(value, super.nextButtonEnable, () {
      super.nextButtonEnable = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_LawnNeighboursTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_LawnNeighboursTablePageStore.nextPageIsEmpty');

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

  final _$neighboursSortColumnIndexAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursSortColumnIndex');

  @override
  int get neighboursSortColumnIndex {
    _$neighboursSortColumnIndexAtom.reportRead();
    return super.neighboursSortColumnIndex;
  }

  @override
  set neighboursSortColumnIndex(int value) {
    _$neighboursSortColumnIndexAtom.reportWrite(value, super.neighboursSortColumnIndex, () {
      super.neighboursSortColumnIndex = value;
    });
  }

  final _$neighboursSortColumnNameAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursSortColumnName');

  @override
  String get neighboursSortColumnName {
    _$neighboursSortColumnNameAtom.reportRead();
    return super.neighboursSortColumnName;
  }

  @override
  set neighboursSortColumnName(String value) {
    _$neighboursSortColumnNameAtom.reportWrite(value, super.neighboursSortColumnName, () {
      super.neighboursSortColumnName = value;
    });
  }

  final _$neighboursSortAscAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursSortAsc');

  @override
  bool get neighboursSortAsc {
    _$neighboursSortAscAtom.reportRead();
    return super.neighboursSortAsc;
  }

  @override
  set neighboursSortAsc(bool value) {
    _$neighboursSortAscAtom.reportWrite(value, super.neighboursSortAsc, () {
      super.neighboursSortAsc = value;
    });
  }

  final _$lawnNeighboursStoreFutureAtom = Atom(name: '_LawnNeighboursTablePageStore.lawnNeighboursStoreFuture');

  @override
  ObservableFuture<dynamic> get lawnNeighboursStoreFuture {
    _$lawnNeighboursStoreFutureAtom.reportRead();
    return super.lawnNeighboursStoreFuture;
  }

  @override
  set lawnNeighboursStoreFuture(ObservableFuture<dynamic> value) {
    _$lawnNeighboursStoreFutureAtom.reportWrite(value, super.lawnNeighboursStoreFuture, () {
      super.lawnNeighboursStoreFuture = value;
    });
  }

  final _$lawnNeighboursStoreRangeFutureAtom = Atom(name: '_LawnNeighboursTablePageStore.lawnNeighboursStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get lawnNeighboursStoreRangeFuture {
    _$lawnNeighboursStoreRangeFutureAtom.reportRead();
    return super.lawnNeighboursStoreRangeFuture;
  }

  @override
  set lawnNeighboursStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$lawnNeighboursStoreRangeFutureAtom.reportWrite(value, super.lawnNeighboursStoreRangeFuture, () {
      super.lawnNeighboursStoreRangeFuture = value;
    });
  }

  final _$neighboursSortColumnIndexRangeAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursSortColumnIndexRange');

  @override
  int get neighboursSortColumnIndexRange {
    _$neighboursSortColumnIndexRangeAtom.reportRead();
    return super.neighboursSortColumnIndexRange;
  }

  @override
  set neighboursSortColumnIndexRange(int value) {
    _$neighboursSortColumnIndexRangeAtom.reportWrite(value, super.neighboursSortColumnIndexRange, () {
      super.neighboursSortColumnIndexRange = value;
    });
  }

  final _$neighboursSortColumnNameRangeAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursSortColumnNameRange');

  @override
  String get neighboursSortColumnNameRange {
    _$neighboursSortColumnNameRangeAtom.reportRead();
    return super.neighboursSortColumnNameRange;
  }

  @override
  set neighboursSortColumnNameRange(String value) {
    _$neighboursSortColumnNameRangeAtom.reportWrite(value, super.neighboursSortColumnNameRange, () {
      super.neighboursSortColumnNameRange = value;
    });
  }

  final _$neighboursSortAscRangeAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursSortAscRange');

  @override
  bool get neighboursSortAscRange {
    _$neighboursSortAscRangeAtom.reportRead();
    return super.neighboursSortAscRange;
  }

  @override
  set neighboursSortAscRange(bool value) {
    _$neighboursSortAscRangeAtom.reportWrite(value, super.neighboursSortAscRange, () {
      super.neighboursSortAscRange = value;
    });
  }

  final _$neighboursStoreRangeListAtom = Atom(name: '_LawnNeighboursTablePageStore.neighboursStoreRangeList');

  @override
  List<LawnStore> get neighboursStoreRangeList {
    _$neighboursStoreRangeListAtom.reportRead();
    return super.neighboursStoreRangeList;
  }

  @override
  set neighboursStoreRangeList(List<LawnStore> value) {
    _$neighboursStoreRangeListAtom.reportWrite(value, super.neighboursStoreRangeList, () {
      super.neighboursStoreRangeList = value;
    });
  }

  final _$nextPageCounterForNeighboursRangeAtom = Atom(name: '_LawnNeighboursTablePageStore.nextPageCounterForNeighboursRange');

  @override
  int get nextPageCounterForNeighboursRange {
    _$nextPageCounterForNeighboursRangeAtom.reportRead();
    return super.nextPageCounterForNeighboursRange;
  }

  @override
  set nextPageCounterForNeighboursRange(int value) {
    _$nextPageCounterForNeighboursRangeAtom.reportWrite(value, super.nextPageCounterForNeighboursRange, () {
      super.nextPageCounterForNeighboursRange = value;
    });
  }

  final _$nextPageIsEmptyForNeighboursRangeAtom = Atom(name: '_LawnNeighboursTablePageStore.nextPageIsEmptyForNeighboursRange');

  @override
  bool get nextPageIsEmptyForNeighboursRange {
    _$nextPageIsEmptyForNeighboursRangeAtom.reportRead();
    return super.nextPageIsEmptyForNeighboursRange;
  }

  @override
  set nextPageIsEmptyForNeighboursRange(bool value) {
    _$nextPageIsEmptyForNeighboursRangeAtom.reportWrite(value, super.nextPageIsEmptyForNeighboursRange, () {
      super.nextPageIsEmptyForNeighboursRange = value;
    });
  }

  final _$getNeighboursAsyncAction = AsyncAction('_LawnNeighboursTablePageStore.getNeighbours');

  @override
  Future<List<LawnStore>> getNeighbours(LawnStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getNeighboursAsyncAction.run(() => super.getNeighbours(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForNeighboursAsyncAction = AsyncAction('_LawnNeighboursTablePageStore.getRangeForNeighbours');

  @override
  Future<List<LawnStore>> getRangeForNeighbours(LawnStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForNeighboursAsyncAction
        .run(() => super.getRangeForNeighbours(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$_LawnNeighboursTablePageStoreActionController = ActionController(name: '_LawnNeighboursTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_LawnNeighboursTablePageStoreActionController.startAction(name: '_LawnNeighboursTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_LawnNeighboursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_LawnNeighboursTablePageStoreActionController.startAction(name: '_LawnNeighboursTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_LawnNeighboursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNeighboursQueryLimit(double queryLimit) {
    final _$actionInfo = _$_LawnNeighboursTablePageStoreActionController.startAction(name: '_LawnNeighboursTablePageStore.setNeighboursQueryLimit');
    try {
      return super.setNeighboursQueryLimit(queryLimit);
    } finally {
      _$_LawnNeighboursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void neighboursSetSort(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_LawnNeighboursTablePageStoreActionController.startAction(name: '_LawnNeighboursTablePageStore.neighboursSetSort');
    try {
      return super.neighboursSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_LawnNeighboursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void neighboursSetSortRange(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_LawnNeighboursTablePageStoreActionController.startAction(name: '_LawnNeighboursTablePageStore.neighboursSetSortRange');
    try {
      return super.neighboursSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_LawnNeighboursTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
neighboursQueryLimit: ${neighboursQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
neighboursSortColumnIndex: ${neighboursSortColumnIndex},
neighboursSortColumnName: ${neighboursSortColumnName},
neighboursSortAsc: ${neighboursSortAsc},
lawnNeighboursStoreFuture: ${lawnNeighboursStoreFuture},
lawnNeighboursStoreRangeFuture: ${lawnNeighboursStoreRangeFuture},
neighboursSortColumnIndexRange: ${neighboursSortColumnIndexRange},
neighboursSortColumnNameRange: ${neighboursSortColumnNameRange},
neighboursSortAscRange: ${neighboursSortAscRange},
neighboursStoreRangeList: ${neighboursStoreRangeList},
nextPageCounterForNeighboursRange: ${nextPageCounterForNeighboursRange},
nextPageIsEmptyForNeighboursRange: ${nextPageIsEmptyForNeighboursRange},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable},
neighboursTableForRangeItemsRangeStart: ${neighboursTableForRangeItemsRangeStart},
neighboursTableForRangeItemsRangeEnd: ${neighboursTableForRangeItemsRangeEnd},
nextButtonEnableForNeighboursRange: ${nextButtonEnableForNeighboursRange},
previousButtonEnableForNeighboursRange: ${previousButtonEnableForNeighboursRange}
    ''';
  }
}

mixin _$LawnNeighboursTableDialogStore on _LawnNeighboursTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight =>
      (_$getInputWidgetsHeightComputed ??= Computed<double>(() => super.getInputWidgetsHeight, name: '_LawnNeighboursTableDialogStore.getInputWidgetsHeight'))
          .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_LawnNeighboursTableDialogStore.searchButtonEnabled')).value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_LawnNeighboursTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_LawnNeighboursTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_LawnNeighboursTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_LawnNeighboursTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_LawnNeighboursTableDialogStoreActionController = ActionController(name: '_LawnNeighboursTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_LawnNeighboursTableDialogStoreActionController.startAction(name: '_LawnNeighboursTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_LawnNeighboursTableDialogStoreActionController.endAction(_$actionInfo);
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
