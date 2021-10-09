// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.room_info.back_door.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$RoomInfoBackDoorViewPageStore on _RoomInfoBackDoorViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_RoomInfoBackDoorViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_RoomInfoBackDoorViewPageStore.targetStore');

  @override
  DoorInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(DoorInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshDoorInfoAsyncAction = AsyncAction('_RoomInfoBackDoorViewPageStore.refreshDoorInfo');

  @override
  Future<void> refreshDoorInfo(DoorInfoStore targetStore) {
    return _$refreshDoorInfoAsyncAction.run(() => super.refreshDoorInfo(targetStore));
  }

  final _$updateDoorInfoAsyncAction = AsyncAction('_RoomInfoBackDoorViewPageStore.updateDoorInfo');

  @override
  Future<void> updateDoorInfo(DoorInfoStore newTargetStore, DoorInfoStore oldTargetStore) {
    return _$updateDoorInfoAsyncAction.run(() => super.updateDoorInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteDoorInfoAsyncAction = AsyncAction('_RoomInfoBackDoorViewPageStore.deleteDoorInfo');

  @override
  Future<void> deleteDoorInfo(DoorInfoStore targetStore) {
    return _$deleteDoorInfoAsyncAction.run(() => super.deleteDoorInfo(targetStore));
  }

  final _$_RoomInfoBackDoorViewPageStoreActionController = ActionController(name: '_RoomInfoBackDoorViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_RoomInfoBackDoorViewPageStoreActionController.startAction(name: '_RoomInfoBackDoorViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_RoomInfoBackDoorViewPageStoreActionController.endAction(_$actionInfo);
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
