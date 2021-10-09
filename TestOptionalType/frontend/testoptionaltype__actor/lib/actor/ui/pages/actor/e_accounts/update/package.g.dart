// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_accounts.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorEAccountsUpdatePageStore on _ActorEAccountsUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorEAccountsUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorEAccountsUpdatePageStore.targetStore');

  @override
  BankAccountStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankAccountStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_ActorEAccountsUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshBankAccountAsyncAction = AsyncAction('_ActorEAccountsUpdatePageStore.refreshBankAccount');

  @override
  Future<void> refreshBankAccount(BankAccountStore targetStore) {
    return _$refreshBankAccountAsyncAction.run(() => super.refreshBankAccount(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorEAccountsUpdatePageStore.validate');

  @override
  Future<BankAccountStore> validate(BankAccountStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_ActorEAccountsUpdatePageStoreActionController = ActionController(name: '_ActorEAccountsUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorEAccountsUpdatePageStoreActionController.startAction(name: '_ActorEAccountsUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorEAccountsUpdatePageStoreActionController.endAction(_$actionInfo);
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
