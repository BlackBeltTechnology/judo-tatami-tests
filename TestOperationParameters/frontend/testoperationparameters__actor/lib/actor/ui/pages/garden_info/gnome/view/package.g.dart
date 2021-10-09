// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.gnome.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoGnomeViewPageStore on _GardenInfoGnomeViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_GardenInfoGnomeViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoGnomeViewPageStore.targetStore');

  @override
  GnomeInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GnomeInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshGnomeInfoAsyncAction = AsyncAction('_GardenInfoGnomeViewPageStore.refreshGnomeInfo');

  @override
  Future<void> refreshGnomeInfo(GnomeInfoStore targetStore) {
    return _$refreshGnomeInfoAsyncAction.run(() => super.refreshGnomeInfo(targetStore));
  }

  final _$_GardenInfoGnomeViewPageStoreActionController = ActionController(name: '_GardenInfoGnomeViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenInfoGnomeViewPageStoreActionController.startAction(name: '_GardenInfoGnomeViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenInfoGnomeViewPageStoreActionController.endAction(_$actionInfo);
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
