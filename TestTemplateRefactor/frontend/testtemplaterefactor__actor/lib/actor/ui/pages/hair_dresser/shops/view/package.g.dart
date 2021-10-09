// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.hair_dresser.shops.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$HairDresserShopsViewPageStore on _HairDresserShopsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_HairDresserShopsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_HairDresserShopsViewPageStore.targetStore');

  @override
  StrangePackageNameShopsServicesHairSalonStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(StrangePackageNameShopsServicesHairSalonStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshHairSalonAsyncAction = AsyncAction('_HairDresserShopsViewPageStore.refreshHairSalon');

  @override
  Future<void> refreshHairSalon(StrangePackageNameShopsServicesHairSalonStore targetStore) {
    return _$refreshHairSalonAsyncAction.run(() => super.refreshHairSalon(targetStore));
  }

  final _$_HairDresserShopsViewPageStoreActionController = ActionController(name: '_HairDresserShopsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_HairDresserShopsViewPageStoreActionController.startAction(name: '_HairDresserShopsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_HairDresserShopsViewPageStoreActionController.endAction(_$actionInfo);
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
