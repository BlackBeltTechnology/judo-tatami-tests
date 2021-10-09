// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.farmers.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorFarmersUpdatePageStore on _ActorFarmersUpdatePageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorFarmersUpdatePageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd =>
      (_$shopsTableItemsRangeEndComputed ??= Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorFarmersUpdatePageStore.shopsTableItemsRangeEnd'))
          .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable => (_$shopsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorFarmersUpdatePageStore.shopsTablePreviousEnable'))
      .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorFarmersUpdatePageStore.shopsTableNextEnable')).value;
  Computed<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> get shopsTablePagingList => (_$shopsTablePagingListComputed ??=
          Computed<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>>(() => super.shopsTablePagingList,
              name: '_ActorFarmersUpdatePageStore.shopsTablePagingList'))
      .value;
  Computed<int> _$shopsTableForRangeItemsRangeStartComputed;

  @override
  int get shopsTableForRangeItemsRangeStart => (_$shopsTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableForRangeItemsRangeStart, name: '_ActorFarmersUpdatePageStore.shopsTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableForRangeItemsRangeEndComputed;

  @override
  int get shopsTableForRangeItemsRangeEnd => (_$shopsTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.shopsTableForRangeItemsRangeEnd, name: '_ActorFarmersUpdatePageStore.shopsTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForShopsRangeComputed;

  @override
  bool get nextButtonEnableForShopsRange => (_$nextButtonEnableForShopsRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForShopsRange, name: '_ActorFarmersUpdatePageStore.nextButtonEnableForShopsRange'))
      .value;
  Computed<bool> _$previousButtonEnableForShopsRangeComputed;

  @override
  bool get previousButtonEnableForShopsRange => (_$previousButtonEnableForShopsRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForShopsRange, name: '_ActorFarmersUpdatePageStore.previousButtonEnableForShopsRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorFarmersUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorFarmersUpdatePageStore.targetStore');

  @override
  FarmerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FarmerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorFarmersUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$shopsQueryLimitAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsQueryLimit');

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

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsTablePageNumber');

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

  final _$farmerShopsStoreRangeFutureAtom = Atom(name: '_ActorFarmersUpdatePageStore.farmerShopsStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get farmerShopsStoreRangeFuture {
    _$farmerShopsStoreRangeFutureAtom.reportRead();
    return super.farmerShopsStoreRangeFuture;
  }

  @override
  set farmerShopsStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$farmerShopsStoreRangeFutureAtom.reportWrite(value, super.farmerShopsStoreRangeFuture, () {
      super.farmerShopsStoreRangeFuture = value;
    });
  }

  final _$shopsSortColumnIndexRangeAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortColumnIndexRange');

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

  final _$shopsSortColumnNameRangeAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortColumnNameRange');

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

  final _$shopsSortAscRangeAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortAscRange');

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

  final _$shopsStoreRangeListAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsStoreRangeList');

  @override
  List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> get shopsStoreRangeList {
    _$shopsStoreRangeListAtom.reportRead();
    return super.shopsStoreRangeList;
  }

  @override
  set shopsStoreRangeList(List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> value) {
    _$shopsStoreRangeListAtom.reportWrite(value, super.shopsStoreRangeList, () {
      super.shopsStoreRangeList = value;
    });
  }

  final _$nextPageCounterForShopsRangeAtom = Atom(name: '_ActorFarmersUpdatePageStore.nextPageCounterForShopsRange');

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

  final _$nextPageIsEmptyForShopsRangeAtom = Atom(name: '_ActorFarmersUpdatePageStore.nextPageIsEmptyForShopsRange');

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

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortColumnIndex');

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

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortColumnName');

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

  final _$shopsSortAscAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortAsc');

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

  final _$shopsSortCompareAtom = Atom(name: '_ActorFarmersUpdatePageStore.shopsSortCompare');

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

  final _$farmerShopsStoreFutureAtom = Atom(name: '_ActorFarmersUpdatePageStore.farmerShopsStoreFuture');

  @override
  ObservableFuture<dynamic> get farmerShopsStoreFuture {
    _$farmerShopsStoreFutureAtom.reportRead();
    return super.farmerShopsStoreFuture;
  }

  @override
  set farmerShopsStoreFuture(ObservableFuture<dynamic> value) {
    _$farmerShopsStoreFutureAtom.reportWrite(value, super.farmerShopsStoreFuture, () {
      super.farmerShopsStoreFuture = value;
    });
  }

  final _$refreshFarmerAsyncAction = AsyncAction('_ActorFarmersUpdatePageStore.refreshFarmer');

  @override
  Future<void> refreshFarmer(FarmerStore targetStore) {
    return _$refreshFarmerAsyncAction.run(() => super.refreshFarmer(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorFarmersUpdatePageStore.validate');

  @override
  Future<FarmerStore> validate(FarmerStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$getRangeForShopsAsyncAction = AsyncAction('_ActorFarmersUpdatePageStore.getRangeForShops');

  @override
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> getRangeForShops(FarmerStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForShopsAsyncAction
        .run(() => super.getRangeForShops(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$addShopsAsyncAction = AsyncAction('_ActorFarmersUpdatePageStore.addShops');

  @override
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> addShops(
      FarmerStore ownerStore, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selectedStore) {
    return _$addShopsAsyncAction.run(() => super.addShops(ownerStore, selectedStore));
  }

  final _$removeShopsAsyncAction = AsyncAction('_ActorFarmersUpdatePageStore.removeShops');

  @override
  Future<void> removeShops(FarmerStore ownerStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore selectedStore) {
    return _$removeShopsAsyncAction.run(() => super.removeShops(ownerStore, selectedStore));
  }

  final _$setShopsAsyncAction = AsyncAction('_ActorFarmersUpdatePageStore.setShops');

  @override
  Future<void> setShops(FarmerStore ownerStore, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selectedStore) {
    return _$setShopsAsyncAction.run(() => super.setShops(ownerStore, selectedStore));
  }

  final _$_ActorFarmersUpdatePageStoreActionController = ActionController(name: '_ActorFarmersUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorFarmersUpdatePageStoreActionController.startAction(name: '_ActorFarmersUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorFarmersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorFarmersUpdatePageStoreActionController.startAction(name: '_ActorFarmersUpdatePageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorFarmersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorFarmersUpdatePageStoreActionController.startAction(name: '_ActorFarmersUpdatePageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorFarmersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSortRange(FarmerStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_ActorFarmersUpdatePageStoreActionController.startAction(name: '_ActorFarmersUpdatePageStore.shopsSetSortRange');
    try {
      return super.shopsSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_ActorFarmersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, FarmerStore store) {
    final _$actionInfo = _$_ActorFarmersUpdatePageStoreActionController.startAction(name: '_ActorFarmersUpdatePageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorFarmersUpdatePageStoreActionController.endAction(_$actionInfo);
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
farmerShopsStoreRangeFuture: ${farmerShopsStoreRangeFuture},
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
farmerShopsStoreFuture: ${farmerShopsStoreFuture},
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

mixin _$ActorFarmersUpdateShopsDialogStore on _ActorFarmersUpdateShopsDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_ActorFarmersUpdateShopsDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_ActorFarmersUpdateShopsDialogStore.searchButtonEnabled'))
          .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_ActorFarmersUpdateShopsDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_ActorFarmersUpdateShopsDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_ActorFarmersUpdateShopsDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_ActorFarmersUpdateShopsDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_ActorFarmersUpdateShopsDialogStoreActionController = ActionController(name: '_ActorFarmersUpdateShopsDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorFarmersUpdateShopsDialogStoreActionController.startAction(name: '_ActorFarmersUpdateShopsDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorFarmersUpdateShopsDialogStoreActionController.endAction(_$actionInfo);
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
