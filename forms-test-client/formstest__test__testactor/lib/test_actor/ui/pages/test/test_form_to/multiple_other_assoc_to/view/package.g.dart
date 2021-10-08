// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOMultipleOtherAssocTOViewPageStore on _TestTestFormTOMultipleOtherAssocTOViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOViewPageStore.targetStore');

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

  final _$refreshOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOViewPageStore.refreshOtherAssocTO');

  @override
  Future<void> refreshOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$refreshOtherAssocTOAsyncAction.run(() => super.refreshOtherAssocTO(targetStore));
  }

  final _$updateOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOViewPageStore.updateOtherAssocTO');

  @override
  Future<void> updateOtherAssocTO(TestOtherAssocTOStore newTargetStore, TestOtherAssocTOStore oldTargetStore) {
    return _$updateOtherAssocTOAsyncAction.run(() => super.updateOtherAssocTO(newTargetStore, oldTargetStore));
  }

  final _$deleteOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOViewPageStore.deleteOtherAssocTO');

  @override
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$deleteOtherAssocTOAsyncAction.run(() => super.deleteOtherAssocTO(targetStore));
  }

  final _$_TestTestFormTOMultipleOtherAssocTOViewPageStoreActionController = ActionController(name: '_TestTestFormTOMultipleOtherAssocTOViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestFormTOMultipleOtherAssocTOViewPageStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOtherAssocTOViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOViewPageStoreActionController.endAction(_$actionInfo);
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
