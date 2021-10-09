// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.extra_gnome.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenExtraGnomeViewPageStore on _GardenExtraGnomeViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_GardenExtraGnomeViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenExtraGnomeViewPageStore.targetStore');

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

  final _$refreshGnomeAsyncAction = AsyncAction('_GardenExtraGnomeViewPageStore.refreshGnome');

  @override
  Future<void> refreshGnome(GnomeStore targetStore) {
    return _$refreshGnomeAsyncAction.run(() => super.refreshGnome(targetStore));
  }

  final _$_GardenExtraGnomeViewPageStoreActionController = ActionController(name: '_GardenExtraGnomeViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenExtraGnomeViewPageStoreActionController.startAction(name: '_GardenExtraGnomeViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenExtraGnomeViewPageStoreActionController.endAction(_$actionInfo);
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
