// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.room_info.front_door.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$RoomInfoFrontDoorUpdatePageStore on _RoomInfoFrontDoorUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_RoomInfoFrontDoorUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_RoomInfoFrontDoorUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_RoomInfoFrontDoorUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshDoorInfoAsyncAction = AsyncAction('_RoomInfoFrontDoorUpdatePageStore.refreshDoorInfo');

  @override
  Future<void> refreshDoorInfo(DoorInfoStore targetStore) {
    return _$refreshDoorInfoAsyncAction.run(() => super.refreshDoorInfo(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_RoomInfoFrontDoorUpdatePageStore.validate');

  @override
  Future<DoorInfoStore> validate(DoorInfoStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_RoomInfoFrontDoorUpdatePageStoreActionController = ActionController(name: '_RoomInfoFrontDoorUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_RoomInfoFrontDoorUpdatePageStoreActionController.startAction(name: '_RoomInfoFrontDoorUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_RoomInfoFrontDoorUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap}
    ''';
  }
}
