// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.company.bank_accounts.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CompanyBankAccountsViewPageStore on _CompanyBankAccountsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_CompanyBankAccountsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CompanyBankAccountsViewPageStore.targetStore');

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

  final _$refreshBankAccountAsyncAction = AsyncAction('_CompanyBankAccountsViewPageStore.refreshBankAccount');

  @override
  Future<void> refreshBankAccount(BankAccountStore targetStore) {
    return _$refreshBankAccountAsyncAction.run(() => super.refreshBankAccount(targetStore));
  }

  final _$_CompanyBankAccountsViewPageStoreActionController = ActionController(name: '_CompanyBankAccountsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_CompanyBankAccountsViewPageStoreActionController.startAction(name: '_CompanyBankAccountsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CompanyBankAccountsViewPageStoreActionController.endAction(_$actionInfo);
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
