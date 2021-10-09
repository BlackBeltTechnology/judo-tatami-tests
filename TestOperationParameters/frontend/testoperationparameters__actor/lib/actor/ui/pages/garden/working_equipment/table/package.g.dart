// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.working_equipment.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenWorkingEquipmentTablePageStore on _GardenWorkingEquipmentTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenWorkingEquipmentTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_GardenWorkingEquipmentTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_GardenWorkingEquipmentTablePageStore.previousButtonEnable'))
          .value;

  final _$errorMessageAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.availableFilterList');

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

  final _$workingEquipmentQueryLimitAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.workingEquipmentQueryLimit');

  @override
  int get workingEquipmentQueryLimit {
    _$workingEquipmentQueryLimitAtom.reportRead();
    return super.workingEquipmentQueryLimit;
  }

  @override
  set workingEquipmentQueryLimit(int value) {
    _$workingEquipmentQueryLimitAtom.reportWrite(value, super.workingEquipmentQueryLimit, () {
      super.workingEquipmentQueryLimit = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.nextButtonEnable');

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

  final _$nextPageCounterAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.nextPageIsEmpty');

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

  final _$workingEquipmentSortColumnIndexAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.workingEquipmentSortColumnIndex');

  @override
  int get workingEquipmentSortColumnIndex {
    _$workingEquipmentSortColumnIndexAtom.reportRead();
    return super.workingEquipmentSortColumnIndex;
  }

  @override
  set workingEquipmentSortColumnIndex(int value) {
    _$workingEquipmentSortColumnIndexAtom.reportWrite(value, super.workingEquipmentSortColumnIndex, () {
      super.workingEquipmentSortColumnIndex = value;
    });
  }

  final _$workingEquipmentSortColumnNameAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.workingEquipmentSortColumnName');

  @override
  String get workingEquipmentSortColumnName {
    _$workingEquipmentSortColumnNameAtom.reportRead();
    return super.workingEquipmentSortColumnName;
  }

  @override
  set workingEquipmentSortColumnName(String value) {
    _$workingEquipmentSortColumnNameAtom.reportWrite(value, super.workingEquipmentSortColumnName, () {
      super.workingEquipmentSortColumnName = value;
    });
  }

  final _$workingEquipmentSortAscAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.workingEquipmentSortAsc');

  @override
  bool get workingEquipmentSortAsc {
    _$workingEquipmentSortAscAtom.reportRead();
    return super.workingEquipmentSortAsc;
  }

  @override
  set workingEquipmentSortAsc(bool value) {
    _$workingEquipmentSortAscAtom.reportWrite(value, super.workingEquipmentSortAsc, () {
      super.workingEquipmentSortAsc = value;
    });
  }

  final _$gardenWorkingEquipmentStoreFutureAtom = Atom(name: '_GardenWorkingEquipmentTablePageStore.gardenWorkingEquipmentStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenWorkingEquipmentStoreFuture {
    _$gardenWorkingEquipmentStoreFutureAtom.reportRead();
    return super.gardenWorkingEquipmentStoreFuture;
  }

  @override
  set gardenWorkingEquipmentStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenWorkingEquipmentStoreFutureAtom.reportWrite(value, super.gardenWorkingEquipmentStoreFuture, () {
      super.gardenWorkingEquipmentStoreFuture = value;
    });
  }

  final _$getWorkingEquipmentAsyncAction = AsyncAction('_GardenWorkingEquipmentTablePageStore.getWorkingEquipment');

  @override
  Future<List<EquipmentStore>> getWorkingEquipment(GardenStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getWorkingEquipmentAsyncAction.run(() => super.getWorkingEquipment(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenWorkingEquipmentTablePageStoreActionController = ActionController(name: '_GardenWorkingEquipmentTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenWorkingEquipmentTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenWorkingEquipmentTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setWorkingEquipmentQueryLimit(double queryLimit) {
    final _$actionInfo =
        _$_GardenWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenWorkingEquipmentTablePageStore.setWorkingEquipmentQueryLimit');
    try {
      return super.setWorkingEquipmentQueryLimit(queryLimit);
    } finally {
      _$_GardenWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void workingEquipmentSetSort(GardenStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo =
        _$_GardenWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenWorkingEquipmentTablePageStore.workingEquipmentSetSort');
    try {
      return super.workingEquipmentSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_GardenWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
workingEquipmentQueryLimit: ${workingEquipmentQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
workingEquipmentSortColumnIndex: ${workingEquipmentSortColumnIndex},
workingEquipmentSortColumnName: ${workingEquipmentSortColumnName},
workingEquipmentSortAsc: ${workingEquipmentSortAsc},
gardenWorkingEquipmentStoreFuture: ${gardenWorkingEquipmentStoreFuture},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
