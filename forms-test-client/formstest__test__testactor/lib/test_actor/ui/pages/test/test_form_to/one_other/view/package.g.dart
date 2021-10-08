// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.one_other.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOOneOtherViewPageStore on _TestTestFormTOOneOtherViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestFormTOOneOtherViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOOneOtherViewPageStore.targetStore');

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

  final _$refreshOtherTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherViewPageStore.refreshOtherTO');

  @override
  Future<void> refreshOtherTO(TestOtherTOStore targetStore) {
    return _$refreshOtherTOAsyncAction.run(() => super.refreshOtherTO(targetStore));
  }

  final _$updateOtherTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherViewPageStore.updateOtherTO');

  @override
  Future<void> updateOtherTO(TestOtherTOStore newTargetStore, TestOtherTOStore oldTargetStore) {
    return _$updateOtherTOAsyncAction.run(() => super.updateOtherTO(newTargetStore, oldTargetStore));
  }

  final _$deleteOtherTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherViewPageStore.deleteOtherTO');

  @override
  Future<void> deleteOtherTO(TestOtherTOStore targetStore) {
    return _$deleteOtherTOAsyncAction.run(() => super.deleteOtherTO(targetStore));
  }

  final _$_TestTestFormTOOneOtherViewPageStoreActionController = ActionController(name: '_TestTestFormTOOneOtherViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_TestTestFormTOOneOtherViewPageStoreActionController.startAction(name: '_TestTestFormTOOneOtherViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestFormTOOneOtherViewPageStoreActionController.endAction(_$actionInfo);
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
