// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.bank_accounts.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorBankAccountsViewPageStore on _ActorBankAccountsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorBankAccountsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorBankAccountsViewPageStore.targetStore');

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

  final _$refreshBankAccountInfoAsyncAction = AsyncAction('_ActorBankAccountsViewPageStore.refreshBankAccountInfo');

  @override
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$refreshBankAccountInfoAsyncAction.run(() => super.refreshBankAccountInfo(targetStore));
  }

  final _$updateBankAccountInfoAsyncAction = AsyncAction('_ActorBankAccountsViewPageStore.updateBankAccountInfo');

  @override
  Future<void> updateBankAccountInfo(BankAccountInfoStore newTargetStore, BankAccountInfoStore oldTargetStore) {
    return _$updateBankAccountInfoAsyncAction.run(() => super.updateBankAccountInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteBankAccountInfoAsyncAction = AsyncAction('_ActorBankAccountsViewPageStore.deleteBankAccountInfo');

  @override
  Future<void> deleteBankAccountInfo(BankAccountInfoStore targetStore) {
    return _$deleteBankAccountInfoAsyncAction.run(() => super.deleteBankAccountInfo(targetStore));
  }

  final _$_ActorBankAccountsViewPageStoreActionController = ActionController(name: '_ActorBankAccountsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorBankAccountsViewPageStoreActionController.startAction(name: '_ActorBankAccountsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorBankAccountsViewPageStoreActionController.endAction(_$actionInfo);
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
