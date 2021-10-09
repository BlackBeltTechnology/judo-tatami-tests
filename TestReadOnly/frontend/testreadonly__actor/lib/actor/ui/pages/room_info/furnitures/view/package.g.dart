// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.room_info.furnitures.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$RoomInfoFurnituresViewPageStore on _RoomInfoFurnituresViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_RoomInfoFurnituresViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_RoomInfoFurnituresViewPageStore.targetStore');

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

  final _$refreshFurnitureInfoAsyncAction = AsyncAction('_RoomInfoFurnituresViewPageStore.refreshFurnitureInfo');

  @override
  Future<void> refreshFurnitureInfo(FurnitureInfoStore targetStore) {
    return _$refreshFurnitureInfoAsyncAction.run(() => super.refreshFurnitureInfo(targetStore));
  }

  final _$updateFurnitureInfoAsyncAction = AsyncAction('_RoomInfoFurnituresViewPageStore.updateFurnitureInfo');

  @override
  Future<void> updateFurnitureInfo(FurnitureInfoStore newTargetStore, FurnitureInfoStore oldTargetStore) {
    return _$updateFurnitureInfoAsyncAction.run(() => super.updateFurnitureInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteFurnitureInfoAsyncAction = AsyncAction('_RoomInfoFurnituresViewPageStore.deleteFurnitureInfo');

  @override
  Future<void> deleteFurnitureInfo(FurnitureInfoStore targetStore) {
    return _$deleteFurnitureInfoAsyncAction.run(() => super.deleteFurnitureInfo(targetStore));
  }

  final _$_RoomInfoFurnituresViewPageStoreActionController = ActionController(name: '_RoomInfoFurnituresViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_RoomInfoFurnituresViewPageStoreActionController.startAction(name: '_RoomInfoFurnituresViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_RoomInfoFurnituresViewPageStoreActionController.endAction(_$actionInfo);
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
