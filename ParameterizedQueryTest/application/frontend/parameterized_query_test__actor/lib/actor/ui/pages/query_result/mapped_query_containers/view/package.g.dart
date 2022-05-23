// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.query_result.mapped_query_containers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$QueryResultMappedQueryContainersViewPageStore on _QueryResultMappedQueryContainersViewPageStore, Store {
  final _$targetStoreAtom = Atom(name: '_QueryResultMappedQueryContainersViewPageStore.targetStore');

  @override
  MappedQueryContainerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(MappedQueryContainerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshMappedQueryContainerAsyncAction = AsyncAction('_QueryResultMappedQueryContainersViewPageStore.refreshMappedQueryContainer');

  @override
  Future<void> refreshMappedQueryContainer(MappedQueryContainerStore targetStore) {
    return _$refreshMappedQueryContainerAsyncAction.run(() => super.refreshMappedQueryContainer(targetStore));
  }

  final _$downloadFileAsyncAction = AsyncAction('_QueryResultMappedQueryContainersViewPageStore.downloadFile');

  @override
  Future<void> downloadFile(String downloadToken) {
    return _$downloadFileAsyncAction.run(() => super.downloadFile(downloadToken));
  }

  final _$_QueryResultMappedQueryContainersViewPageStoreActionController = ActionController(name: '_QueryResultMappedQueryContainersViewPageStore');

  @override
  void initSortAggregatedLists(BuildContext context, QueryResultMappedQueryContainersViewConfig pageConfig) {
    final _$actionInfo = _$_QueryResultMappedQueryContainersViewPageStoreActionController.startAction(
        name: '_QueryResultMappedQueryContainersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists(context, pageConfig);
    } finally {
      _$_QueryResultMappedQueryContainersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
targetStore: ${targetStore}
    ''';
  }
}
