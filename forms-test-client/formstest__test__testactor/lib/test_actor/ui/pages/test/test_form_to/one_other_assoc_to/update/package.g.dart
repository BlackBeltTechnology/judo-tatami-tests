// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.one_other_assoc_to.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOOneOtherAssocTOUpdatePageStore on _TestTestFormTOOneOtherAssocTOUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestFormTOOneOtherAssocTOUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOOneOtherAssocTOUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_TestTestFormTOOneOtherAssocTOUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOOneOtherAssocTOUpdatePageStore.refreshOtherAssocTO');

  @override
  Future<void> refreshOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$refreshOtherAssocTOAsyncAction.run(() => super.refreshOtherAssocTO(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_TestTestFormTOOneOtherAssocTOUpdatePageStore.validate');

  @override
  Future<TestOtherAssocTOStore> validate(TestOtherAssocTOStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_TestTestFormTOOneOtherAssocTOUpdatePageStoreActionController = ActionController(name: '_TestTestFormTOOneOtherAssocTOUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestFormTOOneOtherAssocTOUpdatePageStoreActionController.startAction(
        name: '_TestTestFormTOOneOtherAssocTOUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestFormTOOneOtherAssocTOUpdatePageStoreActionController.endAction(_$actionInfo);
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
