// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.multiple_others.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOMultipleOthersViewPageStore on _TestTestFormTOMultipleOthersViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestFormTOMultipleOthersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOMultipleOthersViewPageStore.targetStore');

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

  final _$refreshOtherTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOthersViewPageStore.refreshOtherTO');

  @override
  Future<void> refreshOtherTO(TestOtherTOStore targetStore) {
    return _$refreshOtherTOAsyncAction.run(() => super.refreshOtherTO(targetStore));
  }

  final _$updateOtherTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOthersViewPageStore.updateOtherTO');

  @override
  Future<void> updateOtherTO(TestOtherTOStore newTargetStore, TestOtherTOStore oldTargetStore) {
    return _$updateOtherTOAsyncAction.run(() => super.updateOtherTO(newTargetStore, oldTargetStore));
  }

  final _$deleteOtherTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOthersViewPageStore.deleteOtherTO');

  @override
  Future<void> deleteOtherTO(TestOtherTOStore targetStore) {
    return _$deleteOtherTOAsyncAction.run(() => super.deleteOtherTO(targetStore));
  }

  final _$_TestTestFormTOMultipleOthersViewPageStoreActionController = ActionController(name: '_TestTestFormTOMultipleOthersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_TestTestFormTOMultipleOthersViewPageStoreActionController.startAction(name: '_TestTestFormTOMultipleOthersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestFormTOMultipleOthersViewPageStoreActionController.endAction(_$actionInfo);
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
