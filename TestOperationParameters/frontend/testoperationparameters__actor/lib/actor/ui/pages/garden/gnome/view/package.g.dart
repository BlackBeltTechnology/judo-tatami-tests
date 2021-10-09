// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.gnome.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenGnomeViewPageStore on _GardenGnomeViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_GardenGnomeViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenGnomeViewPageStore.targetStore');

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

  final _$refreshGnomeAsyncAction = AsyncAction('_GardenGnomeViewPageStore.refreshGnome');

  @override
  Future<void> refreshGnome(GnomeStore targetStore) {
    return _$refreshGnomeAsyncAction.run(() => super.refreshGnome(targetStore));
  }

  final _$_GardenGnomeViewPageStoreActionController = ActionController(name: '_GardenGnomeViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenGnomeViewPageStoreActionController.startAction(name: '_GardenGnomeViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenGnomeViewPageStoreActionController.endAction(_$actionInfo);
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
