// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.florist_info.create_bouquet_plan.operation_output;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FloristInfoCreateBouquetPlanOperationOutputPageStore on _FloristInfoCreateBouquetPlanOperationOutputPageStore, Store {
  Computed<int> _$flowersTableItemsRangeStartComputed;

  @override
  int get flowersTableItemsRangeStart => (_$flowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeStart, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTableItemsRangeStart'))
      .value;
  Computed<int> _$flowersTableItemsRangeEndComputed;

  @override
  int get flowersTableItemsRangeEnd => (_$flowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeEnd, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$flowersTablePreviousEnableComputed;

  @override
  bool get flowersTablePreviousEnable => (_$flowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.flowersTablePreviousEnable, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTablePreviousEnable'))
      .value;
  Computed<bool> _$flowersTableNextEnableComputed;

  @override
  bool get flowersTableNextEnable => (_$flowersTableNextEnableComputed ??=
          Computed<bool>(() => super.flowersTableNextEnable, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTableNextEnable'))
      .value;
  Computed<List<FlowerInfoStore>> _$flowersTablePagingListComputed;

  @override
  List<FlowerInfoStore> get flowersTablePagingList => (_$flowersTablePagingListComputed ??= Computed<List<FlowerInfoStore>>(() => super.flowersTablePagingList,
          name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTablePagingList'))
      .value;
  Computed<int> _$rosesTableItemsRangeStartComputed;

  @override
  int get rosesTableItemsRangeStart => (_$rosesTableItemsRangeStartComputed ??=
          Computed<int>(() => super.rosesTableItemsRangeStart, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTableItemsRangeStart'))
      .value;
  Computed<int> _$rosesTableItemsRangeEndComputed;

  @override
  int get rosesTableItemsRangeEnd => (_$rosesTableItemsRangeEndComputed ??=
          Computed<int>(() => super.rosesTableItemsRangeEnd, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTableItemsRangeEnd'))
      .value;
  Computed<bool> _$rosesTablePreviousEnableComputed;

  @override
  bool get rosesTablePreviousEnable => (_$rosesTablePreviousEnableComputed ??=
          Computed<bool>(() => super.rosesTablePreviousEnable, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTablePreviousEnable'))
      .value;
  Computed<bool> _$rosesTableNextEnableComputed;

  @override
  bool get rosesTableNextEnable => (_$rosesTableNextEnableComputed ??=
          Computed<bool>(() => super.rosesTableNextEnable, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTableNextEnable'))
      .value;
  Computed<List<FlowerInfoStore>> _$rosesTablePagingListComputed;

  @override
  List<FlowerInfoStore> get rosesTablePagingList => (_$rosesTablePagingListComputed ??=
          Computed<List<FlowerInfoStore>>(() => super.rosesTablePagingList, name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.targetStore');

  @override
  BouquetPlanStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BouquetPlanStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$outputStoreFutureAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.outputStoreFuture');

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

  final _$flowersQueryLimitAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersQueryLimit');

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

  final _$flowersTablePageNumberAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTablePageNumber');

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

  final _$rosesQueryLimitAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesQueryLimit');

  @override
  int get rosesQueryLimit {
    _$rosesQueryLimitAtom.reportRead();
    return super.rosesQueryLimit;
  }

  @override
  set rosesQueryLimit(int value) {
    _$rosesQueryLimitAtom.reportWrite(value, super.rosesQueryLimit, () {
      super.rosesQueryLimit = value;
    });
  }

  final _$rosesTablePageNumberAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTablePageNumber');

  @override
  int get rosesTablePageNumber {
    _$rosesTablePageNumberAtom.reportRead();
    return super.rosesTablePageNumber;
  }

  @override
  set rosesTablePageNumber(int value) {
    _$rosesTablePageNumberAtom.reportWrite(value, super.rosesTablePageNumber, () {
      super.rosesTablePageNumber = value;
    });
  }

  final _$flowersSortColumnIndexAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersSortColumnIndex');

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

  final _$flowersSortColumnNameAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersSortColumnName');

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

  final _$flowersSortAscAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersSortAsc');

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

  final _$flowersSortCompareAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersSortCompare');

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

  final _$rosesSortColumnIndexAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesSortColumnIndex');

  @override
  int get rosesSortColumnIndex {
    _$rosesSortColumnIndexAtom.reportRead();
    return super.rosesSortColumnIndex;
  }

  @override
  set rosesSortColumnIndex(int value) {
    _$rosesSortColumnIndexAtom.reportWrite(value, super.rosesSortColumnIndex, () {
      super.rosesSortColumnIndex = value;
    });
  }

  final _$rosesSortColumnNameAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesSortColumnName');

  @override
  String get rosesSortColumnName {
    _$rosesSortColumnNameAtom.reportRead();
    return super.rosesSortColumnName;
  }

  @override
  set rosesSortColumnName(String value) {
    _$rosesSortColumnNameAtom.reportWrite(value, super.rosesSortColumnName, () {
      super.rosesSortColumnName = value;
    });
  }

  final _$rosesSortAscAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesSortAsc');

  @override
  bool get rosesSortAsc {
    _$rosesSortAscAtom.reportRead();
    return super.rosesSortAsc;
  }

  @override
  set rosesSortAsc(bool value) {
    _$rosesSortAscAtom.reportWrite(value, super.rosesSortAsc, () {
      super.rosesSortAsc = value;
    });
  }

  final _$rosesSortCompareAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesSortCompare');

  @override
  Comparator<dynamic> get rosesSortCompare {
    _$rosesSortCompareAtom.reportRead();
    return super.rosesSortCompare;
  }

  @override
  set rosesSortCompare(Comparator<dynamic> value) {
    _$rosesSortCompareAtom.reportWrite(value, super.rosesSortCompare, () {
      super.rosesSortCompare = value;
    });
  }

  final _$bouquetPlanRosesStoreFutureAtom = Atom(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.bouquetPlanRosesStoreFuture');

  @override
  ObservableFuture<dynamic> get bouquetPlanRosesStoreFuture {
    _$bouquetPlanRosesStoreFutureAtom.reportRead();
    return super.bouquetPlanRosesStoreFuture;
  }

  @override
  set bouquetPlanRosesStoreFuture(ObservableFuture<dynamic> value) {
    _$bouquetPlanRosesStoreFutureAtom.reportWrite(value, super.bouquetPlanRosesStoreFuture, () {
      super.bouquetPlanRosesStoreFuture = value;
    });
  }

  final _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController =
      ActionController(name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTableNextPage() {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTableNextPage');
    try {
      return super.flowersTableNextPage();
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTablePreviousPage() {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersTablePreviousPage');
    try {
      return super.flowersTablePreviousPage();
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void rosesTableNextPage() {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTableNextPage');
    try {
      return super.rosesTableNextPage();
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void rosesTablePreviousPage() {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesTablePreviousPage');
    try {
      return super.rosesTablePreviousPage();
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, BouquetPlanStore store) {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.flowersSetSort');
    try {
      return super.flowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void rosesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, BouquetPlanStore store) {
    final _$actionInfo = _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoCreateBouquetPlanOperationOutputPageStore.rosesSetSort');
    try {
      return super.rosesSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_FloristInfoCreateBouquetPlanOperationOutputPageStoreActionController.endAction(_$actionInfo);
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
rosesQueryLimit: ${rosesQueryLimit},
rosesTablePageNumber: ${rosesTablePageNumber},
flowersSortColumnIndex: ${flowersSortColumnIndex},
flowersSortColumnName: ${flowersSortColumnName},
flowersSortAsc: ${flowersSortAsc},
flowersSortCompare: ${flowersSortCompare},
rosesSortColumnIndex: ${rosesSortColumnIndex},
rosesSortColumnName: ${rosesSortColumnName},
rosesSortAsc: ${rosesSortAsc},
rosesSortCompare: ${rosesSortCompare},
bouquetPlanRosesStoreFuture: ${bouquetPlanRosesStoreFuture},
flowersTableItemsRangeStart: ${flowersTableItemsRangeStart},
flowersTableItemsRangeEnd: ${flowersTableItemsRangeEnd},
flowersTablePreviousEnable: ${flowersTablePreviousEnable},
flowersTableNextEnable: ${flowersTableNextEnable},
flowersTablePagingList: ${flowersTablePagingList},
rosesTableItemsRangeStart: ${rosesTableItemsRangeStart},
rosesTableItemsRangeEnd: ${rosesTableItemsRangeEnd},
rosesTablePreviousEnable: ${rosesTablePreviousEnable},
rosesTableNextEnable: ${rosesTableNextEnable},
rosesTablePagingList: ${rosesTablePagingList}
    ''';
  }
}
