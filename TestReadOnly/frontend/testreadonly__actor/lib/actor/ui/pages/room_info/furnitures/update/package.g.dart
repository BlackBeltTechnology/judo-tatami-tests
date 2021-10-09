// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.room_info.furnitures.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$RoomInfoFurnituresUpdatePageStore on _RoomInfoFurnituresUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_RoomInfoFurnituresUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_RoomInfoFurnituresUpdatePageStore.targetStore');

  @override
  FurnitureInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FurnitureInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_RoomInfoFurnituresUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshFurnitureInfoAsyncAction = AsyncAction('_RoomInfoFurnituresUpdatePageStore.refreshFurnitureInfo');

  @override
  Future<void> refreshFurnitureInfo(FurnitureInfoStore targetStore) {
    return _$refreshFurnitureInfoAsyncAction.run(() => super.refreshFurnitureInfo(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_RoomInfoFurnituresUpdatePageStore.validate');

  @override
  Future<FurnitureInfoStore> validate(FurnitureInfoStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_RoomInfoFurnituresUpdatePageStoreActionController = ActionController(name: '_RoomInfoFurnituresUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_RoomInfoFurnituresUpdatePageStoreActionController.startAction(name: '_RoomInfoFurnituresUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_RoomInfoFurnituresUpdatePageStoreActionController.endAction(_$actionInfo);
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
