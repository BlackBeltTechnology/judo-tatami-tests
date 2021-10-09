// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet.origin.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetOriginViewPageStore on _BouquetOriginViewPageStore, Store {
  Computed<int> _$flowersTableItemsRangeStartComputed;

  @override
  int get flowersTableItemsRangeStart => (_$flowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeStart, name: '_BouquetOriginViewPageStore.flowersTableItemsRangeStart'))
      .value;
  Computed<int> _$flowersTableItemsRangeEndComputed;

  @override
  int get flowersTableItemsRangeEnd => (_$flowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeEnd, name: '_BouquetOriginViewPageStore.flowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$flowersTablePreviousEnableComputed;

  @override
  bool get flowersTablePreviousEnable => (_$flowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.flowersTablePreviousEnable, name: '_BouquetOriginViewPageStore.flowersTablePreviousEnable'))
      .value;
  Computed<bool> _$flowersTableNextEnableComputed;

  @override
  bool get flowersTableNextEnable =>
      (_$flowersTableNextEnableComputed ??= Computed<bool>(() => super.flowersTableNextEnable, name: '_BouquetOriginViewPageStore.flowersTableNextEnable'))
          .value;
  Computed<List<FlowerStore>> _$flowersTablePagingListComputed;

  @override
  List<FlowerStore> get flowersTablePagingList => (_$flowersTablePagingListComputed ??=
          Computed<List<FlowerStore>>(() => super.flowersTablePagingList, name: '_BouquetOriginViewPageStore.flowersTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_BouquetOriginViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetOriginViewPageStore.targetStore');

  @override
  GardenStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GardenStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$flowersQueryLimitAtom = Atom(name: '_BouquetOriginViewPageStore.flowersQueryLimit');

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

  final _$flowersTablePageNumberAtom = Atom(name: '_BouquetOriginViewPageStore.flowersTablePageNumber');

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

  final _$flowersSortColumnIndexAtom = Atom(name: '_BouquetOriginViewPageStore.flowersSortColumnIndex');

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

  final _$flowersSortColumnNameAtom = Atom(name: '_BouquetOriginViewPageStore.flowersSortColumnName');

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

  final _$flowersSortAscAtom = Atom(name: '_BouquetOriginViewPageStore.flowersSortAsc');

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

  final _$flowersSortCompareAtom = Atom(name: '_BouquetOriginViewPageStore.flowersSortCompare');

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

  final _$gardenFlowersStoreFutureAtom = Atom(name: '_BouquetOriginViewPageStore.gardenFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenFlowersStoreFuture {
    _$gardenFlowersStoreFutureAtom.reportRead();
    return super.gardenFlowersStoreFuture;
  }

  @override
  set gardenFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenFlowersStoreFutureAtom.reportWrite(value, super.gardenFlowersStoreFuture, () {
      super.gardenFlowersStoreFuture = value;
    });
  }

  final _$gardenGnomeStoreFutureAtom = Atom(name: '_BouquetOriginViewPageStore.gardenGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenGnomeStoreFuture {
    _$gardenGnomeStoreFutureAtom.reportRead();
    return super.gardenGnomeStoreFuture;
  }

  @override
  set gardenGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenGnomeStoreFutureAtom.reportWrite(value, super.gardenGnomeStoreFuture, () {
      super.gardenGnomeStoreFuture = value;
    });
  }

  final _$refreshGardenAsyncAction = AsyncAction('_BouquetOriginViewPageStore.refreshGarden');

  @override
  Future<void> refreshGarden(GardenStore targetStore) {
    return _$refreshGardenAsyncAction.run(() => super.refreshGarden(targetStore));
  }

  final _$createFlowersAsyncAction = AsyncAction('_BouquetOriginViewPageStore.createFlowers');

  @override
  Future<void> createFlowers(GardenStore ownerStore, FlowerStore targetStore) {
    return _$createFlowersAsyncAction.run(() => super.createFlowers(ownerStore, targetStore));
  }

  final _$deleteFlowersFlowerAsyncAction = AsyncAction('_BouquetOriginViewPageStore.deleteFlowersFlower');

  @override
  Future<void> deleteFlowersFlower(FlowerStore targetStore, GardenStore ownerStore) {
    return _$deleteFlowersFlowerAsyncAction.run(() => super.deleteFlowersFlower(targetStore, ownerStore));
  }

  final _$updateFlowersFlowerAsyncAction = AsyncAction('_BouquetOriginViewPageStore.updateFlowersFlower');

  @override
  Future<void> updateFlowersFlower(FlowerStore targetStore, GardenStore ownerStore) {
    return _$updateFlowersFlowerAsyncAction.run(() => super.updateFlowersFlower(targetStore, ownerStore));
  }

  final _$_BouquetOriginViewPageStoreActionController = ActionController(name: '_BouquetOriginViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BouquetOriginViewPageStoreActionController.startAction(name: '_BouquetOriginViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BouquetOriginViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTableNextPage() {
    final _$actionInfo = _$_BouquetOriginViewPageStoreActionController.startAction(name: '_BouquetOriginViewPageStore.flowersTableNextPage');
    try {
      return super.flowersTableNextPage();
    } finally {
      _$_BouquetOriginViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTablePreviousPage() {
    final _$actionInfo = _$_BouquetOriginViewPageStoreActionController.startAction(name: '_BouquetOriginViewPageStore.flowersTablePreviousPage');
    try {
      return super.flowersTablePreviousPage();
    } finally {
      _$_BouquetOriginViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, GardenStore store) {
    final _$actionInfo = _$_BouquetOriginViewPageStoreActionController.startAction(name: '_BouquetOriginViewPageStore.flowersSetSort');
    try {
      return super.flowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_BouquetOriginViewPageStoreActionController.endAction(_$actionInfo);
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
gardenFlowersStoreFuture: ${gardenFlowersStoreFuture},
gardenGnomeStoreFuture: ${gardenGnomeStoreFuture},
flowersTableItemsRangeStart: ${flowersTableItemsRangeStart},
flowersTableItemsRangeEnd: ${flowersTableItemsRangeEnd},
flowersTablePreviousEnable: ${flowersTablePreviousEnable},
flowersTableNextEnable: ${flowersTableNextEnable},
flowersTablePagingList: ${flowersTablePagingList}
    ''';
  }
}
