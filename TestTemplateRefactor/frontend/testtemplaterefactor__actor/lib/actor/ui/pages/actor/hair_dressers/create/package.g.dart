// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.hair_dressers.create;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorHairDressersCreatePageStore on _ActorHairDressersCreatePageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorHairDressersCreatePageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd => (_$shopsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorHairDressersCreatePageStore.shopsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable => (_$shopsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorHairDressersCreatePageStore.shopsTablePreviousEnable'))
      .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorHairDressersCreatePageStore.shopsTableNextEnable'))
          .value;
  Computed<List<StrangePackageNameShopsServicesHairSalonStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsServicesHairSalonStore> get shopsTablePagingList =>
      (_$shopsTablePagingListComputed ??= Computed<List<StrangePackageNameShopsServicesHairSalonStore>>(() => super.shopsTablePagingList,
              name: '_ActorHairDressersCreatePageStore.shopsTablePagingList'))
          .value;
  Computed<int> _$shopsTableForRangeItemsRangeStartComputed;

  @override
  int get shopsTableForRangeItemsRangeStart => (_$shopsTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableForRangeItemsRangeStart, name: '_ActorHairDressersCreatePageStore.shopsTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableForRangeItemsRangeEndComputed;

  @override
  int get shopsTableForRangeItemsRangeEnd => (_$shopsTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.shopsTableForRangeItemsRangeEnd, name: '_ActorHairDressersCreatePageStore.shopsTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForShopsRangeComputed;

  @override
  bool get nextButtonEnableForShopsRange => (_$nextButtonEnableForShopsRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForShopsRange, name: '_ActorHairDressersCreatePageStore.nextButtonEnableForShopsRange'))
      .value;
  Computed<bool> _$previousButtonEnableForShopsRangeComputed;

  @override
  bool get previousButtonEnableForShopsRange => (_$previousButtonEnableForShopsRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForShopsRange, name: '_ActorHairDressersCreatePageStore.previousButtonEnableForShopsRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorHairDressersCreatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorHairDressersCreatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorHairDressersCreatePageStore.validationAttributeErrorMessageMap');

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

  final _$shopsQueryLimitAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsQueryLimit');

  @override
  int get shopsQueryLimit {
    _$shopsQueryLimitAtom.reportRead();
    return super.shopsQueryLimit;
  }

  @override
  set shopsQueryLimit(int value) {
    _$shopsQueryLimitAtom.reportWrite(value, super.shopsQueryLimit, () {
      super.shopsQueryLimit = value;
    });
  }

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsTablePageNumber');

  @override
  int get shopsTablePageNumber {
    _$shopsTablePageNumberAtom.reportRead();
    return super.shopsTablePageNumber;
  }

  @override
  set shopsTablePageNumber(int value) {
    _$shopsTablePageNumberAtom.reportWrite(value, super.shopsTablePageNumber, () {
      super.shopsTablePageNumber = value;
    });
  }

  final _$hairDresserShopsStoreRangeFutureAtom = Atom(name: '_ActorHairDressersCreatePageStore.hairDresserShopsStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get hairDresserShopsStoreRangeFuture {
    _$hairDresserShopsStoreRangeFutureAtom.reportRead();
    return super.hairDresserShopsStoreRangeFuture;
  }

  @override
  set hairDresserShopsStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$hairDresserShopsStoreRangeFutureAtom.reportWrite(value, super.hairDresserShopsStoreRangeFuture, () {
      super.hairDresserShopsStoreRangeFuture = value;
    });
  }

  final _$shopsSortColumnIndexRangeAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortColumnIndexRange');

  @override
  int get shopsSortColumnIndexRange {
    _$shopsSortColumnIndexRangeAtom.reportRead();
    return super.shopsSortColumnIndexRange;
  }

  @override
  set shopsSortColumnIndexRange(int value) {
    _$shopsSortColumnIndexRangeAtom.reportWrite(value, super.shopsSortColumnIndexRange, () {
      super.shopsSortColumnIndexRange = value;
    });
  }

  final _$shopsSortColumnNameRangeAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortColumnNameRange');

  @override
  String get shopsSortColumnNameRange {
    _$shopsSortColumnNameRangeAtom.reportRead();
    return super.shopsSortColumnNameRange;
  }

  @override
  set shopsSortColumnNameRange(String value) {
    _$shopsSortColumnNameRangeAtom.reportWrite(value, super.shopsSortColumnNameRange, () {
      super.shopsSortColumnNameRange = value;
    });
  }

  final _$shopsSortAscRangeAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortAscRange');

  @override
  bool get shopsSortAscRange {
    _$shopsSortAscRangeAtom.reportRead();
    return super.shopsSortAscRange;
  }

  @override
  set shopsSortAscRange(bool value) {
    _$shopsSortAscRangeAtom.reportWrite(value, super.shopsSortAscRange, () {
      super.shopsSortAscRange = value;
    });
  }

  final _$shopsStoreRangeListAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsStoreRangeList');

  @override
  List<StrangePackageNameShopsServicesHairSalonStore> get shopsStoreRangeList {
    _$shopsStoreRangeListAtom.reportRead();
    return super.shopsStoreRangeList;
  }

  @override
  set shopsStoreRangeList(List<StrangePackageNameShopsServicesHairSalonStore> value) {
    _$shopsStoreRangeListAtom.reportWrite(value, super.shopsStoreRangeList, () {
      super.shopsStoreRangeList = value;
    });
  }

  final _$nextPageCounterForShopsRangeAtom = Atom(name: '_ActorHairDressersCreatePageStore.nextPageCounterForShopsRange');

  @override
  int get nextPageCounterForShopsRange {
    _$nextPageCounterForShopsRangeAtom.reportRead();
    return super.nextPageCounterForShopsRange;
  }

  @override
  set nextPageCounterForShopsRange(int value) {
    _$nextPageCounterForShopsRangeAtom.reportWrite(value, super.nextPageCounterForShopsRange, () {
      super.nextPageCounterForShopsRange = value;
    });
  }

  final _$nextPageIsEmptyForShopsRangeAtom = Atom(name: '_ActorHairDressersCreatePageStore.nextPageIsEmptyForShopsRange');

  @override
  bool get nextPageIsEmptyForShopsRange {
    _$nextPageIsEmptyForShopsRangeAtom.reportRead();
    return super.nextPageIsEmptyForShopsRange;
  }

  @override
  set nextPageIsEmptyForShopsRange(bool value) {
    _$nextPageIsEmptyForShopsRangeAtom.reportWrite(value, super.nextPageIsEmptyForShopsRange, () {
      super.nextPageIsEmptyForShopsRange = value;
    });
  }

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortColumnIndex');

  @override
  int get shopsSortColumnIndex {
    _$shopsSortColumnIndexAtom.reportRead();
    return super.shopsSortColumnIndex;
  }

  @override
  set shopsSortColumnIndex(int value) {
    _$shopsSortColumnIndexAtom.reportWrite(value, super.shopsSortColumnIndex, () {
      super.shopsSortColumnIndex = value;
    });
  }

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortColumnName');

  @override
  String get shopsSortColumnName {
    _$shopsSortColumnNameAtom.reportRead();
    return super.shopsSortColumnName;
  }

  @override
  set shopsSortColumnName(String value) {
    _$shopsSortColumnNameAtom.reportWrite(value, super.shopsSortColumnName, () {
      super.shopsSortColumnName = value;
    });
  }

  final _$shopsSortAscAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortAsc');

  @override
  bool get shopsSortAsc {
    _$shopsSortAscAtom.reportRead();
    return super.shopsSortAsc;
  }

  @override
  set shopsSortAsc(bool value) {
    _$shopsSortAscAtom.reportWrite(value, super.shopsSortAsc, () {
      super.shopsSortAsc = value;
    });
  }

  final _$shopsSortCompareAtom = Atom(name: '_ActorHairDressersCreatePageStore.shopsSortCompare');

  @override
  Comparator<dynamic> get shopsSortCompare {
    _$shopsSortCompareAtom.reportRead();
    return super.shopsSortCompare;
  }

  @override
  set shopsSortCompare(Comparator<dynamic> value) {
    _$shopsSortCompareAtom.reportWrite(value, super.shopsSortCompare, () {
      super.shopsSortCompare = value;
    });
  }

  final _$hairDresserShopsStoreFutureAtom = Atom(name: '_ActorHairDressersCreatePageStore.hairDresserShopsStoreFuture');

  @override
  ObservableFuture<dynamic> get hairDresserShopsStoreFuture {
    _$hairDresserShopsStoreFutureAtom.reportRead();
    return super.hairDresserShopsStoreFuture;
  }

  @override
  set hairDresserShopsStoreFuture(ObservableFuture<dynamic> value) {
    _$hairDresserShopsStoreFutureAtom.reportWrite(value, super.hairDresserShopsStoreFuture, () {
      super.hairDresserShopsStoreFuture = value;
    });
  }

  final _$getDefaultsAsyncAction = AsyncAction('_ActorHairDressersCreatePageStore.getDefaults');

  @override
  Future<HairDresserStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$validateAsyncAction = AsyncAction('_ActorHairDressersCreatePageStore.validate');

  @override
  Future<HairDresserStore> validate(HairDresserStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$getRangeForShopsAsyncAction = AsyncAction('_ActorHairDressersCreatePageStore.getRangeForShops');

  @override
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> getRangeForShops(HairDresserStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForShopsAsyncAction
        .run(() => super.getRangeForShops(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$addShopsAsyncAction = AsyncAction('_ActorHairDressersCreatePageStore.addShops');

  @override
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> addShops(
      HairDresserStore ownerStore, List<StrangePackageNameShopsServicesHairSalonStore> selectedStore) {
    return _$addShopsAsyncAction.run(() => super.addShops(ownerStore, selectedStore));
  }

  final _$removeShopsAsyncAction = AsyncAction('_ActorHairDressersCreatePageStore.removeShops');

  @override
  Future<void> removeShops(HairDresserStore ownerStore, StrangePackageNameShopsServicesHairSalonStore selectedStore) {
    return _$removeShopsAsyncAction.run(() => super.removeShops(ownerStore, selectedStore));
  }

  final _$setShopsAsyncAction = AsyncAction('_ActorHairDressersCreatePageStore.setShops');

  @override
  Future<void> setShops(HairDresserStore ownerStore, List<StrangePackageNameShopsServicesHairSalonStore> selectedStore) {
    return _$setShopsAsyncAction.run(() => super.setShops(ownerStore, selectedStore));
  }

  final _$_ActorHairDressersCreatePageStoreActionController = ActionController(name: '_ActorHairDressersCreatePageStore');

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorHairDressersCreatePageStoreActionController.startAction(name: '_ActorHairDressersCreatePageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorHairDressersCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorHairDressersCreatePageStoreActionController.startAction(name: '_ActorHairDressersCreatePageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorHairDressersCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSortRange(HairDresserStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_ActorHairDressersCreatePageStoreActionController.startAction(name: '_ActorHairDressersCreatePageStore.shopsSetSortRange');
    try {
      return super.shopsSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_ActorHairDressersCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, HairDresserStore store) {
    final _$actionInfo = _$_ActorHairDressersCreatePageStoreActionController.startAction(name: '_ActorHairDressersCreatePageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorHairDressersCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
shopsQueryLimit: ${shopsQueryLimit},
shopsTablePageNumber: ${shopsTablePageNumber},
hairDresserShopsStoreRangeFuture: ${hairDresserShopsStoreRangeFuture},
shopsSortColumnIndexRange: ${shopsSortColumnIndexRange},
shopsSortColumnNameRange: ${shopsSortColumnNameRange},
shopsSortAscRange: ${shopsSortAscRange},
shopsStoreRangeList: ${shopsStoreRangeList},
nextPageCounterForShopsRange: ${nextPageCounterForShopsRange},
nextPageIsEmptyForShopsRange: ${nextPageIsEmptyForShopsRange},
shopsSortColumnIndex: ${shopsSortColumnIndex},
shopsSortColumnName: ${shopsSortColumnName},
shopsSortAsc: ${shopsSortAsc},
shopsSortCompare: ${shopsSortCompare},
hairDresserShopsStoreFuture: ${hairDresserShopsStoreFuture},
shopsTableItemsRangeStart: ${shopsTableItemsRangeStart},
shopsTableItemsRangeEnd: ${shopsTableItemsRangeEnd},
shopsTablePreviousEnable: ${shopsTablePreviousEnable},
shopsTableNextEnable: ${shopsTableNextEnable},
shopsTablePagingList: ${shopsTablePagingList},
shopsTableForRangeItemsRangeStart: ${shopsTableForRangeItemsRangeStart},
shopsTableForRangeItemsRangeEnd: ${shopsTableForRangeItemsRangeEnd},
nextButtonEnableForShopsRange: ${nextButtonEnableForShopsRange},
previousButtonEnableForShopsRange: ${previousButtonEnableForShopsRange}
    ''';
  }
}

mixin _$ActorHairDressersCreateShopsDialogStore on _ActorHairDressersCreateShopsDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_ActorHairDressersCreateShopsDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_ActorHairDressersCreateShopsDialogStore.searchButtonEnabled'))
          .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_ActorHairDressersCreateShopsDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_ActorHairDressersCreateShopsDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_ActorHairDressersCreateShopsDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_ActorHairDressersCreateShopsDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_ActorHairDressersCreateShopsDialogStoreActionController = ActionController(name: '_ActorHairDressersCreateShopsDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorHairDressersCreateShopsDialogStoreActionController.startAction(name: '_ActorHairDressersCreateShopsDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorHairDressersCreateShopsDialogStoreActionController.endAction(_$actionInfo);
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
