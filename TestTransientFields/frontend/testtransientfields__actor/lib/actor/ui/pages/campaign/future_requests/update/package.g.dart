// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.campaign.future_requests.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CampaignFutureRequestsUpdatePageStore on _CampaignFutureRequestsUpdatePageStore, Store {
  Computed<int> _$managerTableForRangeItemsRangeStartComputed;

  @override
  int get managerTableForRangeItemsRangeStart => (_$managerTableForRangeItemsRangeStartComputed ??=
          Computed<int>(() => super.managerTableForRangeItemsRangeStart, name: '_CampaignFutureRequestsUpdatePageStore.managerTableForRangeItemsRangeStart'))
      .value;
  Computed<int> _$managerTableForRangeItemsRangeEndComputed;

  @override
  int get managerTableForRangeItemsRangeEnd => (_$managerTableForRangeItemsRangeEndComputed ??=
          Computed<int>(() => super.managerTableForRangeItemsRangeEnd, name: '_CampaignFutureRequestsUpdatePageStore.managerTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForManagerRangeComputed;

  @override
  bool get nextButtonEnableForManagerRange => (_$nextButtonEnableForManagerRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForManagerRange, name: '_CampaignFutureRequestsUpdatePageStore.nextButtonEnableForManagerRange'))
      .value;
  Computed<bool> _$previousButtonEnableForManagerRangeComputed;

  @override
  bool get previousButtonEnableForManagerRange => (_$previousButtonEnableForManagerRangeComputed ??=
          Computed<bool>(() => super.previousButtonEnableForManagerRange, name: '_CampaignFutureRequestsUpdatePageStore.previousButtonEnableForManagerRange'))
      .value;

  final _$errorMessageAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.validationAttributeErrorMessageMap');

  @override
  ObservableMap<String, ErrorMessage> get validationAttributeErrorMessageMap {
    _$validationAttributeErrorMessageMapAtom.reportRead();
    return super.validationAttributeErrorMessageMap;
  }

  @override
  set validationAttributeErrorMessageMap(ObservableMap<String, ErrorMessage> value) {
    _$validationAttributeErrorMessageMapAtom.reportWrite(value, super.validationAttributeErrorMessageMap, () {
      super.validationAttributeErrorMessageMap = value;
    });
  }

  final _$fundingQueryLimitAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.fundingQueryLimit');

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

  final _$managerQueryLimitAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.managerQueryLimit');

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

  final _$confirmationRequestManagerStoreRangeFutureAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.confirmationRequestManagerStoreRangeFuture');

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

  final _$managerSortColumnIndexRangeAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.managerSortColumnIndexRange');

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

  final _$managerSortColumnNameRangeAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.managerSortColumnNameRange');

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

  final _$managerSortAscRangeAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.managerSortAscRange');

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

  final _$managerStoreRangeListAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.managerStoreRangeList');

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

  final _$nextPageCounterForManagerRangeAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.nextPageCounterForManagerRange');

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

  final _$nextPageIsEmptyForManagerRangeAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.nextPageIsEmptyForManagerRange');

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

  final _$confirmationRequestManagerStoreFutureAtom = Atom(name: '_CampaignFutureRequestsUpdatePageStore.confirmationRequestManagerStoreFuture');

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

  final _$refreshConfirmationRequestAsyncAction = AsyncAction('_CampaignFutureRequestsUpdatePageStore.refreshConfirmationRequest');

  @override
  Future<void> refreshConfirmationRequest(ConfirmationRequestStore targetStore) {
    return _$refreshConfirmationRequestAsyncAction.run(() => super.refreshConfirmationRequest(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_CampaignFutureRequestsUpdatePageStore.validate');

  @override
  Future<ConfirmationRequestStore> validate(ConfirmationRequestStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$getRangeForManagerAsyncAction = AsyncAction('_CampaignFutureRequestsUpdatePageStore.getRangeForManager');

  @override
  Future<List<ManagerStore>> getRangeForManager(ConfirmationRequestStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForManagerAsyncAction
        .run(() => super.getRangeForManager(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setManagerAsyncAction = AsyncAction('_CampaignFutureRequestsUpdatePageStore.setManager');

  @override
  Future<void> setManager(ConfirmationRequestStore ownerStore, ManagerStore selectedStore) {
    return _$setManagerAsyncAction.run(() => super.setManager(ownerStore, selectedStore));
  }

  final _$unsetManagerAsyncAction = AsyncAction('_CampaignFutureRequestsUpdatePageStore.unsetManager');

  @override
  Future<void> unsetManager(ConfirmationRequestStore ownerStore) {
    return _$unsetManagerAsyncAction.run(() => super.unsetManager(ownerStore));
  }

  final _$_CampaignFutureRequestsUpdatePageStoreActionController = ActionController(name: '_CampaignFutureRequestsUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo =
        _$_CampaignFutureRequestsUpdatePageStoreActionController.startAction(name: '_CampaignFutureRequestsUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CampaignFutureRequestsUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void managerSetSortRange(ConfirmationRequestStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo =
        _$_CampaignFutureRequestsUpdatePageStoreActionController.startAction(name: '_CampaignFutureRequestsUpdatePageStore.managerSetSortRange');
    try {
      return super.managerSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_CampaignFutureRequestsUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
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

mixin _$CampaignFutureRequestsUpdateManagerDialogStore on _CampaignFutureRequestsUpdateManagerDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_CampaignFutureRequestsUpdateManagerDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled => (_$searchButtonEnabledComputed ??=
          Computed<bool>(() => super.searchButtonEnabled, name: '_CampaignFutureRequestsUpdateManagerDialogStore.searchButtonEnabled'))
      .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_CampaignFutureRequestsUpdateManagerDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_CampaignFutureRequestsUpdateManagerDialogStore.availableFilterList');

  @override
  ObservableList<FilterStore> get availableFilterList {
    _$availableFilterListAtom.reportRead();
    return super.availableFilterList;
  }

  @override
  set availableFilterList(ObservableList<FilterStore> value) {
    _$availableFilterListAtom.reportWrite(value, super.availableFilterList, () {
      super.availableFilterList = value;
    });
  }

  final _$numberOfColumnsAtom = Atom(name: '_CampaignFutureRequestsUpdateManagerDialogStore.numberOfColumns');

  @override
  int get numberOfColumns {
    _$numberOfColumnsAtom.reportRead();
    return super.numberOfColumns;
  }

  @override
  set numberOfColumns(int value) {
    _$numberOfColumnsAtom.reportWrite(value, super.numberOfColumns, () {
      super.numberOfColumns = value;
    });
  }

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_CampaignFutureRequestsUpdateManagerDialogStore.numberOfColumnsAfterFilterHorizontal');

  @override
  int get numberOfColumnsAfterFilterHorizontal {
    _$numberOfColumnsAfterFilterHorizontalAtom.reportRead();
    return super.numberOfColumnsAfterFilterHorizontal;
  }

  @override
  set numberOfColumnsAfterFilterHorizontal(int value) {
    _$numberOfColumnsAfterFilterHorizontalAtom.reportWrite(value, super.numberOfColumnsAfterFilterHorizontal, () {
      super.numberOfColumnsAfterFilterHorizontal = value;
    });
  }

  final _$_CampaignFutureRequestsUpdateManagerDialogStoreActionController = ActionController(name: '_CampaignFutureRequestsUpdateManagerDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_CampaignFutureRequestsUpdateManagerDialogStoreActionController.startAction(name: '_CampaignFutureRequestsUpdateManagerDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_CampaignFutureRequestsUpdateManagerDialogStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
availableFilterList: ${availableFilterList},
numberOfColumns: ${numberOfColumns},
numberOfColumnsAfterFilterHorizontal: ${numberOfColumnsAfterFilterHorizontal},
getInputWidgetsHeight: ${getInputWidgetsHeight},
searchButtonEnabled: ${searchButtonEnabled},
filterWidgetsColumnHeight: ${filterWidgetsColumnHeight}
    ''';
  }
}
