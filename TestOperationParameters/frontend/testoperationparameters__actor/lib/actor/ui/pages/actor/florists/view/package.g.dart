// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.florists.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorFloristsViewPageStore on _ActorFloristsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorFloristsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorFloristsViewPageStore.targetStore');

  @override
  FloristInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FloristInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshFloristInfoAsyncAction = AsyncAction('_ActorFloristsViewPageStore.refreshFloristInfo');

  @override
  Future<void> refreshFloristInfo(FloristInfoStore targetStore) {
    return _$refreshFloristInfoAsyncAction.run(() => super.refreshFloristInfo(targetStore));
  }

  final _$updateFloristInfoAsyncAction = AsyncAction('_ActorFloristsViewPageStore.updateFloristInfo');

  @override
  Future<void> updateFloristInfo(FloristInfoStore newTargetStore, FloristInfoStore oldTargetStore) {
    return _$updateFloristInfoAsyncAction.run(() => super.updateFloristInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteFloristInfoAsyncAction = AsyncAction('_ActorFloristsViewPageStore.deleteFloristInfo');

  @override
  Future<void> deleteFloristInfo(FloristInfoStore targetStore) {
    return _$deleteFloristInfoAsyncAction.run(() => super.deleteFloristInfo(targetStore));
  }

  final _$testOperationParametersFloristInfoCreateBouquetAsyncAction =
      AsyncAction('_ActorFloristsViewPageStore.testOperationParametersFloristInfoCreateBouquet');

  @override
  Future<BouquetStore> testOperationParametersFloristInfoCreateBouquet(FloristInfoStore ownerStore) {
    return _$testOperationParametersFloristInfoCreateBouquetAsyncAction.run(() => super.testOperationParametersFloristInfoCreateBouquet(ownerStore));
  }

  final _$testOperationParametersFloristInfoCreateBouquetPlanAsyncAction =
      AsyncAction('_ActorFloristsViewPageStore.testOperationParametersFloristInfoCreateBouquetPlan');

  @override
  Future<BouquetPlanStore> testOperationParametersFloristInfoCreateBouquetPlan(FloristInfoStore ownerStore) {
    return _$testOperationParametersFloristInfoCreateBouquetPlanAsyncAction.run(() => super.testOperationParametersFloristInfoCreateBouquetPlan(ownerStore));
  }

  final _$testOperationParametersFloristInfoDecorateGardenAsyncAction =
      AsyncAction('_ActorFloristsViewPageStore.testOperationParametersFloristInfoDecorateGarden');

  @override
  Future<FlowerGardenStore> testOperationParametersFloristInfoDecorateGarden(FloristInfoStore ownerStore) {
    return _$testOperationParametersFloristInfoDecorateGardenAsyncAction.run(() => super.testOperationParametersFloristInfoDecorateGarden(ownerStore));
  }

  final _$_ActorFloristsViewPageStoreActionController = ActionController(name: '_ActorFloristsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorFloristsViewPageStoreActionController.startAction(name: '_ActorFloristsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorFloristsViewPageStoreActionController.endAction(_$actionInfo);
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
