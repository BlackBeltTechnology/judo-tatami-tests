// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.owner_info.shops.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$OwnerInfoShopsViewPageStore on _OwnerInfoShopsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_OwnerInfoShopsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_OwnerInfoShopsViewPageStore.targetStore');

  @override
  StrangePackageNameShopsGiftShopStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(StrangePackageNameShopsGiftShopStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshGiftShopAsyncAction = AsyncAction('_OwnerInfoShopsViewPageStore.refreshGiftShop');

  @override
  Future<void> refreshGiftShop(StrangePackageNameShopsGiftShopStore targetStore) {
    return _$refreshGiftShopAsyncAction.run(() => super.refreshGiftShop(targetStore));
  }

  final _$_OwnerInfoShopsViewPageStoreActionController = ActionController(name: '_OwnerInfoShopsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_OwnerInfoShopsViewPageStoreActionController.startAction(name: '_OwnerInfoShopsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_OwnerInfoShopsViewPageStoreActionController.endAction(_$actionInfo);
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
