// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.multiple_others.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOMultipleOthersUpdatePageStore on _TestTestFormTOMultipleOthersUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestFormTOMultipleOthersUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOMultipleOthersUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_TestTestFormTOMultipleOthersUpdatePageStore.validationAttributeErrorMessageMap');

  @override
  ObservableMap<String, ErrorMessage> get validationAttributeErrorMessageMap {
    _$validationAttributeErrorMessageMapAtom.reportRead();
    return super.validationAttributeErrorMessageMap;
  }

  @override
  set validationAttributeErrorMessageMap(ObservableMap<String, ErrorMessage> value) {
    _$validationAttributeErrorMessageMapAtom.reportWrite(value, super.validationAttributeErrorMessageMap, () {
      super.validationAttributeErrorMessageMap = value;
    });
  }

  final _$refreshOtherTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOthersUpdatePageStore.refreshOtherTO');

  @override
  Future<void> refreshOtherTO(TestOtherTOStore targetStore) {
    return _$refreshOtherTOAsyncAction.run(() => super.refreshOtherTO(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_TestTestFormTOMultipleOthersUpdatePageStore.validate');

  @override
  Future<TestOtherTOStore> validate(TestOtherTOStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_TestTestFormTOMultipleOthersUpdatePageStoreActionController = ActionController(name: '_TestTestFormTOMultipleOthersUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestFormTOMultipleOthersUpdatePageStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOthersUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestFormTOMultipleOthersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap}
    ''';
  }
}
