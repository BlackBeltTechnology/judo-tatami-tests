// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.one_daisy.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoOneDaisyViewPageStore on _GardenInfoOneDaisyViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_GardenInfoOneDaisyViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoOneDaisyViewPageStore.targetStore');

  @override
  FlowerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FlowerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshFlowerInfoAsyncAction = AsyncAction('_GardenInfoOneDaisyViewPageStore.refreshFlowerInfo');

  @override
  Future<void> refreshFlowerInfo(FlowerInfoStore targetStore) {
    return _$refreshFlowerInfoAsyncAction.run(() => super.refreshFlowerInfo(targetStore));
  }

  final _$_GardenInfoOneDaisyViewPageStoreActionController = ActionController(name: '_GardenInfoOneDaisyViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenInfoOneDaisyViewPageStoreActionController.startAction(name: '_GardenInfoOneDaisyViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenInfoOneDaisyViewPageStoreActionController.endAction(_$actionInfo);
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
