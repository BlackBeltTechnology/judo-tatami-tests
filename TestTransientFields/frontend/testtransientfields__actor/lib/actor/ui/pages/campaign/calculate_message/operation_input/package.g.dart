// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.campaign.calculate_message.operation_input;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CampaignCalculateMessageOperationInputPageStore on _CampaignCalculateMessageOperationInputPageStore, Store {
  Computed<int> _$managerTableForRangeItemsRangeStartComputed;

  @override
  int get managerTableForRangeItemsRangeStart =>
      (_$managerTableForRangeItemsRangeStartComputed ??= Computed<int>(() => super.managerTableForRangeItemsRangeStart,
              name: '_CampaignCalculateMessageOperationInputPageStore.managerTableForRangeItemsRangeStart'))
          .value;
  Computed<int> _$managerTableForRangeItemsRangeEndComputed;

  @override
  int get managerTableForRangeItemsRangeEnd => (_$managerTableForRangeItemsRangeEndComputed ??= Computed<int>(() => super.managerTableForRangeItemsRangeEnd,
          name: '_CampaignCalculateMessageOperationInputPageStore.managerTableForRangeItemsRangeEnd'))
      .value;
  Computed<bool> _$nextButtonEnableForManagerRangeComputed;

  @override
  bool get nextButtonEnableForManagerRange => (_$nextButtonEnableForManagerRangeComputed ??=
          Computed<bool>(() => super.nextButtonEnableForManagerRange, name: '_CampaignCalculateMessageOperationInputPageStore.nextButtonEnableForManagerRange'))
      .value;
  Computed<bool> _$previousButtonEnableForManagerRangeComputed;

  @override
  bool get previousButtonEnableForManagerRange =>
      (_$previousButtonEnableForManagerRangeComputed ??= Computed<bool>(() => super.previousButtonEnableForManagerRange,
              name: '_CampaignCalculateMessageOperationInputPageStore.previousButtonEnableForManagerRange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.validationAttributeErrorMessageMap');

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

  final _$fundingQueryLimitAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.fundingQueryLimit');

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

  final _$managerQueryLimitAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.managerQueryLimit');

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
      Atom(name: '_CampaignCalculateMessageOperationInputPageStore.confirmationRequestManagerStoreRangeFuture');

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

  final _$managerSortColumnIndexRangeAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.managerSortColumnIndexRange');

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

  final _$managerSortColumnNameRangeAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.managerSortColumnNameRange');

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

  final _$managerSortAscRangeAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.managerSortAscRange');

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

  final _$managerStoreRangeListAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.managerStoreRangeList');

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

  final _$nextPageCounterForManagerRangeAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.nextPageCounterForManagerRange');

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

  final _$nextPageIsEmptyForManagerRangeAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.nextPageIsEmptyForManagerRange');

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

  final _$confirmationRequestManagerStoreFutureAtom = Atom(name: '_CampaignCalculateMessageOperationInputPageStore.confirmationRequestManagerStoreFuture');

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

  final _$getDefaultsAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.getDefaults');

  @override
  Future<ConfirmationRequestStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$getRangeForManagerAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.getRangeForManager');

  @override
  Future<List<ManagerStore>> getRangeForManager(ConfirmationRequestStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForManagerAsyncAction
        .run(() => super.getRangeForManager(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$createFundingAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.createFunding');

  @override
  Future<void> createFunding(ConfirmationRequestStore ownerStore, FundingStore targetStore) {
    return _$createFundingAsyncAction.run(() => super.createFunding(ownerStore, targetStore));
  }

  final _$deleteFundingFundingAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.deleteFundingFunding');

  @override
  Future<void> deleteFundingFunding(FundingStore targetStore, ConfirmationRequestStore ownerStore) {
    return _$deleteFundingFundingAsyncAction.run(() => super.deleteFundingFunding(targetStore, ownerStore));
  }

  final _$updateFundingFundingAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.updateFundingFunding');

  @override
  Future<FundingStore> updateFundingFunding(FundingStore targetStore, ConfirmationRequestStore ownerStore) {
    return _$updateFundingFundingAsyncAction.run(() => super.updateFundingFunding(targetStore, ownerStore));
  }

  final _$setManagerAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.setManager');

  @override
  Future<void> setManager(ConfirmationRequestStore ownerStore, ManagerStore selectedStore) {
    return _$setManagerAsyncAction.run(() => super.setManager(ownerStore, selectedStore));
  }

  final _$unsetManagerAsyncAction = AsyncAction('_CampaignCalculateMessageOperationInputPageStore.unsetManager');

  @override
  Future<void> unsetManager(ConfirmationRequestStore ownerStore) {
    return _$unsetManagerAsyncAction.run(() => super.unsetManager(ownerStore));
  }

  final _$_CampaignCalculateMessageOperationInputPageStoreActionController = ActionController(name: '_CampaignCalculateMessageOperationInputPageStore');

  @override
  void managerSetSortRange(ConfirmationRequestStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_CampaignCalculateMessageOperationInputPageStoreActionController.startAction(
        name: '_CampaignCalculateMessageOperationInputPageStore.managerSetSortRange');
    try {
      return super.managerSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_CampaignCalculateMessageOperationInputPageStoreActionController.endAction(_$actionInfo);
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

mixin _$CampaignCalculateMessageOperationInputManagerDialogStore on _CampaignCalculateMessageOperationInputManagerDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_CampaignCalculateMessageOperationInputManagerDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled => (_$searchButtonEnabledComputed ??=
          Computed<bool>(() => super.searchButtonEnabled, name: '_CampaignCalculateMessageOperationInputManagerDialogStore.searchButtonEnabled'))
      .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_CampaignCalculateMessageOperationInputManagerDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_CampaignCalculateMessageOperationInputManagerDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_CampaignCalculateMessageOperationInputManagerDialogStore.numberOfColumns');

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

  final _$numberOfColumnsAfterFilterHorizontalAtom =
      Atom(name: '_CampaignCalculateMessageOperationInputManagerDialogStore.numberOfColumnsAfterFilterHorizontal');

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

  final _$_CampaignCalculateMessageOperationInputManagerDialogStoreActionController =
      ActionController(name: '_CampaignCalculateMessageOperationInputManagerDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_CampaignCalculateMessageOperationInputManagerDialogStoreActionController.startAction(
        name: '_CampaignCalculateMessageOperationInputManagerDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_CampaignCalculateMessageOperationInputManagerDialogStoreActionController.endAction(_$actionInfo);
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
