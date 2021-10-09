// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.first_working_equipment.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoFirstWorkingEquipmentTablePageStore on _GardenInfoFirstWorkingEquipmentTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenInfoFirstWorkingEquipmentTablePageStore.getPlusRowSize')).value;

  final _$errorMessageAtom = Atom(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.availableFilterList');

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

  final _$firstWorkingEquipmentQueryLimitAtom = Atom(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.firstWorkingEquipmentQueryLimit');

  @override
  int get firstWorkingEquipmentQueryLimit {
    _$firstWorkingEquipmentQueryLimitAtom.reportRead();
    return super.firstWorkingEquipmentQueryLimit;
  }

  @override
  set firstWorkingEquipmentQueryLimit(int value) {
    _$firstWorkingEquipmentQueryLimitAtom.reportWrite(value, super.firstWorkingEquipmentQueryLimit, () {
      super.firstWorkingEquipmentQueryLimit = value;
    });
  }

  final _$gardenInfoFirstWorkingEquipmentStoreFutureAtom =
      Atom(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.gardenInfoFirstWorkingEquipmentStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenInfoFirstWorkingEquipmentStoreFuture {
    _$gardenInfoFirstWorkingEquipmentStoreFutureAtom.reportRead();
    return super.gardenInfoFirstWorkingEquipmentStoreFuture;
  }

  @override
  set gardenInfoFirstWorkingEquipmentStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenInfoFirstWorkingEquipmentStoreFutureAtom.reportWrite(value, super.gardenInfoFirstWorkingEquipmentStoreFuture, () {
      super.gardenInfoFirstWorkingEquipmentStoreFuture = value;
    });
  }

  final _$getFirstWorkingEquipmentAsyncAction = AsyncAction('_GardenInfoFirstWorkingEquipmentTablePageStore.getFirstWorkingEquipment');

  @override
  Future<EquipmentStore> getFirstWorkingEquipment(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getFirstWorkingEquipmentAsyncAction.run(() => super.getFirstWorkingEquipment(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController = ActionController(name: '_GardenInfoFirstWorkingEquipmentTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo =
        _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenInfoFirstWorkingEquipmentTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFirstWorkingEquipmentQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController.startAction(
        name: '_GardenInfoFirstWorkingEquipmentTablePageStore.setFirstWorkingEquipmentQueryLimit');
    try {
      return super.setFirstWorkingEquipmentQueryLimit(queryLimit);
    } finally {
      _$_GardenInfoFirstWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
firstWorkingEquipmentQueryLimit: ${firstWorkingEquipmentQueryLimit},
gardenInfoFirstWorkingEquipmentStoreFuture: ${gardenInfoFirstWorkingEquipmentStoreFuture},
getPlusRowSize: ${getPlusRowSize}
    ''';
  }
}
