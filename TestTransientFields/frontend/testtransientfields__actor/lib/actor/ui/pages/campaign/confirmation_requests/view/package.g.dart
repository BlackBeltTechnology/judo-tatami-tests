// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.campaign.confirmation_requests.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CampaignConfirmationRequestsViewPageStore on _CampaignConfirmationRequestsViewPageStore, Store {
  final _$errorMessageAtom = Atom(name: '_CampaignConfirmationRequestsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CampaignConfirmationRequestsViewPageStore.targetStore');

  @override
  ConfirmationRequestStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(ConfirmationRequestStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$confirmationRequestManagerStoreFutureAtom = Atom(name: '_CampaignConfirmationRequestsViewPageStore.confirmationRequestManagerStoreFuture');

  @override
  ObservableFuture<dynamic> get confirmationRequestManagerStoreFuture {
    _$confirmationRequestManagerStoreFutureAtom.reportRead();
    return super.confirmationRequestManagerStoreFuture;
  }

  @override
  set confirmationRequestManagerStoreFuture(ObservableFuture<dynamic> value) {
    _$confirmationRequestManagerStoreFutureAtom.reportWrite(value, super.confirmationRequestManagerStoreFuture, () {
      super.confirmationRequestManagerStoreFuture = value;
    });
  }

  final _$refreshConfirmationRequestAsyncAction = AsyncAction('_CampaignConfirmationRequestsViewPageStore.refreshConfirmationRequest');

  @override
  Future<void> refreshConfirmationRequest(ConfirmationRequestStore targetStore) {
    return _$refreshConfirmationRequestAsyncAction.run(() => super.refreshConfirmationRequest(targetStore));
  }

  final _$createManagerAsyncAction = AsyncAction('_CampaignConfirmationRequestsViewPageStore.createManager');

  @override
  Future<void> createManager(ConfirmationRequestStore ownerStore, ManagerStore targetStore) {
    return _$createManagerAsyncAction.run(() => super.createManager(ownerStore, targetStore));
  }

  final _$deleteManagerManagerAsyncAction = AsyncAction('_CampaignConfirmationRequestsViewPageStore.deleteManagerManager');

  @override
  Future<void> deleteManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) {
    return _$deleteManagerManagerAsyncAction.run(() => super.deleteManagerManager(targetStore, ownerStore));
  }

  final _$updateManagerManagerAsyncAction = AsyncAction('_CampaignConfirmationRequestsViewPageStore.updateManagerManager');

  @override
  Future<ManagerStore> updateManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) {
    return _$updateManagerManagerAsyncAction.run(() => super.updateManagerManager(targetStore, ownerStore));
  }

  final _$_CampaignConfirmationRequestsViewPageStoreActionController = ActionController(name: '_CampaignConfirmationRequestsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_CampaignConfirmationRequestsViewPageStoreActionController.startAction(name: '_CampaignConfirmationRequestsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CampaignConfirmationRequestsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
confirmationRequestManagerStoreFuture: ${confirmationRequestManagerStoreFuture}
    ''';
  }
}
