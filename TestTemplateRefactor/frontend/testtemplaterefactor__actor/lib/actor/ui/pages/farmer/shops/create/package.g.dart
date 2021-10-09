// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.farmer.shops.create;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FarmerShopsCreatePageStore on _FarmerShopsCreatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_FarmerShopsCreatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_FarmerShopsCreatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_FarmerShopsCreatePageStore.validationAttributeErrorMessageMap');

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

  final _$getDefaultsAsyncAction = AsyncAction('_FarmerShopsCreatePageStore.getDefaults');

  @override
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$validateAsyncAction = AsyncAction('_FarmerShopsCreatePageStore.validate');

  @override
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> validate(
      FarmerStore ownerStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(ownerStore, targetStore));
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
