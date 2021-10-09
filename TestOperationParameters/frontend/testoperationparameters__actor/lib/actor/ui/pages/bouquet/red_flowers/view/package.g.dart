// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet.red_flowers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetRedFlowersViewPageStore on _BouquetRedFlowersViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BouquetRedFlowersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetRedFlowersViewPageStore.targetStore');

  @override
  FlowerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FlowerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshFlowerAsyncAction = AsyncAction('_BouquetRedFlowersViewPageStore.refreshFlower');

  @override
  Future<void> refreshFlower(FlowerStore targetStore) {
    return _$refreshFlowerAsyncAction.run(() => super.refreshFlower(targetStore));
  }

  final _$updateFlowerAsyncAction = AsyncAction('_BouquetRedFlowersViewPageStore.updateFlower');

  @override
  Future<void> updateFlower(FlowerStore newTargetStore, FlowerStore oldTargetStore) {
    return _$updateFlowerAsyncAction.run(() => super.updateFlower(newTargetStore, oldTargetStore));
  }

  final _$deleteFlowerAsyncAction = AsyncAction('_BouquetRedFlowersViewPageStore.deleteFlower');

  @override
  Future<void> deleteFlower(FlowerStore targetStore) {
    return _$deleteFlowerAsyncAction.run(() => super.deleteFlower(targetStore));
  }

  final _$_BouquetRedFlowersViewPageStoreActionController = ActionController(name: '_BouquetRedFlowersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BouquetRedFlowersViewPageStoreActionController.startAction(name: '_BouquetRedFlowersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BouquetRedFlowersViewPageStoreActionController.endAction(_$actionInfo);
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
