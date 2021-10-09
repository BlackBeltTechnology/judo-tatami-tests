// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.lawn.extra_gnome.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$LawnExtraGnomeTablePageStore on _LawnExtraGnomeTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_LawnExtraGnomeTablePageStore.getPlusRowSize')).value;
  Computed<int> _$extraGnomeTableForRangeItemsRangeStartComputed;

  @override
  int get extraGnomeTableForRangeItemsRangeStart => (_$extraGnomeTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.extraGnomeTableForRangeItemsRangeStart, name: '_LawnExtraGnomeTablePageStore.extraGnomeTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$extraGnomeTableForRangeItemsRangeEndComputed;

  @override
  int get extraGnomeTableForRangeItemsRangeEnd => (_$extraGnomeTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.extraGnomeTableForRangeItemsRangeEnd, name: '_LawnExtraGnomeTablePageStore.extraGnomeTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForExtraGnomeRangeComputed;

  @override
  bool get nextButtonEnableForExtraGnomeRange => (_$nextButtonEnableForExtraGnomeRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForExtraGnomeRange, name: '_LawnExtraGnomeTablePageStore.nextButtonEnableForExtraGnomeRange'))
      .value;
  Computed<bool> _$previousButtonEnableForExtraGnomeRangeComputed;

  @override
  bool get previousButtonEnableForExtraGnomeRange => (_$previousButtonEnableForExtraGnomeRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForExtraGnomeRange, name: '_LawnExtraGnomeTablePageStore.previousButtonEnableForExtraGnomeRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_LawnExtraGnomeTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_LawnExtraGnomeTablePageStore.targetStore');

  @override
  GnomeStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GnomeStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_LawnExtraGnomeTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_LawnExtraGnomeTablePageStore.availableFilterList');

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

  final _$extraGnomeQueryLimitAtom = Atom(name: '_LawnExtraGnomeTablePageStore.extraGnomeQueryLimit');

  @override
  int get extraGnomeQueryLimit {
    _$extraGnomeQueryLimitAtom.reportRead();
    return super.extraGnomeQueryLimit;
  }

  @override
  set extraGnomeQueryLimit(int value) {
    _$extraGnomeQueryLimitAtom.reportWrite(value, super.extraGnomeQueryLimit, () {
      super.extraGnomeQueryLimit = value;
    });
  }

  final _$lawnExtraGnomeStoreFutureAtom = Atom(name: '_LawnExtraGnomeTablePageStore.lawnExtraGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get lawnExtraGnomeStoreFuture {
    _$lawnExtraGnomeStoreFutureAtom.reportRead();
    return super.lawnExtraGnomeStoreFuture;
  }

  @override
  set lawnExtraGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$lawnExtraGnomeStoreFutureAtom.reportWrite(value, super.lawnExtraGnomeStoreFuture, () {
      super.lawnExtraGnomeStoreFuture = value;
    });
  }

  final _$lawnExtraGnomeStoreRangeFutureAtom = Atom(name: '_LawnExtraGnomeTablePageStore.lawnExtraGnomeStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get lawnExtraGnomeStoreRangeFuture {
    _$lawnExtraGnomeStoreRangeFutureAtom.reportRead();
    return super.lawnExtraGnomeStoreRangeFuture;
  }

  @override
  set lawnExtraGnomeStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$lawnExtraGnomeStoreRangeFutureAtom.reportWrite(value, super.lawnExtraGnomeStoreRangeFuture, () {
      super.lawnExtraGnomeStoreRangeFuture = value;
    });
  }

  final _$extraGnomeSortColumnIndexRangeAtom = Atom(name: '_LawnExtraGnomeTablePageStore.extraGnomeSortColumnIndexRange');

  @override
  int get extraGnomeSortColumnIndexRange {
    _$extraGnomeSortColumnIndexRangeAtom.reportRead();
    return super.extraGnomeSortColumnIndexRange;
  }

  @override
  set extraGnomeSortColumnIndexRange(int value) {
    _$extraGnomeSortColumnIndexRangeAtom.reportWrite(value, super.extraGnomeSortColumnIndexRange, () {
      super.extraGnomeSortColumnIndexRange = value;
    });
  }

  final _$extraGnomeSortColumnNameRangeAtom = Atom(name: '_LawnExtraGnomeTablePageStore.extraGnomeSortColumnNameRange');

  @override
  String get extraGnomeSortColumnNameRange {
    _$extraGnomeSortColumnNameRangeAtom.reportRead();
    return super.extraGnomeSortColumnNameRange;
  }

  @override
  set extraGnomeSortColumnNameRange(String value) {
    _$extraGnomeSortColumnNameRangeAtom.reportWrite(value, super.extraGnomeSortColumnNameRange, () {
      super.extraGnomeSortColumnNameRange = value;
    });
  }

  final _$extraGnomeSortAscRangeAtom = Atom(name: '_LawnExtraGnomeTablePageStore.extraGnomeSortAscRange');

  @override
  bool get extraGnomeSortAscRange {
    _$extraGnomeSortAscRangeAtom.reportRead();
    return super.extraGnomeSortAscRange;
  }

  @override
  set extraGnomeSortAscRange(bool value) {
    _$extraGnomeSortAscRangeAtom.reportWrite(value, super.extraGnomeSortAscRange, () {
      super.extraGnomeSortAscRange = value;
    });
  }

  final _$extraGnomeStoreRangeListAtom = Atom(name: '_LawnExtraGnomeTablePageStore.extraGnomeStoreRangeList');

  @override
  List<GnomeStore> get extraGnomeStoreRangeList {
    _$extraGnomeStoreRangeListAtom.reportRead();
    return super.extraGnomeStoreRangeList;
  }

  @override
  set extraGnomeStoreRangeList(List<GnomeStore> value) {
    _$extraGnomeStoreRangeListAtom.reportWrite(value, super.extraGnomeStoreRangeList, () {
      super.extraGnomeStoreRangeList = value;
    });
  }

  final _$nextPageCounterForExtraGnomeRangeAtom = Atom(name: '_LawnExtraGnomeTablePageStore.nextPageCounterForExtraGnomeRange');

  @override
  int get nextPageCounterForExtraGnomeRange {
    _$nextPageCounterForExtraGnomeRangeAtom.reportRead();
    return super.nextPageCounterForExtraGnomeRange;
  }

  @override
  set nextPageCounterForExtraGnomeRange(int value) {
    _$nextPageCounterForExtraGnomeRangeAtom.reportWrite(value, super.nextPageCounterForExtraGnomeRange, () {
      super.nextPageCounterForExtraGnomeRange = value;
    });
  }

  final _$nextPageIsEmptyForExtraGnomeRangeAtom = Atom(name: '_LawnExtraGnomeTablePageStore.nextPageIsEmptyForExtraGnomeRange');

  @override
  bool get nextPageIsEmptyForExtraGnomeRange {
    _$nextPageIsEmptyForExtraGnomeRangeAtom.reportRead();
    return super.nextPageIsEmptyForExtraGnomeRange;
  }

  @override
  set nextPageIsEmptyForExtraGnomeRange(bool value) {
    _$nextPageIsEmptyForExtraGnomeRangeAtom.reportWrite(value, super.nextPageIsEmptyForExtraGnomeRange, () {
      super.nextPageIsEmptyForExtraGnomeRange = value;
    });
  }

  final _$getExtraGnomeAsyncAction = AsyncAction('_LawnExtraGnomeTablePageStore.getExtraGnome');

  @override
  Future<GnomeStore> getExtraGnome(LawnStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getExtraGnomeAsyncAction.run(() => super.getExtraGnome(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForExtraGnomeAsyncAction = AsyncAction('_LawnExtraGnomeTablePageStore.getRangeForExtraGnome');

  @override
  Future<List<GnomeStore>> getRangeForExtraGnome(LawnStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForExtraGnomeAsyncAction
        .run(() => super.getRangeForExtraGnome(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$_LawnExtraGnomeTablePageStoreActionController = ActionController(name: '_LawnExtraGnomeTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_LawnExtraGnomeTablePageStoreActionController.startAction(name: '_LawnExtraGnomeTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_LawnExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_LawnExtraGnomeTablePageStoreActionController.startAction(name: '_LawnExtraGnomeTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_LawnExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setExtraGnomeQueryLimit(double queryLimit) {
    final _$actionInfo = _$_LawnExtraGnomeTablePageStoreActionController.startAction(name: '_LawnExtraGnomeTablePageStore.setExtraGnomeQueryLimit');
    try {
      return super.setExtraGnomeQueryLimit(queryLimit);
    } finally {
      _$_LawnExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void extraGnomeSetSortRange(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_LawnExtraGnomeTablePageStoreActionController.startAction(name: '_LawnExtraGnomeTablePageStore.extraGnomeSetSortRange');
    try {
      return super.extraGnomeSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_LawnExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
extraGnomeQueryLimit: ${extraGnomeQueryLimit},
lawnExtraGnomeStoreFuture: ${lawnExtraGnomeStoreFuture},
lawnExtraGnomeStoreRangeFuture: ${lawnExtraGnomeStoreRangeFuture},
extraGnomeSortColumnIndexRange: ${extraGnomeSortColumnIndexRange},
extraGnomeSortColumnNameRange: ${extraGnomeSortColumnNameRange},
extraGnomeSortAscRange: ${extraGnomeSortAscRange},
extraGnomeStoreRangeList: ${extraGnomeStoreRangeList},
nextPageCounterForExtraGnomeRange: ${nextPageCounterForExtraGnomeRange},
nextPageIsEmptyForExtraGnomeRange: ${nextPageIsEmptyForExtraGnomeRange},
getPlusRowSize: ${getPlusRowSize},
extraGnomeTableForRangeItemsRangeStart: ${extraGnomeTableForRangeItemsRangeStart},
extraGnomeTableForRangeItemsRangeEnd: ${extraGnomeTableForRangeItemsRangeEnd},
nextButtonEnableForExtraGnomeRange: ${nextButtonEnableForExtraGnomeRange},
previousButtonEnableForExtraGnomeRange: ${previousButtonEnableForExtraGnomeRange}
    ''';
  }
}

mixin _$LawnExtraGnomeTableDialogStore on _LawnExtraGnomeTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight =>
      (_$getInputWidgetsHeightComputed ??= Computed<double>(() => super.getInputWidgetsHeight, name: '_LawnExtraGnomeTableDialogStore.getInputWidgetsHeight'))
          .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_LawnExtraGnomeTableDialogStore.searchButtonEnabled')).value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_LawnExtraGnomeTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_LawnExtraGnomeTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_LawnExtraGnomeTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_LawnExtraGnomeTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_LawnExtraGnomeTableDialogStoreActionController = ActionController(name: '_LawnExtraGnomeTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_LawnExtraGnomeTableDialogStoreActionController.startAction(name: '_LawnExtraGnomeTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_LawnExtraGnomeTableDialogStoreActionController.endAction(_$actionInfo);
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
