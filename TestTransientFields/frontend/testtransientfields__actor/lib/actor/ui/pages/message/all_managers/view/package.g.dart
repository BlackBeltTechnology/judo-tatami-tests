// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.message.all_managers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$MessageAllManagersViewPageStore on _MessageAllManagersViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_MessageAllManagersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_MessageAllManagersViewPageStore.targetStore');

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

  final _$refreshManagerAsyncAction = AsyncAction('_MessageAllManagersViewPageStore.refreshManager');

  @override
  Future<void> refreshManager(ManagerStore targetStore) {
    return _$refreshManagerAsyncAction.run(() => super.refreshManager(targetStore));
  }

  final _$updateManagerAsyncAction = AsyncAction('_MessageAllManagersViewPageStore.updateManager');

  @override
  Future<ManagerStore> updateManager(ManagerStore targetStore) {
    return _$updateManagerAsyncAction.run(() => super.updateManager(targetStore));
  }

  final _$deleteManagerAsyncAction = AsyncAction('_MessageAllManagersViewPageStore.deleteManager');

  @override
  Future<void> deleteManager(ManagerStore targetStore) {
    return _$deleteManagerAsyncAction.run(() => super.deleteManager(targetStore));
  }

  final _$_MessageAllManagersViewPageStoreActionController = ActionController(name: '_MessageAllManagersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_MessageAllManagersViewPageStoreActionController.startAction(name: '_MessageAllManagersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_MessageAllManagersViewPageStoreActionController.endAction(_$actionInfo);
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
