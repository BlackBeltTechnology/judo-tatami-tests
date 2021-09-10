// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.confirmation_request.manager.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ConfirmationRequestManagerViewPageStore on _ConfirmationRequestManagerViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ConfirmationRequestManagerViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ConfirmationRequestManagerViewPageStore.targetStore');

  @override
  ManagerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(ManagerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshManagerAsyncAction = AsyncAction('_ConfirmationRequestManagerViewPageStore.refreshManager');

  @override
  Future<void> refreshManager(ManagerStore targetStore) {
    return _$refreshManagerAsyncAction.run(() => super.refreshManager(targetStore));
  }

  final _$updateManagerAsyncAction = AsyncAction('_ConfirmationRequestManagerViewPageStore.updateManager');

  @override
  Future<ManagerStore> updateManager(ManagerStore targetStore) {
    return _$updateManagerAsyncAction.run(() => super.updateManager(targetStore));
  }

  final _$deleteManagerAsyncAction = AsyncAction('_ConfirmationRequestManagerViewPageStore.deleteManager');

  @override
  Future<void> deleteManager(ManagerStore targetStore) {
    return _$deleteManagerAsyncAction.run(() => super.deleteManager(targetStore));
  }

  final _$_ConfirmationRequestManagerViewPageStoreActionController = ActionController(name: '_ConfirmationRequestManagerViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_ConfirmationRequestManagerViewPageStoreActionController.startAction(name: '_ConfirmationRequestManagerViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ConfirmationRequestManagerViewPageStoreActionController.endAction(_$actionInfo);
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
