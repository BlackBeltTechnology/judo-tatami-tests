// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.owners.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorOwnersUpdatePageStore on _ActorOwnersUpdatePageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorOwnersUpdatePageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd =>
      (_$shopsTableItemsRangeEndComputed ??= Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorOwnersUpdatePageStore.shopsTableItemsRangeEnd'))
          .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable => (_$shopsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorOwnersUpdatePageStore.shopsTablePreviousEnable'))
      .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorOwnersUpdatePageStore.shopsTableNextEnable')).value;
  Computed<List<StrangePackageNameShopsGiftShopStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsGiftShopStore> get shopsTablePagingList => (_$shopsTablePagingListComputed ??=
          Computed<List<StrangePackageNameShopsGiftShopStore>>(() => super.shopsTablePagingList, name: '_ActorOwnersUpdatePageStore.shopsTablePagingList'))
      .value;
  Computed<int> _$shopsTableForRangeItemsRangeStartComputed;

  @override
  int get shopsTableForRangeItemsRangeStart => (_$shopsTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableForRangeItemsRangeStart, name: '_ActorOwnersUpdatePageStore.shopsTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableForRangeItemsRangeEndComputed;

  @override
  int get shopsTableForRangeItemsRangeEnd => (_$shopsTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.shopsTableForRangeItemsRangeEnd, name: '_ActorOwnersUpdatePageStore.shopsTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForShopsRangeComputed;

  @override
  bool get nextButtonEnableForShopsRange => (_$nextButtonEnableForShopsRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForShopsRange, name: '_ActorOwnersUpdatePageStore.nextButtonEnableForShopsRange'))
      .value;
  Computed<bool> _$previousButtonEnableForShopsRangeComputed;

  @override
  bool get previousButtonEnableForShopsRange => (_$previousButtonEnableForShopsRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForShopsRange, name: '_ActorOwnersUpdatePageStore.previousButtonEnableForShopsRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorOwnersUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorOwnersUpdatePageStore.targetStore');

  @override
  OwnerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(OwnerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorOwnersUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$shopsQueryLimitAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsQueryLimit');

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

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsTablePageNumber');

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

  final _$ownerInfoShopsStoreRangeFutureAtom = Atom(name: '_ActorOwnersUpdatePageStore.ownerInfoShopsStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get ownerInfoShopsStoreRangeFuture {
    _$ownerInfoShopsStoreRangeFutureAtom.reportRead();
    return super.ownerInfoShopsStoreRangeFuture;
  }

  @override
  set ownerInfoShopsStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$ownerInfoShopsStoreRangeFutureAtom.reportWrite(value, super.ownerInfoShopsStoreRangeFuture, () {
      super.ownerInfoShopsStoreRangeFuture = value;
    });
  }

  final _$shopsSortColumnIndexRangeAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortColumnIndexRange');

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

  final _$shopsSortColumnNameRangeAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortColumnNameRange');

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

  final _$shopsSortAscRangeAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortAscRange');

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

  final _$shopsStoreRangeListAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsStoreRangeList');

  @override
  List<StrangePackageNameShopsGiftShopStore> get shopsStoreRangeList {
    _$shopsStoreRangeListAtom.reportRead();
    return super.shopsStoreRangeList;
  }

  @override
  set shopsStoreRangeList(List<StrangePackageNameShopsGiftShopStore> value) {
    _$shopsStoreRangeListAtom.reportWrite(value, super.shopsStoreRangeList, () {
      super.shopsStoreRangeList = value;
    });
  }

  final _$nextPageCounterForShopsRangeAtom = Atom(name: '_ActorOwnersUpdatePageStore.nextPageCounterForShopsRange');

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

  final _$nextPageIsEmptyForShopsRangeAtom = Atom(name: '_ActorOwnersUpdatePageStore.nextPageIsEmptyForShopsRange');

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

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortColumnIndex');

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

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortColumnName');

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

  final _$shopsSortAscAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortAsc');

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

  final _$shopsSortCompareAtom = Atom(name: '_ActorOwnersUpdatePageStore.shopsSortCompare');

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

  final _$ownerInfoShopsStoreFutureAtom = Atom(name: '_ActorOwnersUpdatePageStore.ownerInfoShopsStoreFuture');

  @override
  ObservableFuture<dynamic> get ownerInfoShopsStoreFuture {
    _$ownerInfoShopsStoreFutureAtom.reportRead();
    return super.ownerInfoShopsStoreFuture;
  }

  @override
  set ownerInfoShopsStoreFuture(ObservableFuture<dynamic> value) {
    _$ownerInfoShopsStoreFutureAtom.reportWrite(value, super.ownerInfoShopsStoreFuture, () {
      super.ownerInfoShopsStoreFuture = value;
    });
  }

  final _$refreshOwnerInfoAsyncAction = AsyncAction('_ActorOwnersUpdatePageStore.refreshOwnerInfo');

  @override
  Future<void> refreshOwnerInfo(OwnerInfoStore targetStore) {
    return _$refreshOwnerInfoAsyncAction.run(() => super.refreshOwnerInfo(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorOwnersUpdatePageStore.validate');

  @override
  Future<OwnerInfoStore> validate(OwnerInfoStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$getRangeForShopsAsyncAction = AsyncAction('_ActorOwnersUpdatePageStore.getRangeForShops');

  @override
  Future<List<StrangePackageNameShopsGiftShopStore>> getRangeForShops(OwnerInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForShopsAsyncAction
        .run(() => super.getRangeForShops(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$addShopsAsyncAction = AsyncAction('_ActorOwnersUpdatePageStore.addShops');

  @override
  Future<List<StrangePackageNameShopsGiftShopStore>> addShops(OwnerInfoStore ownerStore, List<StrangePackageNameShopsGiftShopStore> selectedStore) {
    return _$addShopsAsyncAction.run(() => super.addShops(ownerStore, selectedStore));
  }

  final _$removeShopsAsyncAction = AsyncAction('_ActorOwnersUpdatePageStore.removeShops');

  @override
  Future<void> removeShops(OwnerInfoStore ownerStore, StrangePackageNameShopsGiftShopStore selectedStore) {
    return _$removeShopsAsyncAction.run(() => super.removeShops(ownerStore, selectedStore));
  }

  final _$setShopsAsyncAction = AsyncAction('_ActorOwnersUpdatePageStore.setShops');

  @override
  Future<void> setShops(OwnerInfoStore ownerStore, List<StrangePackageNameShopsGiftShopStore> selectedStore) {
    return _$setShopsAsyncAction.run(() => super.setShops(ownerStore, selectedStore));
  }

  final _$_ActorOwnersUpdatePageStoreActionController = ActionController(name: '_ActorOwnersUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorOwnersUpdatePageStoreActionController.startAction(name: '_ActorOwnersUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorOwnersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorOwnersUpdatePageStoreActionController.startAction(name: '_ActorOwnersUpdatePageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorOwnersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorOwnersUpdatePageStoreActionController.startAction(name: '_ActorOwnersUpdatePageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorOwnersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSortRange(OwnerInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_ActorOwnersUpdatePageStoreActionController.startAction(name: '_ActorOwnersUpdatePageStore.shopsSetSortRange');
    try {
      return super.shopsSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_ActorOwnersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, OwnerInfoStore store) {
    final _$actionInfo = _$_ActorOwnersUpdatePageStoreActionController.startAction(name: '_ActorOwnersUpdatePageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorOwnersUpdatePageStoreActionController.endAction(_$actionInfo);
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
ownerInfoShopsStoreRangeFuture: ${ownerInfoShopsStoreRangeFuture},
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
ownerInfoShopsStoreFuture: ${ownerInfoShopsStoreFuture},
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

mixin _$ActorOwnersUpdateShopsDialogStore on _ActorOwnersUpdateShopsDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_ActorOwnersUpdateShopsDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled =>
      (_$searchButtonEnabledComputed ??= Computed<bool>(() => super.searchButtonEnabled, name: '_ActorOwnersUpdateShopsDialogStore.searchButtonEnabled')).value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_ActorOwnersUpdateShopsDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_ActorOwnersUpdateShopsDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_ActorOwnersUpdateShopsDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_ActorOwnersUpdateShopsDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_ActorOwnersUpdateShopsDialogStoreActionController = ActionController(name: '_ActorOwnersUpdateShopsDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorOwnersUpdateShopsDialogStoreActionController.startAction(name: '_ActorOwnersUpdateShopsDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorOwnersUpdateShopsDialogStoreActionController.endAction(_$actionInfo);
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
