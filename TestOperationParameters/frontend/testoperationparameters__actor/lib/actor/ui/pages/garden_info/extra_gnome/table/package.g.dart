// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.extra_gnome.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoExtraGnomeTablePageStore on _GardenInfoExtraGnomeTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenInfoExtraGnomeTablePageStore.getPlusRowSize')).value;
  Computed<int> _$extraGnomeTableForRangeItemsRangeStartComputed;

  @override
  int get extraGnomeTableForRangeItemsRangeStart => (_$extraGnomeTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.extraGnomeTableForRangeItemsRangeStart, name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$extraGnomeTableForRangeItemsRangeEndComputed;

  @override
  int get extraGnomeTableForRangeItemsRangeEnd => (_$extraGnomeTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.extraGnomeTableForRangeItemsRangeEnd, name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForExtraGnomeRangeComputed;

  @override
  bool get nextButtonEnableForExtraGnomeRange => (_$nextButtonEnableForExtraGnomeRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForExtraGnomeRange, name: '_GardenInfoExtraGnomeTablePageStore.nextButtonEnableForExtraGnomeRange'))
      .value;
  Computed<bool> _$previousButtonEnableForExtraGnomeRangeComputed;

  @override
  bool get previousButtonEnableForExtraGnomeRange =>
      (_$previousButtonEnableForExtraGnomeRangeComputed ??= Computed<bool>(() => super.previousButtonEnableForExtraGnomeRange,
              name: '_GardenInfoExtraGnomeTablePageStore.previousButtonEnableForExtraGnomeRange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.targetStore');

  @override
  GnomeInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GnomeInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.availableFilterList');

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

  final _$extraGnomeQueryLimitAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeQueryLimit');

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

  final _$gardenInfoExtraGnomeStoreFutureAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.gardenInfoExtraGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenInfoExtraGnomeStoreFuture {
    _$gardenInfoExtraGnomeStoreFutureAtom.reportRead();
    return super.gardenInfoExtraGnomeStoreFuture;
  }

  @override
  set gardenInfoExtraGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenInfoExtraGnomeStoreFutureAtom.reportWrite(value, super.gardenInfoExtraGnomeStoreFuture, () {
      super.gardenInfoExtraGnomeStoreFuture = value;
    });
  }

  final _$gardenInfoExtraGnomeStoreRangeFutureAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.gardenInfoExtraGnomeStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get gardenInfoExtraGnomeStoreRangeFuture {
    _$gardenInfoExtraGnomeStoreRangeFutureAtom.reportRead();
    return super.gardenInfoExtraGnomeStoreRangeFuture;
  }

  @override
  set gardenInfoExtraGnomeStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$gardenInfoExtraGnomeStoreRangeFutureAtom.reportWrite(value, super.gardenInfoExtraGnomeStoreRangeFuture, () {
      super.gardenInfoExtraGnomeStoreRangeFuture = value;
    });
  }

  final _$extraGnomeSortColumnIndexRangeAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeSortColumnIndexRange');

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

  final _$extraGnomeSortColumnNameRangeAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeSortColumnNameRange');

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

  final _$extraGnomeSortAscRangeAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeSortAscRange');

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

  final _$extraGnomeStoreRangeListAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeStoreRangeList');

  @override
  List<GnomeInfoStore> get extraGnomeStoreRangeList {
    _$extraGnomeStoreRangeListAtom.reportRead();
    return super.extraGnomeStoreRangeList;
  }

  @override
  set extraGnomeStoreRangeList(List<GnomeInfoStore> value) {
    _$extraGnomeStoreRangeListAtom.reportWrite(value, super.extraGnomeStoreRangeList, () {
      super.extraGnomeStoreRangeList = value;
    });
  }

  final _$nextPageCounterForExtraGnomeRangeAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.nextPageCounterForExtraGnomeRange');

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

  final _$nextPageIsEmptyForExtraGnomeRangeAtom = Atom(name: '_GardenInfoExtraGnomeTablePageStore.nextPageIsEmptyForExtraGnomeRange');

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

  final _$getExtraGnomeAsyncAction = AsyncAction('_GardenInfoExtraGnomeTablePageStore.getExtraGnome');

  @override
  Future<GnomeInfoStore> getExtraGnome(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getExtraGnomeAsyncAction.run(() => super.getExtraGnome(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForExtraGnomeAsyncAction = AsyncAction('_GardenInfoExtraGnomeTablePageStore.getRangeForExtraGnome');

  @override
  Future<List<GnomeInfoStore>> getRangeForExtraGnome(GardenInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForExtraGnomeAsyncAction
        .run(() => super.getRangeForExtraGnome(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setExtraGnomeAsyncAction = AsyncAction('_GardenInfoExtraGnomeTablePageStore.setExtraGnome');

  @override
  Future<void> setExtraGnome(GardenInfoStore ownerStore, GnomeInfoStore selectedStore) {
    return _$setExtraGnomeAsyncAction.run(() => super.setExtraGnome(ownerStore, selectedStore));
  }

  final _$unsetExtraGnomeAsyncAction = AsyncAction('_GardenInfoExtraGnomeTablePageStore.unsetExtraGnome');

  @override
  Future<void> unsetExtraGnome(GardenInfoStore ownerStore) {
    return _$unsetExtraGnomeAsyncAction.run(() => super.unsetExtraGnome(ownerStore));
  }

  final _$_GardenInfoExtraGnomeTablePageStoreActionController = ActionController(name: '_GardenInfoExtraGnomeTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenInfoExtraGnomeTablePageStoreActionController.startAction(name: '_GardenInfoExtraGnomeTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenInfoExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenInfoExtraGnomeTablePageStoreActionController.startAction(name: '_GardenInfoExtraGnomeTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenInfoExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setExtraGnomeQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenInfoExtraGnomeTablePageStoreActionController.startAction(name: '_GardenInfoExtraGnomeTablePageStore.setExtraGnomeQueryLimit');
    try {
      return super.setExtraGnomeQueryLimit(queryLimit);
    } finally {
      _$_GardenInfoExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void extraGnomeSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_GardenInfoExtraGnomeTablePageStoreActionController.startAction(name: '_GardenInfoExtraGnomeTablePageStore.extraGnomeSetSortRange');
    try {
      return super.extraGnomeSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_GardenInfoExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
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
gardenInfoExtraGnomeStoreFuture: ${gardenInfoExtraGnomeStoreFuture},
gardenInfoExtraGnomeStoreRangeFuture: ${gardenInfoExtraGnomeStoreRangeFuture},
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

mixin _$GardenInfoExtraGnomeTableDialogStore on _GardenInfoExtraGnomeTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_GardenInfoExtraGnomeTableDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_GardenInfoExtraGnomeTableDialogStore.searchButtonEnabled'))
          .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_GardenInfoExtraGnomeTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_GardenInfoExtraGnomeTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_GardenInfoExtraGnomeTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_GardenInfoExtraGnomeTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_GardenInfoExtraGnomeTableDialogStoreActionController = ActionController(name: '_GardenInfoExtraGnomeTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenInfoExtraGnomeTableDialogStoreActionController.startAction(name: '_GardenInfoExtraGnomeTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenInfoExtraGnomeTableDialogStoreActionController.endAction(_$actionInfo);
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
