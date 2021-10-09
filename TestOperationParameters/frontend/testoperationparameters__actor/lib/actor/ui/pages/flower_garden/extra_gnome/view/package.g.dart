// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.flower_garden.extra_gnome.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FlowerGardenExtraGnomeViewPageStore on _FlowerGardenExtraGnomeViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_FlowerGardenExtraGnomeViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_FlowerGardenExtraGnomeViewPageStore.targetStore');

  @override
  GnomeStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GnomeStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshGnomeAsyncAction = AsyncAction('_FlowerGardenExtraGnomeViewPageStore.refreshGnome');

  @override
  Future<void> refreshGnome(GnomeStore targetStore) {
    return _$refreshGnomeAsyncAction.run(() => super.refreshGnome(targetStore));
  }

  final _$_FlowerGardenExtraGnomeViewPageStoreActionController = ActionController(name: '_FlowerGardenExtraGnomeViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_FlowerGardenExtraGnomeViewPageStoreActionController.startAction(name: '_FlowerGardenExtraGnomeViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_FlowerGardenExtraGnomeViewPageStoreActionController.endAction(_$actionInfo);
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
