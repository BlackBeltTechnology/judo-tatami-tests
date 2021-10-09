// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bank_account.bank.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BankAccountBankViewPageStore on _BankAccountBankViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_BankAccountBankViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BankAccountBankViewPageStore.targetStore');

  @override
  BankStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(BankStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshBankAsyncAction = AsyncAction('_BankAccountBankViewPageStore.refreshBank');

  @override
  Future<void> refreshBank(BankStore targetStore) {
    return _$refreshBankAsyncAction.run(() => super.refreshBank(targetStore));
  }

  final _$_BankAccountBankViewPageStoreActionController = ActionController(name: '_BankAccountBankViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_BankAccountBankViewPageStoreActionController.startAction(name: '_BankAccountBankViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_BankAccountBankViewPageStoreActionController.endAction(_$actionInfo);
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
