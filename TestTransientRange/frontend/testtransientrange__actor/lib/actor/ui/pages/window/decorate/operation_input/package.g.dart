// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.window.decorate.operation_input;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$WindowDecorateOperationInputPageStore on _WindowDecorateOperationInputPageStore, Store {
  Computed<int> _$fruitsTableItemsRangeStartComputed;

  @override
  int get fruitsTableItemsRangeStart => (_$fruitsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.fruitsTableItemsRangeStart, name: '_WindowDecorateOperationInputPageStore.fruitsTableItemsRangeStart'))
      .value;
  Computed<int> _$fruitsTableItemsRangeEndComputed;

  @override
  int get fruitsTableItemsRangeEnd => (_$fruitsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.fruitsTableItemsRangeEnd, name: '_WindowDecorateOperationInputPageStore.fruitsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$fruitsTablePreviousEnableComputed;

  @override
  bool get fruitsTablePreviousEnable => (_$fruitsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.fruitsTablePreviousEnable, name: '_WindowDecorateOperationInputPageStore.fruitsTablePreviousEnable'))
      .value;
  Computed<bool> _$fruitsTableNextEnableComputed;

  @override
  bool get fruitsTableNextEnable => (_$fruitsTableNextEnableComputed ??=
          Computed<bool>(() => super.fruitsTableNextEnable, name: '_WindowDecorateOperationInputPageStore.fruitsTableNextEnable'))
      .value;
  Computed<List<FruitInfoStore>> _$fruitsTablePagingListComputed;

  @override
  List<FruitInfoStore> get fruitsTablePagingList => (_$fruitsTablePagingListComputed ??=
          Computed<List<FruitInfoStore>>(() => super.fruitsTablePagingList, name: '_WindowDecorateOperationInputPageStore.fruitsTablePagingList'))
      .value;
  Computed<int> _$fruitsTableForRangeItemsRangeStartComputed;

  @override
  int get fruitsTableForRangeItemsRangeStart => (_$fruitsTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.fruitsTableForRangeItemsRangeStart, name: '_WindowDecorateOperationInputPageStore.fruitsTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$fruitsTableForRangeItemsRangeEndComputed;

  @override
  int get fruitsTableForRangeItemsRangeEnd => (_$fruitsTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.fruitsTableForRangeItemsRangeEnd, name: '_WindowDecorateOperationInputPageStore.fruitsTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForFruitsRangeComputed;

  @override
  bool get nextButtonEnableForFruitsRange => (_$nextButtonEnableForFruitsRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForFruitsRange, name: '_WindowDecorateOperationInputPageStore.nextButtonEnableForFruitsRange'))
      .value;
  Computed<bool> _$previousButtonEnableForFruitsRangeComputed;

  @override
  bool get previousButtonEnableForFruitsRange => (_$previousButtonEnableForFruitsRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForFruitsRange, name: '_WindowDecorateOperationInputPageStore.previousButtonEnableForFruitsRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_WindowDecorateOperationInputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_WindowDecorateOperationInputPageStore.targetStore');

  @override
  WallShelfStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(WallShelfStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_WindowDecorateOperationInputPageStore.validationAttributeErrorMessageMap');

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

  final _$fruitsQueryLimitAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsQueryLimit');

  @override
  int get fruitsQueryLimit {
    _$fruitsQueryLimitAtom.reportRead();
    return super.fruitsQueryLimit;
  }

  @override
  set fruitsQueryLimit(int value) {
    _$fruitsQueryLimitAtom.reportWrite(value, super.fruitsQueryLimit, () {
      super.fruitsQueryLimit = value;
    });
  }

  final _$fruitsTablePageNumberAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsTablePageNumber');

  @override
  int get fruitsTablePageNumber {
    _$fruitsTablePageNumberAtom.reportRead();
    return super.fruitsTablePageNumber;
  }

  @override
  set fruitsTablePageNumber(int value) {
    _$fruitsTablePageNumberAtom.reportWrite(value, super.fruitsTablePageNumber, () {
      super.fruitsTablePageNumber = value;
    });
  }

  final _$wallShelfFruitsStoreRangeFutureAtom = Atom(name: '_WindowDecorateOperationInputPageStore.wallShelfFruitsStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get wallShelfFruitsStoreRangeFuture {
    _$wallShelfFruitsStoreRangeFutureAtom.reportRead();
    return super.wallShelfFruitsStoreRangeFuture;
  }

  @override
  set wallShelfFruitsStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$wallShelfFruitsStoreRangeFutureAtom.reportWrite(value, super.wallShelfFruitsStoreRangeFuture, () {
      super.wallShelfFruitsStoreRangeFuture = value;
    });
  }

  final _$fruitsSortColumnIndexRangeAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortColumnIndexRange');

  @override
  int get fruitsSortColumnIndexRange {
    _$fruitsSortColumnIndexRangeAtom.reportRead();
    return super.fruitsSortColumnIndexRange;
  }

  @override
  set fruitsSortColumnIndexRange(int value) {
    _$fruitsSortColumnIndexRangeAtom.reportWrite(value, super.fruitsSortColumnIndexRange, () {
      super.fruitsSortColumnIndexRange = value;
    });
  }

  final _$fruitsSortColumnNameRangeAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortColumnNameRange');

  @override
  String get fruitsSortColumnNameRange {
    _$fruitsSortColumnNameRangeAtom.reportRead();
    return super.fruitsSortColumnNameRange;
  }

  @override
  set fruitsSortColumnNameRange(String value) {
    _$fruitsSortColumnNameRangeAtom.reportWrite(value, super.fruitsSortColumnNameRange, () {
      super.fruitsSortColumnNameRange = value;
    });
  }

  final _$fruitsSortAscRangeAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortAscRange');

  @override
  bool get fruitsSortAscRange {
    _$fruitsSortAscRangeAtom.reportRead();
    return super.fruitsSortAscRange;
  }

  @override
  set fruitsSortAscRange(bool value) {
    _$fruitsSortAscRangeAtom.reportWrite(value, super.fruitsSortAscRange, () {
      super.fruitsSortAscRange = value;
    });
  }

  final _$fruitsStoreRangeListAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsStoreRangeList');

  @override
  List<FruitInfoStore> get fruitsStoreRangeList {
    _$fruitsStoreRangeListAtom.reportRead();
    return super.fruitsStoreRangeList;
  }

  @override
  set fruitsStoreRangeList(List<FruitInfoStore> value) {
    _$fruitsStoreRangeListAtom.reportWrite(value, super.fruitsStoreRangeList, () {
      super.fruitsStoreRangeList = value;
    });
  }

  final _$nextPageCounterForFruitsRangeAtom = Atom(name: '_WindowDecorateOperationInputPageStore.nextPageCounterForFruitsRange');

  @override
  int get nextPageCounterForFruitsRange {
    _$nextPageCounterForFruitsRangeAtom.reportRead();
    return super.nextPageCounterForFruitsRange;
  }

  @override
  set nextPageCounterForFruitsRange(int value) {
    _$nextPageCounterForFruitsRangeAtom.reportWrite(value, super.nextPageCounterForFruitsRange, () {
      super.nextPageCounterForFruitsRange = value;
    });
  }

  final _$nextPageIsEmptyForFruitsRangeAtom = Atom(name: '_WindowDecorateOperationInputPageStore.nextPageIsEmptyForFruitsRange');

  @override
  bool get nextPageIsEmptyForFruitsRange {
    _$nextPageIsEmptyForFruitsRangeAtom.reportRead();
    return super.nextPageIsEmptyForFruitsRange;
  }

  @override
  set nextPageIsEmptyForFruitsRange(bool value) {
    _$nextPageIsEmptyForFruitsRangeAtom.reportWrite(value, super.nextPageIsEmptyForFruitsRange, () {
      super.nextPageIsEmptyForFruitsRange = value;
    });
  }

  final _$fruitsSortColumnIndexAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortColumnIndex');

  @override
  int get fruitsSortColumnIndex {
    _$fruitsSortColumnIndexAtom.reportRead();
    return super.fruitsSortColumnIndex;
  }

  @override
  set fruitsSortColumnIndex(int value) {
    _$fruitsSortColumnIndexAtom.reportWrite(value, super.fruitsSortColumnIndex, () {
      super.fruitsSortColumnIndex = value;
    });
  }

  final _$fruitsSortColumnNameAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortColumnName');

  @override
  String get fruitsSortColumnName {
    _$fruitsSortColumnNameAtom.reportRead();
    return super.fruitsSortColumnName;
  }

  @override
  set fruitsSortColumnName(String value) {
    _$fruitsSortColumnNameAtom.reportWrite(value, super.fruitsSortColumnName, () {
      super.fruitsSortColumnName = value;
    });
  }

  final _$fruitsSortAscAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortAsc');

  @override
  bool get fruitsSortAsc {
    _$fruitsSortAscAtom.reportRead();
    return super.fruitsSortAsc;
  }

  @override
  set fruitsSortAsc(bool value) {
    _$fruitsSortAscAtom.reportWrite(value, super.fruitsSortAsc, () {
      super.fruitsSortAsc = value;
    });
  }

  final _$fruitsSortCompareAtom = Atom(name: '_WindowDecorateOperationInputPageStore.fruitsSortCompare');

  @override
  Comparator<dynamic> get fruitsSortCompare {
    _$fruitsSortCompareAtom.reportRead();
    return super.fruitsSortCompare;
  }

  @override
  set fruitsSortCompare(Comparator<dynamic> value) {
    _$fruitsSortCompareAtom.reportWrite(value, super.fruitsSortCompare, () {
      super.fruitsSortCompare = value;
    });
  }

  final _$getDefaultsAsyncAction = AsyncAction('_WindowDecorateOperationInputPageStore.getDefaults');

  @override
  Future<WallShelfStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$getRangeForFruitsAsyncAction = AsyncAction('_WindowDecorateOperationInputPageStore.getRangeForFruits');

  @override
  Future<List<FruitInfoStore>> getRangeForFruits(WallShelfStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForFruitsAsyncAction
        .run(() => super.getRangeForFruits(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$createFruitsAsyncAction = AsyncAction('_WindowDecorateOperationInputPageStore.createFruits');

  @override
  Future<void> createFruits(WallShelfStore ownerStore, FruitInfoStore targetStore) {
    return _$createFruitsAsyncAction.run(() => super.createFruits(ownerStore, targetStore));
  }

  final _$deleteFruitsFruitInfoAsyncAction = AsyncAction('_WindowDecorateOperationInputPageStore.deleteFruitsFruitInfo');

  @override
  Future<void> deleteFruitsFruitInfo(FruitInfoStore targetStore, WallShelfStore ownerStore) {
    return _$deleteFruitsFruitInfoAsyncAction.run(() => super.deleteFruitsFruitInfo(targetStore, ownerStore));
  }

  final _$updateFruitsFruitInfoAsyncAction = AsyncAction('_WindowDecorateOperationInputPageStore.updateFruitsFruitInfo');

  @override
  Future<FruitInfoStore> updateFruitsFruitInfo(FruitInfoStore targetStore, WallShelfStore ownerStore) {
    return _$updateFruitsFruitInfoAsyncAction.run(() => super.updateFruitsFruitInfo(targetStore, ownerStore));
  }

  final _$_WindowDecorateOperationInputPageStoreActionController = ActionController(name: '_WindowDecorateOperationInputPageStore');

  @override
  void fruitsTableNextPage() {
    final _$actionInfo =
        _$_WindowDecorateOperationInputPageStoreActionController.startAction(name: '_WindowDecorateOperationInputPageStore.fruitsTableNextPage');
    try {
      return super.fruitsTableNextPage();
    } finally {
      _$_WindowDecorateOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void fruitsTablePreviousPage() {
    final _$actionInfo =
        _$_WindowDecorateOperationInputPageStoreActionController.startAction(name: '_WindowDecorateOperationInputPageStore.fruitsTablePreviousPage');
    try {
      return super.fruitsTablePreviousPage();
    } finally {
      _$_WindowDecorateOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void fruitsSetSortRange(WallShelfStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo =
        _$_WindowDecorateOperationInputPageStoreActionController.startAction(name: '_WindowDecorateOperationInputPageStore.fruitsSetSortRange');
    try {
      return super.fruitsSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_WindowDecorateOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void fruitsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, WallShelfStore store) {
    final _$actionInfo = _$_WindowDecorateOperationInputPageStoreActionController.startAction(name: '_WindowDecorateOperationInputPageStore.fruitsSetSort');
    try {
      return super.fruitsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_WindowDecorateOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
fruitsQueryLimit: ${fruitsQueryLimit},
fruitsTablePageNumber: ${fruitsTablePageNumber},
wallShelfFruitsStoreRangeFuture: ${wallShelfFruitsStoreRangeFuture},
fruitsSortColumnIndexRange: ${fruitsSortColumnIndexRange},
fruitsSortColumnNameRange: ${fruitsSortColumnNameRange},
fruitsSortAscRange: ${fruitsSortAscRange},
fruitsStoreRangeList: ${fruitsStoreRangeList},
nextPageCounterForFruitsRange: ${nextPageCounterForFruitsRange},
nextPageIsEmptyForFruitsRange: ${nextPageIsEmptyForFruitsRange},
fruitsSortColumnIndex: ${fruitsSortColumnIndex},
fruitsSortColumnName: ${fruitsSortColumnName},
fruitsSortAsc: ${fruitsSortAsc},
fruitsSortCompare: ${fruitsSortCompare},
fruitsTableItemsRangeStart: ${fruitsTableItemsRangeStart},
fruitsTableItemsRangeEnd: ${fruitsTableItemsRangeEnd},
fruitsTablePreviousEnable: ${fruitsTablePreviousEnable},
fruitsTableNextEnable: ${fruitsTableNextEnable},
fruitsTablePagingList: ${fruitsTablePagingList},
fruitsTableForRangeItemsRangeStart: ${fruitsTableForRangeItemsRangeStart},
fruitsTableForRangeItemsRangeEnd: ${fruitsTableForRangeItemsRangeEnd},
nextButtonEnableForFruitsRange: ${nextButtonEnableForFruitsRange},
previousButtonEnableForFruitsRange: ${previousButtonEnableForFruitsRange}
    ''';
  }
}

mixin _$WindowDecorateOperationInputFruitsDialogStore on _WindowDecorateOperationInputFruitsDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_WindowDecorateOperationInputFruitsDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled => (_$searchButtonEnabledComputed ??=
          Computed<bool>(() => super.searchButtonEnabled, name: '_WindowDecorateOperationInputFruitsDialogStore.searchButtonEnabled'))
      .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_WindowDecorateOperationInputFruitsDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_WindowDecorateOperationInputFruitsDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_WindowDecorateOperationInputFruitsDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_WindowDecorateOperationInputFruitsDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_WindowDecorateOperationInputFruitsDialogStoreActionController = ActionController(name: '_WindowDecorateOperationInputFruitsDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_WindowDecorateOperationInputFruitsDialogStoreActionController.startAction(name: '_WindowDecorateOperationInputFruitsDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_WindowDecorateOperationInputFruitsDialogStoreActionController.endAction(_$actionInfo);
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
