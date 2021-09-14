// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.tests.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorTestsViewPageStore on _TestTestActorTestsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestActorTestsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorTestsViewPageStore.targetStore');

  @override
  TestTestFormTOStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TestTestFormTOStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsViewPageStore.refreshTestFormTO');

  @override
  Future<void> refreshTestFormTO(TestTestFormTOStore targetStore) {
    return _$refreshTestFormTOAsyncAction.run(() => super.refreshTestFormTO(targetStore));
  }

  final _$updateTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsViewPageStore.updateTestFormTO');

  @override
  Future<TestTestFormTOStore> updateTestFormTO(TestTestFormTOStore targetStore) {
    return _$updateTestFormTOAsyncAction.run(() => super.updateTestFormTO(targetStore));
  }

  final _$deleteTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsViewPageStore.deleteTestFormTO');

  @override
  Future<void> deleteTestFormTO(TestTestFormTOStore targetStore) {
    return _$deleteTestFormTOAsyncAction.run(() => super.deleteTestFormTO(targetStore));
  }

  final _$_TestTestActorTestsViewPageStoreActionController = ActionController(name: '_TestTestActorTestsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestActorTestsViewPageStoreActionController.startAction(name: '_TestTestActorTestsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestActorTestsViewPageStoreActionController.endAction(_$actionInfo);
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
