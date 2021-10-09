// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.gardeners.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorGardenersViewPageStore on _ActorGardenersViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_ActorGardenersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorGardenersViewPageStore.targetStore');

  @override
  GardenerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GardenerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$refreshGardenerInfoAsyncAction = AsyncAction('_ActorGardenersViewPageStore.refreshGardenerInfo');

  @override
  Future<void> refreshGardenerInfo(GardenerInfoStore targetStore) {
    return _$refreshGardenerInfoAsyncAction.run(() => super.refreshGardenerInfo(targetStore));
  }

  final _$updateGardenerInfoAsyncAction = AsyncAction('_ActorGardenersViewPageStore.updateGardenerInfo');

  @override
  Future<void> updateGardenerInfo(GardenerInfoStore newTargetStore, GardenerInfoStore oldTargetStore) {
    return _$updateGardenerInfoAsyncAction.run(() => super.updateGardenerInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteGardenerInfoAsyncAction = AsyncAction('_ActorGardenersViewPageStore.deleteGardenerInfo');

  @override
  Future<void> deleteGardenerInfo(GardenerInfoStore targetStore) {
    return _$deleteGardenerInfoAsyncAction.run(() => super.deleteGardenerInfo(targetStore));
  }

  final _$testOperationParametersGardenerInfoCreateGardenAsyncAction =
      AsyncAction('_ActorGardenersViewPageStore.testOperationParametersGardenerInfoCreateGarden');

  @override
  Future<void> testOperationParametersGardenerInfoCreateGarden(GardenPlanStore targetStore, GardenerInfoStore ownerStore) {
    return _$testOperationParametersGardenerInfoCreateGardenAsyncAction
        .run(() => super.testOperationParametersGardenerInfoCreateGarden(targetStore, ownerStore));
  }

  final _$testOperationParametersGardenerInfoGrowFlowersAsyncAction =
      AsyncAction('_ActorGardenersViewPageStore.testOperationParametersGardenerInfoGrowFlowers');

  @override
  Future<void> testOperationParametersGardenerInfoGrowFlowers(GardenInfoStore targetStore, GardenerInfoStore ownerStore) {
    return _$testOperationParametersGardenerInfoGrowFlowersAsyncAction.run(() => super.testOperationParametersGardenerInfoGrowFlowers(targetStore, ownerStore));
  }

  final _$testOperationParametersGardenerInfoMownTheLawnAsyncAction =
      AsyncAction('_ActorGardenersViewPageStore.testOperationParametersGardenerInfoMownTheLawn');

  @override
  Future<void> testOperationParametersGardenerInfoMownTheLawn(LawnStore targetStore, GardenerInfoStore ownerStore) {
    return _$testOperationParametersGardenerInfoMownTheLawnAsyncAction.run(() => super.testOperationParametersGardenerInfoMownTheLawn(targetStore, ownerStore));
  }

  final _$testOperationParametersGardenerInfoPickFlowersAsyncAction =
      AsyncAction('_ActorGardenersViewPageStore.testOperationParametersGardenerInfoPickFlowers');

  @override
  Future<BouquetStore> testOperationParametersGardenerInfoPickFlowers(GardenInfoStore targetStore, GardenerInfoStore ownerStore) {
    return _$testOperationParametersGardenerInfoPickFlowersAsyncAction.run(() => super.testOperationParametersGardenerInfoPickFlowers(targetStore, ownerStore));
  }

  final _$_ActorGardenersViewPageStoreActionController = ActionController(name: '_ActorGardenersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorGardenersViewPageStoreActionController.startAction(name: '_ActorGardenersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorGardenersViewPageStoreActionController.endAction(_$actionInfo);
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
