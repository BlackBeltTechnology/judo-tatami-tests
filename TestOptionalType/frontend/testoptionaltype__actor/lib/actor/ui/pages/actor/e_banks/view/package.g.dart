// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.e_banks.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorEBanksViewPageStore on _ActorEBanksViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorEBanksViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorEBanksViewPageStore.targetStore');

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

  final _$refreshBankAsyncAction = AsyncAction('_ActorEBanksViewPageStore.refreshBank');

  @override
  Future<void> refreshBank(BankStore targetStore) {
    return _$refreshBankAsyncAction.run(() => super.refreshBank(targetStore));
  }

  final _$updateBankAsyncAction = AsyncAction('_ActorEBanksViewPageStore.updateBank');

  @override
  Future<void> updateBank(BankStore newTargetStore, BankStore oldTargetStore) {
    return _$updateBankAsyncAction.run(() => super.updateBank(newTargetStore, oldTargetStore));
  }

  final _$deleteBankAsyncAction = AsyncAction('_ActorEBanksViewPageStore.deleteBank');

  @override
  Future<void> deleteBank(BankStore targetStore) {
    return _$deleteBankAsyncAction.run(() => super.deleteBank(targetStore));
  }

  final _$_ActorEBanksViewPageStoreActionController = ActionController(name: '_ActorEBanksViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorEBanksViewPageStoreActionController.startAction(name: '_ActorEBanksViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorEBanksViewPageStoreActionController.endAction(_$actionInfo);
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
