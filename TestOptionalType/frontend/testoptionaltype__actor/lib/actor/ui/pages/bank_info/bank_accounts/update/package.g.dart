// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank_info.bank_accounts.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankInfoBankAccountsUpdatePageStore on _BankInfoBankAccountsUpdatePageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BankInfoBankAccountsUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankInfoBankAccountsUpdatePageStore.targetStore');

  @override
  BankAccountInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankAccountInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_BankInfoBankAccountsUpdatePageStore.validationAttributeErrorMessageMap');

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

  final _$refreshBankAccountInfoAsyncAction = AsyncAction('_BankInfoBankAccountsUpdatePageStore.refreshBankAccountInfo');

  @override
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$refreshBankAccountInfoAsyncAction.run(() => super.refreshBankAccountInfo(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_BankInfoBankAccountsUpdatePageStore.validate');

  @override
  Future<BankAccountInfoStore> validate(BankAccountInfoStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_BankInfoBankAccountsUpdatePageStoreActionController = ActionController(name: '_BankInfoBankAccountsUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_BankInfoBankAccountsUpdatePageStoreActionController.startAction(name: '_BankInfoBankAccountsUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BankInfoBankAccountsUpdatePageStoreActionController.endAction(_$actionInfo);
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
