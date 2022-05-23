// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.testers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorTestersViewPageStore on _ActorTestersViewPageStore, Store {
  final _$targetStoreAtom = Atom(name: '_ActorTestersViewPageStore.targetStore');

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

  final _$refreshTesterAsyncAction = AsyncAction('_ActorTestersViewPageStore.refreshTester');

  @override
  Future<void> refreshTester(TesterStore targetStore) {
    return _$refreshTesterAsyncAction.run(() => super.refreshTester(targetStore));
  }

  final _$updateTesterAsyncAction = AsyncAction('_ActorTestersViewPageStore.updateTester');

  @override
  Future<void> updateTester(TesterStore newTargetStore, TesterStore oldTargetStore) {
    return _$updateTesterAsyncAction.run(() => super.updateTester(newTargetStore, oldTargetStore));
  }

  final _$deleteTesterAsyncAction = AsyncAction('_ActorTestersViewPageStore.deleteTester');

  @override
  Future<void> deleteTester(TesterStore targetStore) {
    return _$deleteTesterAsyncAction.run(() => super.deleteTester(targetStore));
  }

  final _$downloadFileAsyncAction = AsyncAction('_ActorTestersViewPageStore.downloadFile');

  @override
  Future<void> downloadFile(String downloadToken) {
    return _$downloadFileAsyncAction.run(() => super.downloadFile(downloadToken));
  }

  final _$parameterizedQueryTestTesterTestOpAsyncAction = AsyncAction('_ActorTestersViewPageStore.parameterizedQueryTestTesterTestOp');

  @override
  Future<QueryResultStore> parameterizedQueryTestTesterTestOp(TesterStore ownerStore) {
    return _$parameterizedQueryTestTesterTestOpAsyncAction.run(() => super.parameterizedQueryTestTesterTestOp(ownerStore));
  }

  final _$_ActorTestersViewPageStoreActionController = ActionController(name: '_ActorTestersViewPageStore');

  @override
  void initSortAggregatedLists(BuildContext context, ActorTestersViewConfig pageConfig) {
    final _$actionInfo = _$_ActorTestersViewPageStoreActionController.startAction(name: '_ActorTestersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists(context, pageConfig);
    } finally {
      _$_ActorTestersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
targetStore: ${targetStore}
    ''';
  }
}
