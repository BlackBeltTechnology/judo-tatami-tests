// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.farmers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorFarmersViewPageStore on _ActorFarmersViewPageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorFarmersViewPageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd =>
      (_$shopsTableItemsRangeEndComputed ??= Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorFarmersViewPageStore.shopsTableItemsRangeEnd'))
          .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable =>
      (_$shopsTablePreviousEnableComputed ??= Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorFarmersViewPageStore.shopsTablePreviousEnable'))
          .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorFarmersViewPageStore.shopsTableNextEnable')).value;
  Computed<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> get shopsTablePagingList => (_$shopsTablePagingListComputed ??=
          Computed<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>>(() => super.shopsTablePagingList,
              name: '_ActorFarmersViewPageStore.shopsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorFarmersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorFarmersViewPageStore.targetStore');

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

  final _$shopsQueryLimitAtom = Atom(name: '_ActorFarmersViewPageStore.shopsQueryLimit');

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

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorFarmersViewPageStore.shopsTablePageNumber');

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

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorFarmersViewPageStore.shopsSortColumnIndex');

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

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorFarmersViewPageStore.shopsSortColumnName');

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

  final _$shopsSortAscAtom = Atom(name: '_ActorFarmersViewPageStore.shopsSortAsc');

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

  final _$shopsSortCompareAtom = Atom(name: '_ActorFarmersViewPageStore.shopsSortCompare');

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

  final _$farmerShopsStoreFutureAtom = Atom(name: '_ActorFarmersViewPageStore.farmerShopsStoreFuture');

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

  final _$refreshFarmerAsyncAction = AsyncAction('_ActorFarmersViewPageStore.refreshFarmer');

  @override
  Future<void> refreshFarmer(FarmerStore targetStore) {
    return _$refreshFarmerAsyncAction.run(() => super.refreshFarmer(targetStore));
  }

  final _$updateFarmerAsyncAction = AsyncAction('_ActorFarmersViewPageStore.updateFarmer');

  @override
  Future<void> updateFarmer(FarmerStore newTargetStore, FarmerStore oldTargetStore) {
    return _$updateFarmerAsyncAction.run(() => super.updateFarmer(newTargetStore, oldTargetStore));
  }

  final _$deleteFarmerAsyncAction = AsyncAction('_ActorFarmersViewPageStore.deleteFarmer');

  @override
  Future<void> deleteFarmer(FarmerStore targetStore) {
    return _$deleteFarmerAsyncAction.run(() => super.deleteFarmer(targetStore));
  }

  final _$createShopsAsyncAction = AsyncAction('_ActorFarmersViewPageStore.createShops');

  @override
  Future<void> createShops(FarmerStore ownerStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) {
    return _$createShopsAsyncAction.run(() => super.createShops(ownerStore, targetStore));
  }

  final _$deleteShopsOrganicMarketAsyncAction = AsyncAction('_ActorFarmersViewPageStore.deleteShopsOrganicMarket');

  @override
  Future<void> deleteShopsOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore, FarmerStore ownerStore) {
    return _$deleteShopsOrganicMarketAsyncAction.run(() => super.deleteShopsOrganicMarket(targetStore, ownerStore));
  }

  final _$updateShopsOrganicMarketAsyncAction = AsyncAction('_ActorFarmersViewPageStore.updateShopsOrganicMarket');

  @override
  Future<void> updateShopsOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore, FarmerStore ownerStore) {
    return _$updateShopsOrganicMarketAsyncAction.run(() => super.updateShopsOrganicMarket(targetStore, ownerStore));
  }

  final _$_ActorFarmersViewPageStoreActionController = ActionController(name: '_ActorFarmersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorFarmersViewPageStoreActionController.startAction(name: '_ActorFarmersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorFarmersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorFarmersViewPageStoreActionController.startAction(name: '_ActorFarmersViewPageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorFarmersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorFarmersViewPageStoreActionController.startAction(name: '_ActorFarmersViewPageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorFarmersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, FarmerStore store) {
    final _$actionInfo = _$_ActorFarmersViewPageStoreActionController.startAction(name: '_ActorFarmersViewPageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorFarmersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
shopsQueryLimit: ${shopsQueryLimit},
shopsTablePageNumber: ${shopsTablePageNumber},
shopsSortColumnIndex: ${shopsSortColumnIndex},
shopsSortColumnName: ${shopsSortColumnName},
shopsSortAsc: ${shopsSortAsc},
shopsSortCompare: ${shopsSortCompare},
farmerShopsStoreFuture: ${farmerShopsStoreFuture},
shopsTableItemsRangeStart: ${shopsTableItemsRangeStart},
shopsTableItemsRangeEnd: ${shopsTableItemsRangeEnd},
shopsTablePreviousEnable: ${shopsTablePreviousEnable},
shopsTableNextEnable: ${shopsTableNextEnable},
shopsTablePagingList: ${shopsTablePagingList}
    ''';
  }
}
