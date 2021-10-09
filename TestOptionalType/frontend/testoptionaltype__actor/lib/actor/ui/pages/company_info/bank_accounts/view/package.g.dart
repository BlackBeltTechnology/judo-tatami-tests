// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.company_info.bank_accounts.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CompanyInfoBankAccountsViewPageStore on _CompanyInfoBankAccountsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_CompanyInfoBankAccountsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CompanyInfoBankAccountsViewPageStore.targetStore');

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

  final _$refreshBankAccountInfoAsyncAction = AsyncAction('_CompanyInfoBankAccountsViewPageStore.refreshBankAccountInfo');

  @override
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$refreshBankAccountInfoAsyncAction.run(() => super.refreshBankAccountInfo(targetStore));
  }

  final _$_CompanyInfoBankAccountsViewPageStoreActionController = ActionController(name: '_CompanyInfoBankAccountsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_CompanyInfoBankAccountsViewPageStoreActionController.startAction(name: '_CompanyInfoBankAccountsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CompanyInfoBankAccountsViewPageStoreActionController.endAction(_$actionInfo);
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
