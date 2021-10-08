// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.other_tos.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorOtherTOsViewPageStore on _TestTestActorOtherTOsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestActorOtherTOsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorOtherTOsViewPageStore.targetStore');

  @override
  TestOtherTOStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TestOtherTOStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshOtherTOAsyncAction = AsyncAction('_TestTestActorOtherTOsViewPageStore.refreshOtherTO');

  @override
  Future<void> refreshOtherTO(TestOtherTOStore targetStore) {
    return _$refreshOtherTOAsyncAction.run(() => super.refreshOtherTO(targetStore));
  }

  final _$updateOtherTOAsyncAction = AsyncAction('_TestTestActorOtherTOsViewPageStore.updateOtherTO');

  @override
  Future<void> updateOtherTO(TestOtherTOStore newTargetStore, TestOtherTOStore oldTargetStore) {
    return _$updateOtherTOAsyncAction.run(() => super.updateOtherTO(newTargetStore, oldTargetStore));
  }

  final _$deleteOtherTOAsyncAction = AsyncAction('_TestTestActorOtherTOsViewPageStore.deleteOtherTO');

  @override
  Future<void> deleteOtherTO(TestOtherTOStore targetStore) {
    return _$deleteOtherTOAsyncAction.run(() => super.deleteOtherTO(targetStore));
  }

  final _$_TestTestActorOtherTOsViewPageStoreActionController = ActionController(name: '_TestTestActorOtherTOsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestActorOtherTOsViewPageStoreActionController.startAction(name: '_TestTestActorOtherTOsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestActorOtherTOsViewPageStoreActionController.endAction(_$actionInfo);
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
