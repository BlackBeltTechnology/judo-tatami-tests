// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.equipment.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenEquipmentTablePageStore on _GardenEquipmentTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenEquipmentTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_GardenEquipmentTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_GardenEquipmentTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_GardenEquipmentTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenEquipmentTablePageStore.targetStore');

  @override
  EquipmentStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(EquipmentStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_GardenEquipmentTablePageStore.pageMaxCol');

  @override
  int get pageMaxCol {
    _$pageMaxColAtom.reportRead();
    return super.pageMaxCol;
  }

  @override
  set pageMaxCol(int value) {
    _$pageMaxColAtom.reportWrite(value, super.pageMaxCol, () {
      super.pageMaxCol = value;
    });
  }

  final _$availableFilterListAtom = Atom(name: '_GardenEquipmentTablePageStore.availableFilterList');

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

  final _$equipmentQueryLimitAtom = Atom(name: '_GardenEquipmentTablePageStore.equipmentQueryLimit');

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

  final _$nextButtonEnableAtom = Atom(name: '_GardenEquipmentTablePageStore.nextButtonEnable');

  @override
  bool get nextButtonEnable {
    _$nextButtonEnableAtom.reportRead();
    return super.nextButtonEnable;
  }

  @override
  set nextButtonEnable(bool value) {
    _$nextButtonEnableAtom.reportWrite(value, super.nextButtonEnable, () {
      super.nextButtonEnable = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_GardenEquipmentTablePageStore.nextPageCounter');

  @override
  int get nextPageCounter {
    _$nextPageCounterAtom.reportRead();
    return super.nextPageCounter;
  }

  @override
  set nextPageCounter(int value) {
    _$nextPageCounterAtom.reportWrite(value, super.nextPageCounter, () {
      super.nextPageCounter = value;
    });
  }

  final _$nextPageIsEmptyAtom = Atom(name: '_GardenEquipmentTablePageStore.nextPageIsEmpty');

  @override
  bool get nextPageIsEmpty {
    _$nextPageIsEmptyAtom.reportRead();
    return super.nextPageIsEmpty;
  }

  @override
  set nextPageIsEmpty(bool value) {
    _$nextPageIsEmptyAtom.reportWrite(value, super.nextPageIsEmpty, () {
      super.nextPageIsEmpty = value;
    });
  }

  final _$equipmentSortColumnIndexAtom = Atom(name: '_GardenEquipmentTablePageStore.equipmentSortColumnIndex');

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

  final _$equipmentSortColumnNameAtom = Atom(name: '_GardenEquipmentTablePageStore.equipmentSortColumnName');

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

  final _$equipmentSortAscAtom = Atom(name: '_GardenEquipmentTablePageStore.equipmentSortAsc');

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

  final _$gardenEquipmentStoreFutureAtom = Atom(name: '_GardenEquipmentTablePageStore.gardenEquipmentStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenEquipmentStoreFuture {
    _$gardenEquipmentStoreFutureAtom.reportRead();
    return super.gardenEquipmentStoreFuture;
  }

  @override
  set gardenEquipmentStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenEquipmentStoreFutureAtom.reportWrite(value, super.gardenEquipmentStoreFuture, () {
      super.gardenEquipmentStoreFuture = value;
    });
  }

  final _$getEquipmentAsyncAction = AsyncAction('_GardenEquipmentTablePageStore.getEquipment');

  @override
  Future<List<EquipmentStore>> getEquipment(GardenStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getEquipmentAsyncAction.run(() => super.getEquipment(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenEquipmentTablePageStoreActionController = ActionController(name: '_GardenEquipmentTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenEquipmentTablePageStoreActionController.startAction(name: '_GardenEquipmentTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenEquipmentTablePageStoreActionController.startAction(name: '_GardenEquipmentTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEquipmentQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenEquipmentTablePageStoreActionController.startAction(name: '_GardenEquipmentTablePageStore.setEquipmentQueryLimit');
    try {
      return super.setEquipmentQueryLimit(queryLimit);
    } finally {
      _$_GardenEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void equipmentSetSort(GardenStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_GardenEquipmentTablePageStoreActionController.startAction(name: '_GardenEquipmentTablePageStore.equipmentSetSort');
    try {
      return super.equipmentSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_GardenEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
equipmentQueryLimit: ${equipmentQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
equipmentSortColumnIndex: ${equipmentSortColumnIndex},
equipmentSortColumnName: ${equipmentSortColumnName},
equipmentSortAsc: ${equipmentSortAsc},
gardenEquipmentStoreFuture: ${gardenEquipmentStoreFuture},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
