// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.other_assoc_tos.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorOtherAssocTOsViewPageStore on _TestTestActorOtherAssocTOsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestActorOtherAssocTOsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorOtherAssocTOsViewPageStore.targetStore');

  @override
  TestOtherAssocTOStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TestOtherAssocTOStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshOtherAssocTOAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsViewPageStore.refreshOtherAssocTO');

  @override
  Future<void> refreshOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$refreshOtherAssocTOAsyncAction.run(() => super.refreshOtherAssocTO(targetStore));
  }

  final _$updateOtherAssocTOAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsViewPageStore.updateOtherAssocTO');

  @override
  Future<void> updateOtherAssocTO(TestOtherAssocTOStore newTargetStore, TestOtherAssocTOStore oldTargetStore) {
    return _$updateOtherAssocTOAsyncAction.run(() => super.updateOtherAssocTO(newTargetStore, oldTargetStore));
  }

  final _$deleteOtherAssocTOAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsViewPageStore.deleteOtherAssocTO');

  @override
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$deleteOtherAssocTOAsyncAction.run(() => super.deleteOtherAssocTO(targetStore));
  }

  final _$_TestTestActorOtherAssocTOsViewPageStoreActionController = ActionController(name: '_TestTestActorOtherAssocTOsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_TestTestActorOtherAssocTOsViewPageStoreActionController.startAction(name: '_TestTestActorOtherAssocTOsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestActorOtherAssocTOsViewPageStoreActionController.endAction(_$actionInfo);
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
