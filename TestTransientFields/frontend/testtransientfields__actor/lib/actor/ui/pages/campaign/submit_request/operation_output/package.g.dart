// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.campaign.submit_request.operation_output;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CampaignSubmitRequestOperationOutputPageStore on _CampaignSubmitRequestOperationOutputPageStore, Store {
  Computed<int> _$managerTableForRangeItemsRangeStartComputed;

  @override
  int get managerTableForRangeItemsRangeStart =>
      (_$managerTableForRangeItemsRangeStartComputed ??= Computed<int>(() => super.managerTableForRangeItemsRangeStart,
              name: '_CampaignSubmitRequestOperationOutputPageStore.managerTableForRangeItemsRangeStart'))
          .value;
  Computed<int> _$managerTableForRangeItemsRangeEndComputed;

  @override
  int get managerTableForRangeItemsRangeEnd => (_$managerTableForRangeItemsRangeEndComputed ??= Computed<int>(() => super.managerTableForRangeItemsRangeEnd,
          name: '_CampaignSubmitRequestOperationOutputPageStore.managerTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForManagerRangeComputed;

  @override
  bool get nextButtonEnableForManagerRange => (_$nextButtonEnableForManagerRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForManagerRange, name: '_CampaignSubmitRequestOperationOutputPageStore.nextButtonEnableForManagerRange'))
      .value;
  Computed<bool> _$previousButtonEnableForManagerRangeComputed;

  @override
  bool get previousButtonEnableForManagerRange =>
      (_$previousButtonEnableForManagerRangeComputed ??= Computed<bool>(() => super.previousButtonEnableForManagerRange,
              name: '_CampaignSubmitRequestOperationOutputPageStore.previousButtonEnableForManagerRange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.targetStore');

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

  final _$outputStoreFutureAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.outputStoreFuture');

  @override
  ObservableFuture<dynamic> get outputStoreFuture {
    _$outputStoreFutureAtom.reportRead();
    return super.outputStoreFuture;
  }

  @override
  set outputStoreFuture(ObservableFuture<dynamic> value) {
    _$outputStoreFutureAtom.reportWrite(value, super.outputStoreFuture, () {
      super.outputStoreFuture = value;
    });
  }

  final _$fundingQueryLimitAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.fundingQueryLimit');

  @override
  int get fundingQueryLimit {
    _$fundingQueryLimitAtom.reportRead();
    return super.fundingQueryLimit;
  }

  @override
  set fundingQueryLimit(int value) {
    _$fundingQueryLimitAtom.reportWrite(value, super.fundingQueryLimit, () {
      super.fundingQueryLimit = value;
    });
  }

  final _$managerQueryLimitAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.managerQueryLimit');

  @override
  int get managerQueryLimit {
    _$managerQueryLimitAtom.reportRead();
    return super.managerQueryLimit;
  }

  @override
  set managerQueryLimit(int value) {
    _$managerQueryLimitAtom.reportWrite(value, super.managerQueryLimit, () {
      super.managerQueryLimit = value;
    });
  }

  final _$confirmationRequestManagerStoreRangeFutureAtom =
      Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.confirmationRequestManagerStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get confirmationRequestManagerStoreRangeFuture {
    _$confirmationRequestManagerStoreRangeFutureAtom.reportRead();
    return super.confirmationRequestManagerStoreRangeFuture;
  }

  @override
  set confirmationRequestManagerStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$confirmationRequestManagerStoreRangeFutureAtom.reportWrite(value, super.confirmationRequestManagerStoreRangeFuture, () {
      super.confirmationRequestManagerStoreRangeFuture = value;
    });
  }

  final _$managerSortColumnIndexRangeAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.managerSortColumnIndexRange');

  @override
  int get managerSortColumnIndexRange {
    _$managerSortColumnIndexRangeAtom.reportRead();
    return super.managerSortColumnIndexRange;
  }

  @override
  set managerSortColumnIndexRange(int value) {
    _$managerSortColumnIndexRangeAtom.reportWrite(value, super.managerSortColumnIndexRange, () {
      super.managerSortColumnIndexRange = value;
    });
  }

  final _$managerSortColumnNameRangeAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.managerSortColumnNameRange');

  @override
  String get managerSortColumnNameRange {
    _$managerSortColumnNameRangeAtom.reportRead();
    return super.managerSortColumnNameRange;
  }

  @override
  set managerSortColumnNameRange(String value) {
    _$managerSortColumnNameRangeAtom.reportWrite(value, super.managerSortColumnNameRange, () {
      super.managerSortColumnNameRange = value;
    });
  }

  final _$managerSortAscRangeAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.managerSortAscRange');

  @override
  bool get managerSortAscRange {
    _$managerSortAscRangeAtom.reportRead();
    return super.managerSortAscRange;
  }

  @override
  set managerSortAscRange(bool value) {
    _$managerSortAscRangeAtom.reportWrite(value, super.managerSortAscRange, () {
      super.managerSortAscRange = value;
    });
  }

  final _$managerStoreRangeListAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.managerStoreRangeList');

  @override
  List<ManagerStore> get managerStoreRangeList {
    _$managerStoreRangeListAtom.reportRead();
    return super.managerStoreRangeList;
  }

  @override
  set managerStoreRangeList(List<ManagerStore> value) {
    _$managerStoreRangeListAtom.reportWrite(value, super.managerStoreRangeList, () {
      super.managerStoreRangeList = value;
    });
  }

  final _$nextPageCounterForManagerRangeAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.nextPageCounterForManagerRange');

  @override
  int get nextPageCounterForManagerRange {
    _$nextPageCounterForManagerRangeAtom.reportRead();
    return super.nextPageCounterForManagerRange;
  }

  @override
  set nextPageCounterForManagerRange(int value) {
    _$nextPageCounterForManagerRangeAtom.reportWrite(value, super.nextPageCounterForManagerRange, () {
      super.nextPageCounterForManagerRange = value;
    });
  }

  final _$nextPageIsEmptyForManagerRangeAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.nextPageIsEmptyForManagerRange');

  @override
  bool get nextPageIsEmptyForManagerRange {
    _$nextPageIsEmptyForManagerRangeAtom.reportRead();
    return super.nextPageIsEmptyForManagerRange;
  }

  @override
  set nextPageIsEmptyForManagerRange(bool value) {
    _$nextPageIsEmptyForManagerRangeAtom.reportWrite(value, super.nextPageIsEmptyForManagerRange, () {
      super.nextPageIsEmptyForManagerRange = value;
    });
  }

  final _$confirmationRequestManagerStoreFutureAtom = Atom(name: '_CampaignSubmitRequestOperationOutputPageStore.confirmationRequestManagerStoreFuture');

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

  final _$getRangeForManagerAsyncAction = AsyncAction('_CampaignSubmitRequestOperationOutputPageStore.getRangeForManager');

  @override
  Future<List<ManagerStore>> getRangeForManager(ConfirmationRequestStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForManagerAsyncAction
        .run(() => super.getRangeForManager(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$deleteManagerManagerAsyncAction = AsyncAction('_CampaignSubmitRequestOperationOutputPageStore.deleteManagerManager');

  @override
  Future<void> deleteManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) {
    return _$deleteManagerManagerAsyncAction.run(() => super.deleteManagerManager(targetStore, ownerStore));
  }

  final _$updateManagerManagerAsyncAction = AsyncAction('_CampaignSubmitRequestOperationOutputPageStore.updateManagerManager');

  @override
  Future<ManagerStore> updateManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) {
    return _$updateManagerManagerAsyncAction.run(() => super.updateManagerManager(targetStore, ownerStore));
  }

  final _$_CampaignSubmitRequestOperationOutputPageStoreActionController = ActionController(name: '_CampaignSubmitRequestOperationOutputPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_CampaignSubmitRequestOperationOutputPageStoreActionController.startAction(
        name: '_CampaignSubmitRequestOperationOutputPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CampaignSubmitRequestOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void managerSetSortRange(ConfirmationRequestStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_CampaignSubmitRequestOperationOutputPageStoreActionController.startAction(
        name: '_CampaignSubmitRequestOperationOutputPageStore.managerSetSortRange');
    try {
      return super.managerSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_CampaignSubmitRequestOperationOutputPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
outputStoreFuture: ${outputStoreFuture},
fundingQueryLimit: ${fundingQueryLimit},
managerQueryLimit: ${managerQueryLimit},
confirmationRequestManagerStoreRangeFuture: ${confirmationRequestManagerStoreRangeFuture},
managerSortColumnIndexRange: ${managerSortColumnIndexRange},
managerSortColumnNameRange: ${managerSortColumnNameRange},
managerSortAscRange: ${managerSortAscRange},
managerStoreRangeList: ${managerStoreRangeList},
nextPageCounterForManagerRange: ${nextPageCounterForManagerRange},
nextPageIsEmptyForManagerRange: ${nextPageIsEmptyForManagerRange},
confirmationRequestManagerStoreFuture: ${confirmationRequestManagerStoreFuture},
managerTableForRangeItemsRangeStart: ${managerTableForRangeItemsRangeStart},
managerTableForRangeItemsRangeEnd: ${managerTableForRangeItemsRangeEnd},
nextButtonEnableForManagerRange: ${nextButtonEnableForManagerRange},
previousButtonEnableForManagerRange: ${previousButtonEnableForManagerRange}
    ''';
  }
}
