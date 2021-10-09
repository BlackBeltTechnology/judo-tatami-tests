// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.farmer.shops.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FarmerShopsViewPageStore on _FarmerShopsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_FarmerShopsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_FarmerShopsViewPageStore.targetStore');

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

  final _$refreshOrganicMarketAsyncAction = AsyncAction('_FarmerShopsViewPageStore.refreshOrganicMarket');

  @override
  Future<void> refreshOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) {
    return _$refreshOrganicMarketAsyncAction.run(() => super.refreshOrganicMarket(targetStore));
  }

  final _$updateOrganicMarketAsyncAction = AsyncAction('_FarmerShopsViewPageStore.updateOrganicMarket');

  @override
  Future<void> updateOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore newTargetStore,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore oldTargetStore) {
    return _$updateOrganicMarketAsyncAction.run(() => super.updateOrganicMarket(newTargetStore, oldTargetStore));
  }

  final _$deleteOrganicMarketAsyncAction = AsyncAction('_FarmerShopsViewPageStore.deleteOrganicMarket');

  @override
  Future<void> deleteOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) {
    return _$deleteOrganicMarketAsyncAction.run(() => super.deleteOrganicMarket(targetStore));
  }

  final _$_FarmerShopsViewPageStoreActionController = ActionController(name: '_FarmerShopsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_FarmerShopsViewPageStoreActionController.startAction(name: '_FarmerShopsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_FarmerShopsViewPageStoreActionController.endAction(_$actionInfo);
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
