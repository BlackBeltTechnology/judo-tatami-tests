// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.farmer.shops.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FarmerShopsUpdatePageStore on _FarmerShopsUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_FarmerShopsUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_FarmerShopsUpdatePageStore.targetStore');

  @override
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_FarmerShopsUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshOrganicMarketAsyncAction = AsyncAction('_FarmerShopsUpdatePageStore.refreshOrganicMarket');

  @override
  Future<void> refreshOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) {
    return _$refreshOrganicMarketAsyncAction.run(() => super.refreshOrganicMarket(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_FarmerShopsUpdatePageStore.validate');

  @override
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> validate(
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_FarmerShopsUpdatePageStoreActionController = ActionController(name: '_FarmerShopsUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_FarmerShopsUpdatePageStoreActionController.startAction(name: '_FarmerShopsUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_FarmerShopsUpdatePageStoreActionController.endAction(_$actionInfo);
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
