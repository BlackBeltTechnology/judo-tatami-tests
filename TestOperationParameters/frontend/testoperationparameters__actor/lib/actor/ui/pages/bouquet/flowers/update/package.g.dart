// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet.flowers.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetFlowersUpdatePageStore on _BouquetFlowersUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BouquetFlowersUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetFlowersUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_BouquetFlowersUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshFlowerAsyncAction = AsyncAction('_BouquetFlowersUpdatePageStore.refreshFlower');

  @override
  Future<void> refreshFlower(FlowerStore targetStore) {
    return _$refreshFlowerAsyncAction.run(() => super.refreshFlower(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_BouquetFlowersUpdatePageStore.validate');

  @override
  Future<FlowerStore> validate(FlowerStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_BouquetFlowersUpdatePageStoreActionController = ActionController(name: '_BouquetFlowersUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BouquetFlowersUpdatePageStoreActionController.startAction(name: '_BouquetFlowersUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BouquetFlowersUpdatePageStoreActionController.endAction(_$actionInfo);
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
