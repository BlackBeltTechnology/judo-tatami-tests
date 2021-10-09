// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank_info.bank_accounts.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankInfoBankAccountsViewPageStore on _BankInfoBankAccountsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BankInfoBankAccountsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankInfoBankAccountsViewPageStore.targetStore');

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

  final _$refreshBankAccountInfoAsyncAction = AsyncAction('_BankInfoBankAccountsViewPageStore.refreshBankAccountInfo');

  @override
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$refreshBankAccountInfoAsyncAction.run(() => super.refreshBankAccountInfo(targetStore));
  }

  final _$updateBankAccountInfoAsyncAction = AsyncAction('_BankInfoBankAccountsViewPageStore.updateBankAccountInfo');

  @override
  Future<void> updateBankAccountInfo(BankAccountInfoStore newTargetStore, BankAccountInfoStore oldTargetStore) {
    return _$updateBankAccountInfoAsyncAction.run(() => super.updateBankAccountInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteBankAccountInfoAsyncAction = AsyncAction('_BankInfoBankAccountsViewPageStore.deleteBankAccountInfo');

  @override
  Future<void> deleteBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$deleteBankAccountInfoAsyncAction.run(() => super.deleteBankAccountInfo(targetStore));
  }

  final _$_BankInfoBankAccountsViewPageStoreActionController = ActionController(name: '_BankInfoBankAccountsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BankInfoBankAccountsViewPageStoreActionController.startAction(name: '_BankInfoBankAccountsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BankInfoBankAccountsViewPageStoreActionController.endAction(_$actionInfo);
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
