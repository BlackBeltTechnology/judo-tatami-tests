// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.gardener_info.mown_the_lawn.operation_input;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenerInfoMownTheLawnOperationInputPageStore on _GardenerInfoMownTheLawnOperationInputPageStore, Store {
  Computed<int> _$flowersTableItemsRangeStartComputed;

  @override
  int get flowersTableItemsRangeStart => (_$flowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeStart, name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTableItemsRangeStart'))
      .value;
  Computed<int> _$flowersTableItemsRangeEndComputed;

  @override
  int get flowersTableItemsRangeEnd => (_$flowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeEnd, name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$flowersTablePreviousEnableComputed;

  @override
  bool get flowersTablePreviousEnable => (_$flowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.flowersTablePreviousEnable, name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTablePreviousEnable'))
      .value;
  Computed<bool> _$flowersTableNextEnableComputed;

  @override
  bool get flowersTableNextEnable => (_$flowersTableNextEnableComputed ??=
          Computed<bool>(() => super.flowersTableNextEnable, name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTableNextEnable'))
      .value;
  Computed<List<FlowerStore>> _$flowersTablePagingListComputed;

  @override
  List<FlowerStore> get flowersTablePagingList => (_$flowersTablePagingListComputed ??=
          Computed<List<FlowerStore>>(() => super.flowersTablePagingList, name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.validationAttributeErrorMessageMap');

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

  final _$flowersQueryLimitAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersQueryLimit');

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

  final _$flowersTablePageNumberAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTablePageNumber');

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

  final _$gnomeQueryLimitAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.gnomeQueryLimit');

  @override
  int get gnomeQueryLimit {
    _$gnomeQueryLimitAtom.reportRead();
    return super.gnomeQueryLimit;
  }

  @override
  set gnomeQueryLimit(int value) {
    _$gnomeQueryLimitAtom.reportWrite(value, super.gnomeQueryLimit, () {
      super.gnomeQueryLimit = value;
    });
  }

  final _$flowersSortColumnIndexAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersSortColumnIndex');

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

  final _$flowersSortColumnNameAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersSortColumnName');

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

  final _$flowersSortAscAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersSortAsc');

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

  final _$flowersSortCompareAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersSortCompare');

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

  final _$lawnFlowersStoreFutureAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.lawnFlowersStoreFuture');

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

  final _$lawnGnomeStoreFutureAtom = Atom(name: '_GardenerInfoMownTheLawnOperationInputPageStore.lawnGnomeStoreFuture');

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

  final _$getDefaultsAsyncAction = AsyncAction('_GardenerInfoMownTheLawnOperationInputPageStore.getDefaults');

  @override
  Future<LawnStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController = ActionController(name: '_GardenerInfoMownTheLawnOperationInputPageStore');

  @override
  void flowersTableNextPage() {
    final _$actionInfo = _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController.startAction(
        name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTableNextPage');
    try {
      return super.flowersTableNextPage();
    } finally {
      _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTablePreviousPage() {
    final _$actionInfo = _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController.startAction(
        name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersTablePreviousPage');
    try {
      return super.flowersTablePreviousPage();
    } finally {
      _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, LawnStore store) {
    final _$actionInfo =
        _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController.startAction(name: '_GardenerInfoMownTheLawnOperationInputPageStore.flowersSetSort');
    try {
      return super.flowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_GardenerInfoMownTheLawnOperationInputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
flowersQueryLimit: ${flowersQueryLimit},
flowersTablePageNumber: ${flowersTablePageNumber},
gnomeQueryLimit: ${gnomeQueryLimit},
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
