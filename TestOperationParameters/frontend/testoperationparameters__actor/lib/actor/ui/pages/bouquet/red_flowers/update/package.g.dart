// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet.red_flowers.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetRedFlowersUpdatePageStore on _BouquetRedFlowersUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BouquetRedFlowersUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetRedFlowersUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_BouquetRedFlowersUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshFlowerAsyncAction = AsyncAction('_BouquetRedFlowersUpdatePageStore.refreshFlower');

  @override
  Future<void> refreshFlower(FlowerStore targetStore) {
    return _$refreshFlowerAsyncAction.run(() => super.refreshFlower(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_BouquetRedFlowersUpdatePageStore.validate');

  @override
  Future<FlowerStore> validate(FlowerStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_BouquetRedFlowersUpdatePageStoreActionController = ActionController(name: '_BouquetRedFlowersUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BouquetRedFlowersUpdatePageStoreActionController.startAction(name: '_BouquetRedFlowersUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BouquetRedFlowersUpdatePageStoreActionController.endAction(_$actionInfo);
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
