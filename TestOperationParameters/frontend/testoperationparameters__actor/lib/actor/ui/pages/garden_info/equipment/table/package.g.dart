// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.equipment.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoEquipmentTablePageStore on _GardenInfoEquipmentTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenInfoEquipmentTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_GardenInfoEquipmentTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_GardenInfoEquipmentTablePageStore.previousButtonEnable'))
          .value;
  Computed<int> _$equipmentTableForRangeItemsRangeStartComputed;

  @override
  int get equipmentTableForRangeItemsRangeStart => (_$equipmentTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.equipmentTableForRangeItemsRangeStart, name: '_GardenInfoEquipmentTablePageStore.equipmentTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$equipmentTableForRangeItemsRangeEndComputed;

  @override
  int get equipmentTableForRangeItemsRangeEnd => (_$equipmentTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.equipmentTableForRangeItemsRangeEnd, name: '_GardenInfoEquipmentTablePageStore.equipmentTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForEquipmentRangeComputed;

  @override
  bool get nextButtonEnableForEquipmentRange => (_$nextButtonEnableForEquipmentRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForEquipmentRange, name: '_GardenInfoEquipmentTablePageStore.nextButtonEnableForEquipmentRange'))
      .value;
  Computed<bool> _$previousButtonEnableForEquipmentRangeComputed;

  @override
  bool get previousButtonEnableForEquipmentRange => (_$previousButtonEnableForEquipmentRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForEquipmentRange, name: '_GardenInfoEquipmentTablePageStore.previousButtonEnableForEquipmentRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.targetStore');

  @override
  EquipmentStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(EquipmentStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.availableFilterList');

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

  final _$equipmentQueryLimitAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentQueryLimit');

  @override
  int get equipmentQueryLimit {
    _$equipmentQueryLimitAtom.reportRead();
    return super.equipmentQueryLimit;
  }

  @override
  set equipmentQueryLimit(int value) {
    _$equipmentQueryLimitAtom.reportWrite(value, super.equipmentQueryLimit, () {
      super.equipmentQueryLimit = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.nextButtonEnable');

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

  final _$nextPageCounterAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.nextPageIsEmpty');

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

  final _$equipmentSortColumnIndexAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentSortColumnIndex');

  @override
  int get equipmentSortColumnIndex {
    _$equipmentSortColumnIndexAtom.reportRead();
    return super.equipmentSortColumnIndex;
  }

  @override
  set equipmentSortColumnIndex(int value) {
    _$equipmentSortColumnIndexAtom.reportWrite(value, super.equipmentSortColumnIndex, () {
      super.equipmentSortColumnIndex = value;
    });
  }

  final _$equipmentSortColumnNameAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentSortColumnName');

  @override
  String get equipmentSortColumnName {
    _$equipmentSortColumnNameAtom.reportRead();
    return super.equipmentSortColumnName;
  }

  @override
  set equipmentSortColumnName(String value) {
    _$equipmentSortColumnNameAtom.reportWrite(value, super.equipmentSortColumnName, () {
      super.equipmentSortColumnName = value;
    });
  }

  final _$equipmentSortAscAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentSortAsc');

  @override
  bool get equipmentSortAsc {
    _$equipmentSortAscAtom.reportRead();
    return super.equipmentSortAsc;
  }

  @override
  set equipmentSortAsc(bool value) {
    _$equipmentSortAscAtom.reportWrite(value, super.equipmentSortAsc, () {
      super.equipmentSortAsc = value;
    });
  }

  final _$gardenInfoEquipmentStoreFutureAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.gardenInfoEquipmentStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenInfoEquipmentStoreFuture {
    _$gardenInfoEquipmentStoreFutureAtom.reportRead();
    return super.gardenInfoEquipmentStoreFuture;
  }

  @override
  set gardenInfoEquipmentStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenInfoEquipmentStoreFutureAtom.reportWrite(value, super.gardenInfoEquipmentStoreFuture, () {
      super.gardenInfoEquipmentStoreFuture = value;
    });
  }

  final _$gardenInfoEquipmentStoreRangeFutureAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.gardenInfoEquipmentStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get gardenInfoEquipmentStoreRangeFuture {
    _$gardenInfoEquipmentStoreRangeFutureAtom.reportRead();
    return super.gardenInfoEquipmentStoreRangeFuture;
  }

  @override
  set gardenInfoEquipmentStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$gardenInfoEquipmentStoreRangeFutureAtom.reportWrite(value, super.gardenInfoEquipmentStoreRangeFuture, () {
      super.gardenInfoEquipmentStoreRangeFuture = value;
    });
  }

  final _$equipmentSortColumnIndexRangeAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentSortColumnIndexRange');

  @override
  int get equipmentSortColumnIndexRange {
    _$equipmentSortColumnIndexRangeAtom.reportRead();
    return super.equipmentSortColumnIndexRange;
  }

  @override
  set equipmentSortColumnIndexRange(int value) {
    _$equipmentSortColumnIndexRangeAtom.reportWrite(value, super.equipmentSortColumnIndexRange, () {
      super.equipmentSortColumnIndexRange = value;
    });
  }

  final _$equipmentSortColumnNameRangeAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentSortColumnNameRange');

  @override
  String get equipmentSortColumnNameRange {
    _$equipmentSortColumnNameRangeAtom.reportRead();
    return super.equipmentSortColumnNameRange;
  }

  @override
  set equipmentSortColumnNameRange(String value) {
    _$equipmentSortColumnNameRangeAtom.reportWrite(value, super.equipmentSortColumnNameRange, () {
      super.equipmentSortColumnNameRange = value;
    });
  }

  final _$equipmentSortAscRangeAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentSortAscRange');

  @override
  bool get equipmentSortAscRange {
    _$equipmentSortAscRangeAtom.reportRead();
    return super.equipmentSortAscRange;
  }

  @override
  set equipmentSortAscRange(bool value) {
    _$equipmentSortAscRangeAtom.reportWrite(value, super.equipmentSortAscRange, () {
      super.equipmentSortAscRange = value;
    });
  }

  final _$equipmentStoreRangeListAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.equipmentStoreRangeList');

  @override
  List<EquipmentStore> get equipmentStoreRangeList {
    _$equipmentStoreRangeListAtom.reportRead();
    return super.equipmentStoreRangeList;
  }

  @override
  set equipmentStoreRangeList(List<EquipmentStore> value) {
    _$equipmentStoreRangeListAtom.reportWrite(value, super.equipmentStoreRangeList, () {
      super.equipmentStoreRangeList = value;
    });
  }

  final _$nextPageCounterForEquipmentRangeAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.nextPageCounterForEquipmentRange');

  @override
  int get nextPageCounterForEquipmentRange {
    _$nextPageCounterForEquipmentRangeAtom.reportRead();
    return super.nextPageCounterForEquipmentRange;
  }

  @override
  set nextPageCounterForEquipmentRange(int value) {
    _$nextPageCounterForEquipmentRangeAtom.reportWrite(value, super.nextPageCounterForEquipmentRange, () {
      super.nextPageCounterForEquipmentRange = value;
    });
  }

  final _$nextPageIsEmptyForEquipmentRangeAtom = Atom(name: '_GardenInfoEquipmentTablePageStore.nextPageIsEmptyForEquipmentRange');

  @override
  bool get nextPageIsEmptyForEquipmentRange {
    _$nextPageIsEmptyForEquipmentRangeAtom.reportRead();
    return super.nextPageIsEmptyForEquipmentRange;
  }

  @override
  set nextPageIsEmptyForEquipmentRange(bool value) {
    _$nextPageIsEmptyForEquipmentRangeAtom.reportWrite(value, super.nextPageIsEmptyForEquipmentRange, () {
      super.nextPageIsEmptyForEquipmentRange = value;
    });
  }

  final _$addEquipmentAsyncAction = AsyncAction('_GardenInfoEquipmentTablePageStore.addEquipment');

  @override
  Future<List<EquipmentStore>> addEquipment(GardenInfoStore ownerStore, List<EquipmentStore> selectedStore) {
    return _$addEquipmentAsyncAction.run(() => super.addEquipment(ownerStore, selectedStore));
  }

  final _$removeEquipmentAsyncAction = AsyncAction('_GardenInfoEquipmentTablePageStore.removeEquipment');

  @override
  Future<void> removeEquipment(GardenInfoStore ownerStore, EquipmentStore selectedStore) {
    return _$removeEquipmentAsyncAction.run(() => super.removeEquipment(ownerStore, selectedStore));
  }

  final _$getEquipmentAsyncAction = AsyncAction('_GardenInfoEquipmentTablePageStore.getEquipment');

  @override
  Future<List<EquipmentStore>> getEquipment(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getEquipmentAsyncAction.run(() => super.getEquipment(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForEquipmentAsyncAction = AsyncAction('_GardenInfoEquipmentTablePageStore.getRangeForEquipment');

  @override
  Future<List<EquipmentStore>> getRangeForEquipment(GardenInfoStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForEquipmentAsyncAction
        .run(() => super.getRangeForEquipment(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setEquipmentAsyncAction = AsyncAction('_GardenInfoEquipmentTablePageStore.setEquipment');

  @override
  Future<void> setEquipment(GardenInfoStore ownerStore, List<EquipmentStore> selectedStore) {
    return _$setEquipmentAsyncAction.run(() => super.setEquipment(ownerStore, selectedStore));
  }

  final _$_GardenInfoEquipmentTablePageStoreActionController = ActionController(name: '_GardenInfoEquipmentTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenInfoEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoEquipmentTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenInfoEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenInfoEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoEquipmentTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenInfoEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEquipmentQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenInfoEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoEquipmentTablePageStore.setEquipmentQueryLimit');
    try {
      return super.setEquipmentQueryLimit(queryLimit);
    } finally {
      _$_GardenInfoEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void equipmentSetSort(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_GardenInfoEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoEquipmentTablePageStore.equipmentSetSort');
    try {
      return super.equipmentSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_GardenInfoEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void equipmentSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_GardenInfoEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoEquipmentTablePageStore.equipmentSetSortRange');
    try {
      return super.equipmentSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_GardenInfoEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
equipmentQueryLimit: ${equipmentQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
equipmentSortColumnIndex: ${equipmentSortColumnIndex},
equipmentSortColumnName: ${equipmentSortColumnName},
equipmentSortAsc: ${equipmentSortAsc},
gardenInfoEquipmentStoreFuture: ${gardenInfoEquipmentStoreFuture},
gardenInfoEquipmentStoreRangeFuture: ${gardenInfoEquipmentStoreRangeFuture},
equipmentSortColumnIndexRange: ${equipmentSortColumnIndexRange},
equipmentSortColumnNameRange: ${equipmentSortColumnNameRange},
equipmentSortAscRange: ${equipmentSortAscRange},
equipmentStoreRangeList: ${equipmentStoreRangeList},
nextPageCounterForEquipmentRange: ${nextPageCounterForEquipmentRange},
nextPageIsEmptyForEquipmentRange: ${nextPageIsEmptyForEquipmentRange},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable},
equipmentTableForRangeItemsRangeStart: ${equipmentTableForRangeItemsRangeStart},
equipmentTableForRangeItemsRangeEnd: ${equipmentTableForRangeItemsRangeEnd},
nextButtonEnableForEquipmentRange: ${nextButtonEnableForEquipmentRange},
previousButtonEnableForEquipmentRange: ${previousButtonEnableForEquipmentRange}
    ''';
  }
}

mixin _$GardenInfoEquipmentTableDialogStore on _GardenInfoEquipmentTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_GardenInfoEquipmentTableDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_GardenInfoEquipmentTableDialogStore.searchButtonEnabled'))
          .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_GardenInfoEquipmentTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_GardenInfoEquipmentTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_GardenInfoEquipmentTableDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_GardenInfoEquipmentTableDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_GardenInfoEquipmentTableDialogStoreActionController = ActionController(name: '_GardenInfoEquipmentTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenInfoEquipmentTableDialogStoreActionController.startAction(name: '_GardenInfoEquipmentTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenInfoEquipmentTableDialogStoreActionController.endAction(_$actionInfo);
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
