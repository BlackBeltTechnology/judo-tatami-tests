// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank_account_info.bank.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankAccountInfoBankViewPageStore on _BankAccountInfoBankViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BankAccountInfoBankViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankAccountInfoBankViewPageStore.targetStore');

  @override
  BankInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshBankInfoAsyncAction = AsyncAction('_BankAccountInfoBankViewPageStore.refreshBankInfo');

  @override
  Future<void> refreshBankInfo(BankInfoStore targetStore) {
    return _$refreshBankInfoAsyncAction.run(() => super.refreshBankInfo(targetStore));
  }

  final _$_BankAccountInfoBankViewPageStoreActionController = ActionController(name: '_BankAccountInfoBankViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BankAccountInfoBankViewPageStoreActionController.startAction(name: '_BankAccountInfoBankViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BankAccountInfoBankViewPageStoreActionController.endAction(_$actionInfo);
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
