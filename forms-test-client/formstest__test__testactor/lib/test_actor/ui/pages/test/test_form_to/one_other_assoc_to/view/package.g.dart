// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.one_other_assoc_to.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOOneOtherAssocTOViewPageStore on _TestTestFormTOOneOtherAssocTOViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestFormTOOneOtherAssocTOViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOOneOtherAssocTOViewPageStore.targetStore');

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

  final _$refreshOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherAssocTOViewPageStore.refreshOtherAssocTO');

  @override
  Future<void> refreshOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$refreshOtherAssocTOAsyncAction.run(() => super.refreshOtherAssocTO(targetStore));
  }

  final _$updateOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherAssocTOViewPageStore.updateOtherAssocTO');

  @override
  Future<void> updateOtherAssocTO(TestOtherAssocTOStore newTargetStore, TestOtherAssocTOStore oldTargetStore) {
    return _$updateOtherAssocTOAsyncAction.run(() => super.updateOtherAssocTO(newTargetStore, oldTargetStore));
  }

  final _$deleteOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherAssocTOViewPageStore.deleteOtherAssocTO');

  @override
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$deleteOtherAssocTOAsyncAction.run(() => super.deleteOtherAssocTO(targetStore));
  }

  final _$_TestTestFormTOOneOtherAssocTOViewPageStoreActionController = ActionController(name: '_TestTestFormTOOneOtherAssocTOViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_TestTestFormTOOneOtherAssocTOViewPageStoreActionController.startAction(name: '_TestTestFormTOOneOtherAssocTOViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestFormTOOneOtherAssocTOViewPageStoreActionController.endAction(_$actionInfo);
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
