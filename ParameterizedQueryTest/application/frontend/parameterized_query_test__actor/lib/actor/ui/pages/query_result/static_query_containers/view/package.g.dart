// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.query_result.static_query_containers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$QueryResultStaticQueryContainersViewPageStore on _QueryResultStaticQueryContainersViewPageStore, Store {
  final _$targetStoreAtom = Atom(name: '_QueryResultStaticQueryContainersViewPageStore.targetStore');

  @override
  QueryContainerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(QueryContainerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshQueryContainerAsyncAction = AsyncAction('_QueryResultStaticQueryContainersViewPageStore.refreshQueryContainer');

  @override
  Future<void> refreshQueryContainer(QueryContainerStore targetStore) {
    return _$refreshQueryContainerAsyncAction.run(() => super.refreshQueryContainer(targetStore));
  }

  final _$downloadFileAsyncAction = AsyncAction('_QueryResultStaticQueryContainersViewPageStore.downloadFile');

  @override
  Future<void> downloadFile(String downloadToken) {
    return _$downloadFileAsyncAction.run(() => super.downloadFile(downloadToken));
  }

  final _$_QueryResultStaticQueryContainersViewPageStoreActionController = ActionController(name: '_QueryResultStaticQueryContainersViewPageStore');

  @override
  void initSortAggregatedLists(BuildContext context, QueryResultStaticQueryContainersViewConfig pageConfig) {
    final _$actionInfo = _$_QueryResultStaticQueryContainersViewPageStoreActionController.startAction(
        name: '_QueryResultStaticQueryContainersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists(context, pageConfig);
    } finally {
      _$_QueryResultStaticQueryContainersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
targetStore: ${targetStore}
    ''';
  }
}
