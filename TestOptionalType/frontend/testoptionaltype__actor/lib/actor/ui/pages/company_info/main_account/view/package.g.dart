// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.company_info.main_account.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CompanyInfoMainAccountViewPageStore on _CompanyInfoMainAccountViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_CompanyInfoMainAccountViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CompanyInfoMainAccountViewPageStore.targetStore');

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

  final _$refreshBankAccountInfoAsyncAction = AsyncAction('_CompanyInfoMainAccountViewPageStore.refreshBankAccountInfo');

  @override
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$refreshBankAccountInfoAsyncAction.run(() => super.refreshBankAccountInfo(targetStore));
  }

  final _$_CompanyInfoMainAccountViewPageStoreActionController = ActionController(name: '_CompanyInfoMainAccountViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_CompanyInfoMainAccountViewPageStoreActionController.startAction(name: '_CompanyInfoMainAccountViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CompanyInfoMainAccountViewPageStoreActionController.endAction(_$actionInfo);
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
