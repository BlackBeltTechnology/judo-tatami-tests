// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.lawn.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoLawnViewPageStore on _GardenInfoLawnViewPageStore, Store {
  Computed<int> _$flowersTableItemsRangeStartComputed;

  @override
  int get flowersTableItemsRangeStart => (_$flowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeStart, name: '_GardenInfoLawnViewPageStore.flowersTableItemsRangeStart'))
      .value;
  Computed<int> _$flowersTableItemsRangeEndComputed;

  @override
  int get flowersTableItemsRangeEnd => (_$flowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeEnd, name: '_GardenInfoLawnViewPageStore.flowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$flowersTablePreviousEnableComputed;

  @override
  bool get flowersTablePreviousEnable => (_$flowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.flowersTablePreviousEnable, name: '_GardenInfoLawnViewPageStore.flowersTablePreviousEnable'))
      .value;
  Computed<bool> _$flowersTableNextEnableComputed;

  @override
  bool get flowersTableNextEnable =>
      (_$flowersTableNextEnableComputed ??= Computed<bool>(() => super.flowersTableNextEnable, name: '_GardenInfoLawnViewPageStore.flowersTableNextEnable'))
          .value;
  Computed<List<FlowerStore>> _$flowersTablePagingListComputed;

  @override
  List<FlowerStore> get flowersTablePagingList => (_$flowersTablePagingListComputed ??=
          Computed<List<FlowerStore>>(() => super.flowersTablePagingList, name: '_GardenInfoLawnViewPageStore.flowersTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_GardenInfoLawnViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoLawnViewPageStore.targetStore');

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

  final _$flowersQueryLimitAtom = Atom(name: '_GardenInfoLawnViewPageStore.flowersQueryLimit');

  @override
  int get flowersQueryLimit {
    _$flowersQueryLimitAtom.reportRead();
    return super.flowersQueryLimit;
  }

  @override
  set flowersQueryLimit(int value) {
    _$flowersQueryLimitAtom.reportWrite(value, super.flowersQueryLimit, () {
      super.flowersQueryLimit = value;
    });
  }

  final _$flowersTablePageNumberAtom = Atom(name: '_GardenInfoLawnViewPageStore.flowersTablePageNumber');

  @override
  int get flowersTablePageNumber {
    _$flowersTablePageNumberAtom.reportRead();
    return super.flowersTablePageNumber;
  }

  @override
  set flowersTablePageNumber(int value) {
    _$flowersTablePageNumberAtom.reportWrite(value, super.flowersTablePageNumber, () {
      super.flowersTablePageNumber = value;
    });
  }

  final _$flowersSortColumnIndexAtom = Atom(name: '_GardenInfoLawnViewPageStore.flowersSortColumnIndex');

  @override
  int get flowersSortColumnIndex {
    _$flowersSortColumnIndexAtom.reportRead();
    return super.flowersSortColumnIndex;
  }

  @override
  set flowersSortColumnIndex(int value) {
    _$flowersSortColumnIndexAtom.reportWrite(value, super.flowersSortColumnIndex, () {
      super.flowersSortColumnIndex = value;
    });
  }

  final _$flowersSortColumnNameAtom = Atom(name: '_GardenInfoLawnViewPageStore.flowersSortColumnName');

  @override
  String get flowersSortColumnName {
    _$flowersSortColumnNameAtom.reportRead();
    return super.flowersSortColumnName;
  }

  @override
  set flowersSortColumnName(String value) {
    _$flowersSortColumnNameAtom.reportWrite(value, super.flowersSortColumnName, () {
      super.flowersSortColumnName = value;
    });
  }

  final _$flowersSortAscAtom = Atom(name: '_GardenInfoLawnViewPageStore.flowersSortAsc');

  @override
  bool get flowersSortAsc {
    _$flowersSortAscAtom.reportRead();
    return super.flowersSortAsc;
  }

  @override
  set flowersSortAsc(bool value) {
    _$flowersSortAscAtom.reportWrite(value, super.flowersSortAsc, () {
      super.flowersSortAsc = value;
    });
  }

  final _$flowersSortCompareAtom = Atom(name: '_GardenInfoLawnViewPageStore.flowersSortCompare');

  @override
  Comparator<dynamic> get flowersSortCompare {
    _$flowersSortCompareAtom.reportRead();
    return super.flowersSortCompare;
  }

  @override
  set flowersSortCompare(Comparator<dynamic> value) {
    _$flowersSortCompareAtom.reportWrite(value, super.flowersSortCompare, () {
      super.flowersSortCompare = value;
    });
  }

  final _$lawnFlowersStoreFutureAtom = Atom(name: '_GardenInfoLawnViewPageStore.lawnFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get lawnFlowersStoreFuture {
    _$lawnFlowersStoreFutureAtom.reportRead();
    return super.lawnFlowersStoreFuture;
  }

  @override
  set lawnFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$lawnFlowersStoreFutureAtom.reportWrite(value, super.lawnFlowersStoreFuture, () {
      super.lawnFlowersStoreFuture = value;
    });
  }

  final _$lawnGnomeStoreFutureAtom = Atom(name: '_GardenInfoLawnViewPageStore.lawnGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get lawnGnomeStoreFuture {
    _$lawnGnomeStoreFutureAtom.reportRead();
    return super.lawnGnomeStoreFuture;
  }

  @override
  set lawnGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$lawnGnomeStoreFutureAtom.reportWrite(value, super.lawnGnomeStoreFuture, () {
      super.lawnGnomeStoreFuture = value;
    });
  }

  final _$refreshLawnAsyncAction = AsyncAction('_GardenInfoLawnViewPageStore.refreshLawn');

  @override
  Future<void> refreshLawn(LawnStore targetStore) {
    return _$refreshLawnAsyncAction.run(() => super.refreshLawn(targetStore));
  }

  final _$createFlowersAsyncAction = AsyncAction('_GardenInfoLawnViewPageStore.createFlowers');

  @override
  Future<void> createFlowers(LawnStore ownerStore, FlowerStore targetStore) {
    return _$createFlowersAsyncAction.run(() => super.createFlowers(ownerStore, targetStore));
  }

  final _$deleteFlowersFlowerAsyncAction = AsyncAction('_GardenInfoLawnViewPageStore.deleteFlowersFlower');

  @override
  Future<void> deleteFlowersFlower(FlowerStore targetStore, LawnStore ownerStore) {
    return _$deleteFlowersFlowerAsyncAction.run(() => super.deleteFlowersFlower(targetStore, ownerStore));
  }

  final _$updateFlowersFlowerAsyncAction = AsyncAction('_GardenInfoLawnViewPageStore.updateFlowersFlower');

  @override
  Future<void> updateFlowersFlower(FlowerStore targetStore, LawnStore ownerStore) {
    return _$updateFlowersFlowerAsyncAction.run(() => super.updateFlowersFlower(targetStore, ownerStore));
  }

  final _$_GardenInfoLawnViewPageStoreActionController = ActionController(name: '_GardenInfoLawnViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenInfoLawnViewPageStoreActionController.startAction(name: '_GardenInfoLawnViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenInfoLawnViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTableNextPage() {
    final _$actionInfo = _$_GardenInfoLawnViewPageStoreActionController.startAction(name: '_GardenInfoLawnViewPageStore.flowersTableNextPage');
    try {
      return super.flowersTableNextPage();
    } finally {
      _$_GardenInfoLawnViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTablePreviousPage() {
    final _$actionInfo = _$_GardenInfoLawnViewPageStoreActionController.startAction(name: '_GardenInfoLawnViewPageStore.flowersTablePreviousPage');
    try {
      return super.flowersTablePreviousPage();
    } finally {
      _$_GardenInfoLawnViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, LawnStore store) {
    final _$actionInfo = _$_GardenInfoLawnViewPageStoreActionController.startAction(name: '_GardenInfoLawnViewPageStore.flowersSetSort');
    try {
      return super.flowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_GardenInfoLawnViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
flowersQueryLimit: ${flowersQueryLimit},
flowersTablePageNumber: ${flowersTablePageNumber},
flowersSortColumnIndex: ${flowersSortColumnIndex},
flowersSortColumnName: ${flowersSortColumnName},
flowersSortAsc: ${flowersSortAsc},
flowersSortCompare: ${flowersSortCompare},
lawnFlowersStoreFuture: ${lawnFlowersStoreFuture},
lawnGnomeStoreFuture: ${lawnGnomeStoreFuture},
flowersTableItemsRangeStart: ${flowersTableItemsRangeStart},
flowersTableItemsRangeEnd: ${flowersTableItemsRangeEnd},
flowersTablePreviousEnable: ${flowersTablePreviousEnable},
flowersTableNextEnable: ${flowersTableNextEnable},
flowersTablePagingList: ${flowersTablePagingList}
    ''';
  }
}
