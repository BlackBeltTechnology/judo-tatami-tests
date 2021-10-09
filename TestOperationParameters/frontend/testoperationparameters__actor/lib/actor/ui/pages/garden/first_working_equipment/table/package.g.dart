// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.first_working_equipment.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenFirstWorkingEquipmentTablePageStore on _GardenFirstWorkingEquipmentTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenFirstWorkingEquipmentTablePageStore.getPlusRowSize')).value;

  final _$errorMessageAtom = Atom(name: '_GardenFirstWorkingEquipmentTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenFirstWorkingEquipmentTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_GardenFirstWorkingEquipmentTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenFirstWorkingEquipmentTablePageStore.availableFilterList');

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

  final _$firstWorkingEquipmentQueryLimitAtom = Atom(name: '_GardenFirstWorkingEquipmentTablePageStore.firstWorkingEquipmentQueryLimit');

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

  final _$gardenFirstWorkingEquipmentStoreFutureAtom = Atom(name: '_GardenFirstWorkingEquipmentTablePageStore.gardenFirstWorkingEquipmentStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenFirstWorkingEquipmentStoreFuture {
    _$gardenFirstWorkingEquipmentStoreFutureAtom.reportRead();
    return super.gardenFirstWorkingEquipmentStoreFuture;
  }

  @override
  set gardenFirstWorkingEquipmentStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenFirstWorkingEquipmentStoreFutureAtom.reportWrite(value, super.gardenFirstWorkingEquipmentStoreFuture, () {
      super.gardenFirstWorkingEquipmentStoreFuture = value;
    });
  }

  final _$getFirstWorkingEquipmentAsyncAction = AsyncAction('_GardenFirstWorkingEquipmentTablePageStore.getFirstWorkingEquipment');

  @override
  Future<EquipmentStore> getFirstWorkingEquipment(GardenStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getFirstWorkingEquipmentAsyncAction.run(() => super.getFirstWorkingEquipment(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenFirstWorkingEquipmentTablePageStoreActionController = ActionController(name: '_GardenFirstWorkingEquipmentTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo =
        _$_GardenFirstWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenFirstWorkingEquipmentTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenFirstWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_GardenFirstWorkingEquipmentTablePageStoreActionController.startAction(name: '_GardenFirstWorkingEquipmentTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenFirstWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFirstWorkingEquipmentQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenFirstWorkingEquipmentTablePageStoreActionController.startAction(
        name: '_GardenFirstWorkingEquipmentTablePageStore.setFirstWorkingEquipmentQueryLimit');
    try {
      return super.setFirstWorkingEquipmentQueryLimit(queryLimit);
    } finally {
      _$_GardenFirstWorkingEquipmentTablePageStoreActionController.endAction(_$actionInfo);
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
gardenFirstWorkingEquipmentStoreFuture: ${gardenFirstWorkingEquipmentStoreFuture},
getPlusRowSize: ${getPlusRowSize}
    ''';
  }
}
