// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.tests.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorTestsUpdatePageStore on _TestTestActorTestsUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsUpdatePageStore.refreshTestFormTO');

  @override
  Future<void> refreshTestFormTO(TestTestFormTOStore targetStore) {
    return _$refreshTestFormTOAsyncAction.run(() => super.refreshTestFormTO(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_TestTestActorTestsUpdatePageStore.validate');

  @override
  Future<TestTestFormTOStore> validate(TestTestFormTOStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_TestTestActorTestsUpdatePageStoreActionController = ActionController(name: '_TestTestActorTestsUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestActorTestsUpdatePageStoreActionController.startAction(name: '_TestTestActorTestsUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestActorTestsUpdatePageStoreActionController.endAction(_$actionInfo);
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
