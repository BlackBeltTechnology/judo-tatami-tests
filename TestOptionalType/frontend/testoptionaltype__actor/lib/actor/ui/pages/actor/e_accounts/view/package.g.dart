// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_accounts.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorEAccountsViewPageStore on _ActorEAccountsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorEAccountsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorEAccountsViewPageStore.targetStore');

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

  final _$refreshBankAccountAsyncAction = AsyncAction('_ActorEAccountsViewPageStore.refreshBankAccount');

  @override
  Future<void> refreshBankAccount(BankAccountStore targetStore) {
    return _$refreshBankAccountAsyncAction.run(() => super.refreshBankAccount(targetStore));
  }

  final _$updateBankAccountAsyncAction = AsyncAction('_ActorEAccountsViewPageStore.updateBankAccount');

  @override
  Future<void> updateBankAccount(BankAccountStore newTargetStore, BankAccountStore oldTargetStore) {
    return _$updateBankAccountAsyncAction.run(() => super.updateBankAccount(newTargetStore, oldTargetStore));
  }

  final _$deleteBankAccountAsyncAction = AsyncAction('_ActorEAccountsViewPageStore.deleteBankAccount');

  @override
  Future<void> deleteBankAccount(BankAccountStore targetStore) {
    return _$deleteBankAccountAsyncAction.run(() => super.deleteBankAccount(targetStore));
  }

  final _$_ActorEAccountsViewPageStoreActionController = ActionController(name: '_ActorEAccountsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorEAccountsViewPageStoreActionController.startAction(name: '_ActorEAccountsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorEAccountsViewPageStoreActionController.endAction(_$actionInfo);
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
