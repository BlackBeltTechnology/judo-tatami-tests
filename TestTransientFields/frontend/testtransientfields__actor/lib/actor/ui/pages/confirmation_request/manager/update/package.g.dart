// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.confirmation_request.manager.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ConfirmationRequestManagerUpdatePageStore on _ConfirmationRequestManagerUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ConfirmationRequestManagerUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ConfirmationRequestManagerUpdatePageStore.targetStore');

  @override
  ManagerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(ManagerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ConfirmationRequestManagerUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshManagerAsyncAction = AsyncAction('_ConfirmationRequestManagerUpdatePageStore.refreshManager');

  @override
  Future<void> refreshManager(ManagerStore targetStore) {
    return _$refreshManagerAsyncAction.run(() => super.refreshManager(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ConfirmationRequestManagerUpdatePageStore.validate');

  @override
  Future<ManagerStore> validate(ManagerStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_ConfirmationRequestManagerUpdatePageStoreActionController = ActionController(name: '_ConfirmationRequestManagerUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_ConfirmationRequestManagerUpdatePageStoreActionController.startAction(name: '_ConfirmationRequestManagerUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ConfirmationRequestManagerUpdatePageStoreActionController.endAction(_$actionInfo);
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
