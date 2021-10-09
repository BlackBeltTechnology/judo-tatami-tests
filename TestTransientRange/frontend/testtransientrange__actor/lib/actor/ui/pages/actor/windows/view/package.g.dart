// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.windows.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorWindowsViewPageStore on _ActorWindowsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorWindowsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorWindowsViewPageStore.targetStore');

  @override
  WindowStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(WindowStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshWindowAsyncAction = AsyncAction('_ActorWindowsViewPageStore.refreshWindow');

  @override
  Future<void> refreshWindow(WindowStore targetStore) {
    return _$refreshWindowAsyncAction.run(() => super.refreshWindow(targetStore));
  }

  final _$updateWindowAsyncAction = AsyncAction('_ActorWindowsViewPageStore.updateWindow');

  @override
  Future<void> updateWindow(WindowStore newTargetStore, WindowStore oldTargetStore) {
    return _$updateWindowAsyncAction.run(() => super.updateWindow(newTargetStore, oldTargetStore));
  }

  final _$deleteWindowAsyncAction = AsyncAction('_ActorWindowsViewPageStore.deleteWindow');

  @override
  Future<void> deleteWindow(WindowStore targetStore) {
    return _$deleteWindowAsyncAction.run(() => super.deleteWindow(targetStore));
  }

  final _$testTransientRangeWindowDecorateAsyncAction = AsyncAction('_ActorWindowsViewPageStore.testTransientRangeWindowDecorate');

  @override
  Future<void> testTransientRangeWindowDecorate(WallShelfStore targetStore, WindowStore ownerStore) {
    return _$testTransientRangeWindowDecorateAsyncAction.run(() => super.testTransientRangeWindowDecorate(targetStore, ownerStore));
  }

  final _$testTransientRangeWindowInitAsyncAction = AsyncAction('_ActorWindowsViewPageStore.testTransientRangeWindowInit');

  @override
  Future<void> testTransientRangeWindowInit() {
    return _$testTransientRangeWindowInitAsyncAction.run(() => super.testTransientRangeWindowInit());
  }

  final _$_ActorWindowsViewPageStoreActionController = ActionController(name: '_ActorWindowsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorWindowsViewPageStoreActionController.startAction(name: '_ActorWindowsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorWindowsViewPageStoreActionController.endAction(_$actionInfo);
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
