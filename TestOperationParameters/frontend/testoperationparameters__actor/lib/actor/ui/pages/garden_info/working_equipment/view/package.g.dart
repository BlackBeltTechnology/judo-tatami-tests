// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.working_equipment.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoWorkingEquipmentViewPageStore on _GardenInfoWorkingEquipmentViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_GardenInfoWorkingEquipmentViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoWorkingEquipmentViewPageStore.targetStore');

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

  final _$refreshEquipmentAsyncAction = AsyncAction('_GardenInfoWorkingEquipmentViewPageStore.refreshEquipment');

  @override
  Future<void> refreshEquipment(EquipmentStore targetStore) {
    return _$refreshEquipmentAsyncAction.run(() => super.refreshEquipment(targetStore));
  }

  final _$_GardenInfoWorkingEquipmentViewPageStoreActionController = ActionController(name: '_GardenInfoWorkingEquipmentViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_GardenInfoWorkingEquipmentViewPageStoreActionController.startAction(name: '_GardenInfoWorkingEquipmentViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenInfoWorkingEquipmentViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore}
    ''';
  }
}
