// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet_plan.roses.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetPlanRosesViewPageStore on _BouquetPlanRosesViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BouquetPlanRosesViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetPlanRosesViewPageStore.targetStore');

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

  final _$refreshFlowerInfoAsyncAction = AsyncAction('_BouquetPlanRosesViewPageStore.refreshFlowerInfo');

  @override
  Future<void> refreshFlowerInfo(FlowerInfoStore targetStore) {
    return _$refreshFlowerInfoAsyncAction.run(() => super.refreshFlowerInfo(targetStore));
  }

  final _$_BouquetPlanRosesViewPageStoreActionController = ActionController(name: '_BouquetPlanRosesViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BouquetPlanRosesViewPageStoreActionController.startAction(name: '_BouquetPlanRosesViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BouquetPlanRosesViewPageStoreActionController.endAction(_$actionInfo);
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
