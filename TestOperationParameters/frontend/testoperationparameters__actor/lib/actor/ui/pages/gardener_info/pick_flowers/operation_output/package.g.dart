// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.gardener_info.pick_flowers.operation_output;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenerInfoPickFlowersOperationOutputPageStore on _GardenerInfoPickFlowersOperationOutputPageStore, Store {
  Computed<int> _$flowersTableItemsRangeStartComputed;

  @override
  int get flowersTableItemsRangeStart => (_$flowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeStart, name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTableItemsRangeStart'))
      .value;
  Computed<int> _$flowersTableItemsRangeEndComputed;

  @override
  int get flowersTableItemsRangeEnd => (_$flowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeEnd, name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$flowersTablePreviousEnableComputed;

  @override
  bool get flowersTablePreviousEnable => (_$flowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.flowersTablePreviousEnable, name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTablePreviousEnable'))
      .value;
  Computed<bool> _$flowersTableNextEnableComputed;

  @override
  bool get flowersTableNextEnable => (_$flowersTableNextEnableComputed ??=
          Computed<bool>(() => super.flowersTableNextEnable, name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTableNextEnable'))
      .value;
  Computed<List<FlowerStore>> _$flowersTablePagingListComputed;

  @override
  List<FlowerStore> get flowersTablePagingList => (_$flowersTablePagingListComputed ??=
          Computed<List<FlowerStore>>(() => super.flowersTablePagingList, name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.targetStore');

  @override
  BouquetStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BouquetStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$outputStoreFutureAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.outputStoreFuture');

  @override
  ObservableFuture<dynamic> get outputStoreFuture {
    _$outputStoreFutureAtom.reportRead();
    return super.outputStoreFuture;
  }

  @override
  set outputStoreFuture(ObservableFuture<dynamic> value) {
    _$outputStoreFutureAtom.reportWrite(value, super.outputStoreFuture, () {
      super.outputStoreFuture = value;
    });
  }

  final _$flowersQueryLimitAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersQueryLimit');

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

  final _$flowersTablePageNumberAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTablePageNumber');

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

  final _$decorationQueryLimitAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.decorationQueryLimit');

  @override
  int get decorationQueryLimit {
    _$decorationQueryLimitAtom.reportRead();
    return super.decorationQueryLimit;
  }

  @override
  set decorationQueryLimit(int value) {
    _$decorationQueryLimitAtom.reportWrite(value, super.decorationQueryLimit, () {
      super.decorationQueryLimit = value;
    });
  }

  final _$bouquetDecorationStoreFutureAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.bouquetDecorationStoreFuture');

  @override
  ObservableFuture<dynamic> get bouquetDecorationStoreFuture {
    _$bouquetDecorationStoreFutureAtom.reportRead();
    return super.bouquetDecorationStoreFuture;
  }

  @override
  set bouquetDecorationStoreFuture(ObservableFuture<dynamic> value) {
    _$bouquetDecorationStoreFutureAtom.reportWrite(value, super.bouquetDecorationStoreFuture, () {
      super.bouquetDecorationStoreFuture = value;
    });
  }

  final _$flowersSortColumnIndexAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersSortColumnIndex');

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

  final _$flowersSortColumnNameAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersSortColumnName');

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

  final _$flowersSortAscAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersSortAsc');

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

  final _$flowersSortCompareAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersSortCompare');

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

  final _$bouquetFlowersStoreFutureAtom = Atom(name: '_GardenerInfoPickFlowersOperationOutputPageStore.bouquetFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get bouquetFlowersStoreFuture {
    _$bouquetFlowersStoreFutureAtom.reportRead();
    return super.bouquetFlowersStoreFuture;
  }

  @override
  set bouquetFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$bouquetFlowersStoreFutureAtom.reportWrite(value, super.bouquetFlowersStoreFuture, () {
      super.bouquetFlowersStoreFuture = value;
    });
  }

  final _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController = ActionController(name: '_GardenerInfoPickFlowersOperationOutputPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.startAction(
        name: '_GardenerInfoPickFlowersOperationOutputPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTableNextPage() {
    final _$actionInfo = _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.startAction(
        name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTableNextPage');
    try {
      return super.flowersTableNextPage();
    } finally {
      _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTablePreviousPage() {
    final _$actionInfo = _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.startAction(
        name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersTablePreviousPage');
    try {
      return super.flowersTablePreviousPage();
    } finally {
      _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, BouquetStore store) {
    final _$actionInfo =
        _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.startAction(name: '_GardenerInfoPickFlowersOperationOutputPageStore.flowersSetSort');
    try {
      return super.flowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_GardenerInfoPickFlowersOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
outputStoreFuture: ${outputStoreFuture},
flowersQueryLimit: ${flowersQueryLimit},
flowersTablePageNumber: ${flowersTablePageNumber},
decorationQueryLimit: ${decorationQueryLimit},
bouquetDecorationStoreFuture: ${bouquetDecorationStoreFuture},
flowersSortColumnIndex: ${flowersSortColumnIndex},
flowersSortColumnName: ${flowersSortColumnName},
flowersSortAsc: ${flowersSortAsc},
flowersSortCompare: ${flowersSortCompare},
bouquetFlowersStoreFuture: ${bouquetFlowersStoreFuture},
flowersTableItemsRangeStart: ${flowersTableItemsRangeStart},
flowersTableItemsRangeEnd: ${flowersTableItemsRangeEnd},
flowersTablePreviousEnable: ${flowersTablePreviousEnable},
flowersTableNextEnable: ${flowersTableNextEnable},
flowersTablePagingList: ${flowersTablePagingList}
    ''';
  }
}
