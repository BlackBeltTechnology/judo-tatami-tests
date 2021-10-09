// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.banks.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorBanksViewPageStore on _ActorBanksViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorBanksViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorBanksViewPageStore.targetStore');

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

  final _$refreshBankInfoAsyncAction = AsyncAction('_ActorBanksViewPageStore.refreshBankInfo');

  @override
  Future<void> refreshBankInfo(BankInfoStore targetStore) {
    return _$refreshBankInfoAsyncAction.run(() => super.refreshBankInfo(targetStore));
  }

  final _$updateBankInfoAsyncAction = AsyncAction('_ActorBanksViewPageStore.updateBankInfo');

  @override
  Future<void> updateBankInfo(BankInfoStore newTargetStore, BankInfoStore oldTargetStore) {
    return _$updateBankInfoAsyncAction.run(() => super.updateBankInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteBankInfoAsyncAction = AsyncAction('_ActorBanksViewPageStore.deleteBankInfo');

  @override
  Future<void> deleteBankInfo(BankInfoStore targetStore) {
    return _$deleteBankInfoAsyncAction.run(() => super.deleteBankInfo(targetStore));
  }

  final _$_ActorBanksViewPageStoreActionController = ActionController(name: '_ActorBanksViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorBanksViewPageStoreActionController.startAction(name: '_ActorBanksViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorBanksViewPageStoreActionController.endAction(_$actionInfo);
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
