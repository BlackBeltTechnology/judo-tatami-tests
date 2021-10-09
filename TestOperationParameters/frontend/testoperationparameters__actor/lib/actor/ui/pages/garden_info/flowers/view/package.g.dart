// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.flowers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoFlowersViewPageStore on _GardenInfoFlowersViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_GardenInfoFlowersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoFlowersViewPageStore.targetStore');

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

  final _$refreshFlowerInfoAsyncAction = AsyncAction('_GardenInfoFlowersViewPageStore.refreshFlowerInfo');

  @override
  Future<void> refreshFlowerInfo(FlowerInfoStore targetStore) {
    return _$refreshFlowerInfoAsyncAction.run(() => super.refreshFlowerInfo(targetStore));
  }

  final _$_GardenInfoFlowersViewPageStoreActionController = ActionController(name: '_GardenInfoFlowersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_GardenInfoFlowersViewPageStoreActionController.startAction(name: '_GardenInfoFlowersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_GardenInfoFlowersViewPageStoreActionController.endAction(_$actionInfo);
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
