// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.testers.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorTestersUpdatePageStore on _ActorTestersUpdatePageStore, Store {
  final _$targetStoreAtom = Atom(name: '_ActorTestersUpdatePageStore.targetStore');

  @override
  TesterStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TesterStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshTesterAsyncAction = AsyncAction('_ActorTestersUpdatePageStore.refreshTester');

  @override
  Future<void> refreshTester(TesterStore targetStore) {
    return _$refreshTesterAsyncAction.run(() => super.refreshTester(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_ActorTestersUpdatePageStore.validate');

  @override
  Future<TesterStore> validate(TesterStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$uploadFileAsyncAction = AsyncAction('_ActorTestersUpdatePageStore.uploadFile');

  @override
  Future<String> uploadFile(String attributePath, PlatformFile file) {
    return _$uploadFileAsyncAction.run(() => super.uploadFile(attributePath, file));
  }

  final _$downloadFileAsyncAction = AsyncAction('_ActorTestersUpdatePageStore.downloadFile');

  @override
  Future<void> downloadFile(String downloadToken) {
    return _$downloadFileAsyncAction.run(() => super.downloadFile(downloadToken));
  }

  final _$_ActorTestersUpdatePageStoreActionController = ActionController(name: '_ActorTestersUpdatePageStore');

  @override
  void initSortAggregatedLists(BuildContext context, ActorTestersUpdateConfig pageConfig) {
    final _$actionInfo = _$_ActorTestersUpdatePageStoreActionController.startAction(name: '_ActorTestersUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists(context, pageConfig);
    } finally {
      _$_ActorTestersUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
targetStore: ${targetStore}
    ''';
  }
}
