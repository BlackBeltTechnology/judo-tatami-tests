// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.florist_info.decorate_garden.operation_output;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FloristInfoDecorateGardenOperationOutputPageStore on _FloristInfoDecorateGardenOperationOutputPageStore, Store {
  Computed<int> _$equipmentTableItemsRangeStartComputed;

  @override
  int get equipmentTableItemsRangeStart => (_$equipmentTableItemsRangeStartComputed ??=
          Computed<int>(() => super.equipmentTableItemsRangeStart, name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTableItemsRangeStart'))
      .value;
  Computed<int> _$equipmentTableItemsRangeEndComputed;

  @override
  int get equipmentTableItemsRangeEnd => (_$equipmentTableItemsRangeEndComputed ??=
          Computed<int>(() => super.equipmentTableItemsRangeEnd, name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTableItemsRangeEnd'))
      .value;
  Computed<bool> _$equipmentTablePreviousEnableComputed;

  @override
  bool get equipmentTablePreviousEnable => (_$equipmentTablePreviousEnableComputed ??=
          Computed<bool>(() => super.equipmentTablePreviousEnable, name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTablePreviousEnable'))
      .value;
  Computed<bool> _$equipmentTableNextEnableComputed;

  @override
  bool get equipmentTableNextEnable => (_$equipmentTableNextEnableComputed ??=
          Computed<bool>(() => super.equipmentTableNextEnable, name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTableNextEnable'))
      .value;
  Computed<List<EquipmentStore>> _$equipmentTablePagingListComputed;

  @override
  List<EquipmentStore> get equipmentTablePagingList =>
      (_$equipmentTablePagingListComputed ??= Computed<List<EquipmentStore>>(() => super.equipmentTablePagingList,
              name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTablePagingList'))
          .value;
  Computed<int> _$flowersTableItemsRangeStartComputed;

  @override
  int get flowersTableItemsRangeStart => (_$flowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeStart, name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTableItemsRangeStart'))
      .value;
  Computed<int> _$flowersTableItemsRangeEndComputed;

  @override
  int get flowersTableItemsRangeEnd => (_$flowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.flowersTableItemsRangeEnd, name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$flowersTablePreviousEnableComputed;

  @override
  bool get flowersTablePreviousEnable => (_$flowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.flowersTablePreviousEnable, name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTablePreviousEnable'))
      .value;
  Computed<bool> _$flowersTableNextEnableComputed;

  @override
  bool get flowersTableNextEnable => (_$flowersTableNextEnableComputed ??=
          Computed<bool>(() => super.flowersTableNextEnable, name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTableNextEnable'))
      .value;
  Computed<List<FlowerInfoStore>> _$flowersTablePagingListComputed;

  @override
  List<FlowerInfoStore> get flowersTablePagingList => (_$flowersTablePagingListComputed ??= Computed<List<FlowerInfoStore>>(() => super.flowersTablePagingList,
          name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTablePagingList'))
      .value;
  Computed<int> _$redFlowersTableItemsRangeStartComputed;

  @override
  int get redFlowersTableItemsRangeStart => (_$redFlowersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.redFlowersTableItemsRangeStart, name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTableItemsRangeStart'))
      .value;
  Computed<int> _$redFlowersTableItemsRangeEndComputed;

  @override
  int get redFlowersTableItemsRangeEnd => (_$redFlowersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.redFlowersTableItemsRangeEnd, name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$redFlowersTablePreviousEnableComputed;

  @override
  bool get redFlowersTablePreviousEnable => (_$redFlowersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.redFlowersTablePreviousEnable, name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTablePreviousEnable'))
      .value;
  Computed<bool> _$redFlowersTableNextEnableComputed;

  @override
  bool get redFlowersTableNextEnable => (_$redFlowersTableNextEnableComputed ??=
          Computed<bool>(() => super.redFlowersTableNextEnable, name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTableNextEnable'))
      .value;
  Computed<List<FlowerInfoStore>> _$redFlowersTablePagingListComputed;

  @override
  List<FlowerInfoStore> get redFlowersTablePagingList =>
      (_$redFlowersTablePagingListComputed ??= Computed<List<FlowerInfoStore>>(() => super.redFlowersTablePagingList,
              name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTablePagingList'))
          .value;

  final _$errorMessageAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.targetStore');

  @override
  FlowerGardenStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FlowerGardenStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$outputStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.outputStoreFuture');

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

  final _$equipmentQueryLimitAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentQueryLimit');

  @override
  int get equipmentQueryLimit {
    _$equipmentQueryLimitAtom.reportRead();
    return super.equipmentQueryLimit;
  }

  @override
  set equipmentQueryLimit(int value) {
    _$equipmentQueryLimitAtom.reportWrite(value, super.equipmentQueryLimit, () {
      super.equipmentQueryLimit = value;
    });
  }

  final _$equipmentTablePageNumberAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTablePageNumber');

  @override
  int get equipmentTablePageNumber {
    _$equipmentTablePageNumberAtom.reportRead();
    return super.equipmentTablePageNumber;
  }

  @override
  set equipmentTablePageNumber(int value) {
    _$equipmentTablePageNumberAtom.reportWrite(value, super.equipmentTablePageNumber, () {
      super.equipmentTablePageNumber = value;
    });
  }

  final _$flowersQueryLimitAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersQueryLimit');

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

  final _$flowersTablePageNumberAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTablePageNumber');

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

  final _$redFlowersQueryLimitAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersQueryLimit');

  @override
  int get redFlowersQueryLimit {
    _$redFlowersQueryLimitAtom.reportRead();
    return super.redFlowersQueryLimit;
  }

  @override
  set redFlowersQueryLimit(int value) {
    _$redFlowersQueryLimitAtom.reportWrite(value, super.redFlowersQueryLimit, () {
      super.redFlowersQueryLimit = value;
    });
  }

  final _$redFlowersTablePageNumberAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTablePageNumber');

  @override
  int get redFlowersTablePageNumber {
    _$redFlowersTablePageNumberAtom.reportRead();
    return super.redFlowersTablePageNumber;
  }

  @override
  set redFlowersTablePageNumber(int value) {
    _$redFlowersTablePageNumberAtom.reportWrite(value, super.redFlowersTablePageNumber, () {
      super.redFlowersTablePageNumber = value;
    });
  }

  final _$extraGnomeQueryLimitAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.extraGnomeQueryLimit');

  @override
  int get extraGnomeQueryLimit {
    _$extraGnomeQueryLimitAtom.reportRead();
    return super.extraGnomeQueryLimit;
  }

  @override
  set extraGnomeQueryLimit(int value) {
    _$extraGnomeQueryLimitAtom.reportWrite(value, super.extraGnomeQueryLimit, () {
      super.extraGnomeQueryLimit = value;
    });
  }

  final _$gnomeQueryLimitAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.gnomeQueryLimit');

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

  final _$lawnQueryLimitAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.lawnQueryLimit');

  @override
  int get lawnQueryLimit {
    _$lawnQueryLimitAtom.reportRead();
    return super.lawnQueryLimit;
  }

  @override
  set lawnQueryLimit(int value) {
    _$lawnQueryLimitAtom.reportWrite(value, super.lawnQueryLimit, () {
      super.lawnQueryLimit = value;
    });
  }

  final _$equipmentSortColumnIndexAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentSortColumnIndex');

  @override
  int get equipmentSortColumnIndex {
    _$equipmentSortColumnIndexAtom.reportRead();
    return super.equipmentSortColumnIndex;
  }

  @override
  set equipmentSortColumnIndex(int value) {
    _$equipmentSortColumnIndexAtom.reportWrite(value, super.equipmentSortColumnIndex, () {
      super.equipmentSortColumnIndex = value;
    });
  }

  final _$equipmentSortColumnNameAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentSortColumnName');

  @override
  String get equipmentSortColumnName {
    _$equipmentSortColumnNameAtom.reportRead();
    return super.equipmentSortColumnName;
  }

  @override
  set equipmentSortColumnName(String value) {
    _$equipmentSortColumnNameAtom.reportWrite(value, super.equipmentSortColumnName, () {
      super.equipmentSortColumnName = value;
    });
  }

  final _$equipmentSortAscAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentSortAsc');

  @override
  bool get equipmentSortAsc {
    _$equipmentSortAscAtom.reportRead();
    return super.equipmentSortAsc;
  }

  @override
  set equipmentSortAsc(bool value) {
    _$equipmentSortAscAtom.reportWrite(value, super.equipmentSortAsc, () {
      super.equipmentSortAsc = value;
    });
  }

  final _$equipmentSortCompareAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentSortCompare');

  @override
  Comparator<dynamic> get equipmentSortCompare {
    _$equipmentSortCompareAtom.reportRead();
    return super.equipmentSortCompare;
  }

  @override
  set equipmentSortCompare(Comparator<dynamic> value) {
    _$equipmentSortCompareAtom.reportWrite(value, super.equipmentSortCompare, () {
      super.equipmentSortCompare = value;
    });
  }

  final _$flowerGardenEquipmentStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowerGardenEquipmentStoreFuture');

  @override
  ObservableFuture<dynamic> get flowerGardenEquipmentStoreFuture {
    _$flowerGardenEquipmentStoreFutureAtom.reportRead();
    return super.flowerGardenEquipmentStoreFuture;
  }

  @override
  set flowerGardenEquipmentStoreFuture(ObservableFuture<dynamic> value) {
    _$flowerGardenEquipmentStoreFutureAtom.reportWrite(value, super.flowerGardenEquipmentStoreFuture, () {
      super.flowerGardenEquipmentStoreFuture = value;
    });
  }

  final _$flowerGardenExtraGnomeStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowerGardenExtraGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get flowerGardenExtraGnomeStoreFuture {
    _$flowerGardenExtraGnomeStoreFutureAtom.reportRead();
    return super.flowerGardenExtraGnomeStoreFuture;
  }

  @override
  set flowerGardenExtraGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$flowerGardenExtraGnomeStoreFutureAtom.reportWrite(value, super.flowerGardenExtraGnomeStoreFuture, () {
      super.flowerGardenExtraGnomeStoreFuture = value;
    });
  }

  final _$flowersSortColumnIndexAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersSortColumnIndex');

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

  final _$flowersSortColumnNameAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersSortColumnName');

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

  final _$flowersSortAscAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersSortAsc');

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

  final _$flowersSortCompareAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersSortCompare');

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

  final _$flowerGardenFlowersStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowerGardenFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get flowerGardenFlowersStoreFuture {
    _$flowerGardenFlowersStoreFutureAtom.reportRead();
    return super.flowerGardenFlowersStoreFuture;
  }

  @override
  set flowerGardenFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$flowerGardenFlowersStoreFutureAtom.reportWrite(value, super.flowerGardenFlowersStoreFuture, () {
      super.flowerGardenFlowersStoreFuture = value;
    });
  }

  final _$flowerGardenGnomeStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowerGardenGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get flowerGardenGnomeStoreFuture {
    _$flowerGardenGnomeStoreFutureAtom.reportRead();
    return super.flowerGardenGnomeStoreFuture;
  }

  @override
  set flowerGardenGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$flowerGardenGnomeStoreFutureAtom.reportWrite(value, super.flowerGardenGnomeStoreFuture, () {
      super.flowerGardenGnomeStoreFuture = value;
    });
  }

  final _$flowerGardenLawnStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowerGardenLawnStoreFuture');

  @override
  ObservableFuture<dynamic> get flowerGardenLawnStoreFuture {
    _$flowerGardenLawnStoreFutureAtom.reportRead();
    return super.flowerGardenLawnStoreFuture;
  }

  @override
  set flowerGardenLawnStoreFuture(ObservableFuture<dynamic> value) {
    _$flowerGardenLawnStoreFutureAtom.reportWrite(value, super.flowerGardenLawnStoreFuture, () {
      super.flowerGardenLawnStoreFuture = value;
    });
  }

  final _$redFlowersSortColumnIndexAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersSortColumnIndex');

  @override
  int get redFlowersSortColumnIndex {
    _$redFlowersSortColumnIndexAtom.reportRead();
    return super.redFlowersSortColumnIndex;
  }

  @override
  set redFlowersSortColumnIndex(int value) {
    _$redFlowersSortColumnIndexAtom.reportWrite(value, super.redFlowersSortColumnIndex, () {
      super.redFlowersSortColumnIndex = value;
    });
  }

  final _$redFlowersSortColumnNameAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersSortColumnName');

  @override
  String get redFlowersSortColumnName {
    _$redFlowersSortColumnNameAtom.reportRead();
    return super.redFlowersSortColumnName;
  }

  @override
  set redFlowersSortColumnName(String value) {
    _$redFlowersSortColumnNameAtom.reportWrite(value, super.redFlowersSortColumnName, () {
      super.redFlowersSortColumnName = value;
    });
  }

  final _$redFlowersSortAscAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersSortAsc');

  @override
  bool get redFlowersSortAsc {
    _$redFlowersSortAscAtom.reportRead();
    return super.redFlowersSortAsc;
  }

  @override
  set redFlowersSortAsc(bool value) {
    _$redFlowersSortAscAtom.reportWrite(value, super.redFlowersSortAsc, () {
      super.redFlowersSortAsc = value;
    });
  }

  final _$redFlowersSortCompareAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersSortCompare');

  @override
  Comparator<dynamic> get redFlowersSortCompare {
    _$redFlowersSortCompareAtom.reportRead();
    return super.redFlowersSortCompare;
  }

  @override
  set redFlowersSortCompare(Comparator<dynamic> value) {
    _$redFlowersSortCompareAtom.reportWrite(value, super.redFlowersSortCompare, () {
      super.redFlowersSortCompare = value;
    });
  }

  final _$flowerGardenRedFlowersStoreFutureAtom = Atom(name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowerGardenRedFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get flowerGardenRedFlowersStoreFuture {
    _$flowerGardenRedFlowersStoreFutureAtom.reportRead();
    return super.flowerGardenRedFlowersStoreFuture;
  }

  @override
  set flowerGardenRedFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$flowerGardenRedFlowersStoreFutureAtom.reportWrite(value, super.flowerGardenRedFlowersStoreFuture, () {
      super.flowerGardenRedFlowersStoreFuture = value;
    });
  }

  final _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController = ActionController(name: '_FloristInfoDecorateGardenOperationOutputPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void equipmentTableNextPage() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTableNextPage');
    try {
      return super.equipmentTableNextPage();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void equipmentTablePreviousPage() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentTablePreviousPage');
    try {
      return super.equipmentTablePreviousPage();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTableNextPage() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTableNextPage');
    try {
      return super.flowersTableNextPage();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersTablePreviousPage() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersTablePreviousPage');
    try {
      return super.flowersTablePreviousPage();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void redFlowersTableNextPage() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTableNextPage');
    try {
      return super.redFlowersTableNextPage();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void redFlowersTablePreviousPage() {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersTablePreviousPage');
    try {
      return super.redFlowersTablePreviousPage();
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void equipmentSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, FlowerGardenStore store) {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.equipmentSetSort');
    try {
      return super.equipmentSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, FlowerGardenStore store) {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.flowersSetSort');
    try {
      return super.flowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void redFlowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, FlowerGardenStore store) {
    final _$actionInfo = _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.startAction(
        name: '_FloristInfoDecorateGardenOperationOutputPageStore.redFlowersSetSort');
    try {
      return super.redFlowersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_FloristInfoDecorateGardenOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
outputStoreFuture: ${outputStoreFuture},
equipmentQueryLimit: ${equipmentQueryLimit},
equipmentTablePageNumber: ${equipmentTablePageNumber},
flowersQueryLimit: ${flowersQueryLimit},
flowersTablePageNumber: ${flowersTablePageNumber},
redFlowersQueryLimit: ${redFlowersQueryLimit},
redFlowersTablePageNumber: ${redFlowersTablePageNumber},
extraGnomeQueryLimit: ${extraGnomeQueryLimit},
gnomeQueryLimit: ${gnomeQueryLimit},
lawnQueryLimit: ${lawnQueryLimit},
equipmentSortColumnIndex: ${equipmentSortColumnIndex},
equipmentSortColumnName: ${equipmentSortColumnName},
equipmentSortAsc: ${equipmentSortAsc},
equipmentSortCompare: ${equipmentSortCompare},
flowerGardenEquipmentStoreFuture: ${flowerGardenEquipmentStoreFuture},
flowerGardenExtraGnomeStoreFuture: ${flowerGardenExtraGnomeStoreFuture},
flowersSortColumnIndex: ${flowersSortColumnIndex},
flowersSortColumnName: ${flowersSortColumnName},
flowersSortAsc: ${flowersSortAsc},
flowersSortCompare: ${flowersSortCompare},
flowerGardenFlowersStoreFuture: ${flowerGardenFlowersStoreFuture},
flowerGardenGnomeStoreFuture: ${flowerGardenGnomeStoreFuture},
flowerGardenLawnStoreFuture: ${flowerGardenLawnStoreFuture},
redFlowersSortColumnIndex: ${redFlowersSortColumnIndex},
redFlowersSortColumnName: ${redFlowersSortColumnName},
redFlowersSortAsc: ${redFlowersSortAsc},
redFlowersSortCompare: ${redFlowersSortCompare},
flowerGardenRedFlowersStoreFuture: ${flowerGardenRedFlowersStoreFuture},
equipmentTableItemsRangeStart: ${equipmentTableItemsRangeStart},
equipmentTableItemsRangeEnd: ${equipmentTableItemsRangeEnd},
equipmentTablePreviousEnable: ${equipmentTablePreviousEnable},
equipmentTableNextEnable: ${equipmentTableNextEnable},
equipmentTablePagingList: ${equipmentTablePagingList},
flowersTableItemsRangeStart: ${flowersTableItemsRangeStart},
flowersTableItemsRangeEnd: ${flowersTableItemsRangeEnd},
flowersTablePreviousEnable: ${flowersTablePreviousEnable},
flowersTableNextEnable: ${flowersTableNextEnable},
flowersTablePagingList: ${flowersTablePagingList},
redFlowersTableItemsRangeStart: ${redFlowersTableItemsRangeStart},
redFlowersTableItemsRangeEnd: ${redFlowersTableItemsRangeEnd},
redFlowersTablePreviousEnable: ${redFlowersTablePreviousEnable},
redFlowersTableNextEnable: ${redFlowersTableNextEnable},
redFlowersTablePagingList: ${redFlowersTablePagingList}
    ''';
  }
}
