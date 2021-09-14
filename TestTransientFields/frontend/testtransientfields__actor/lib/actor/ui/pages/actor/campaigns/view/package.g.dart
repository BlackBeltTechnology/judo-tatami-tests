// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.campaigns.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorCampaignsViewPageStore on _ActorCampaignsViewPageStore, Store {
  Computed<int> _$confirmationRequestsTableItemsRangeStartComputed;

  @override
  int get confirmationRequestsTableItemsRangeStart => (_$confirmationRequestsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.confirmationRequestsTableItemsRangeStart, name: '_ActorCampaignsViewPageStore.confirmationRequestsTableItemsRangeStart'))
      .value;
  Computed<int> _$confirmationRequestsTableItemsRangeEndComputed;

  @override
  int get confirmationRequestsTableItemsRangeEnd => (_$confirmationRequestsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.confirmationRequestsTableItemsRangeEnd, name: '_ActorCampaignsViewPageStore.confirmationRequestsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$confirmationRequestsTablePreviousEnableComputed;

  @override
  bool get confirmationRequestsTablePreviousEnable => (_$confirmationRequestsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.confirmationRequestsTablePreviousEnable, name: '_ActorCampaignsViewPageStore.confirmationRequestsTablePreviousEnable'))
      .value;
  Computed<bool> _$confirmationRequestsTableNextEnableComputed;

  @override
  bool get confirmationRequestsTableNextEnable => (_$confirmationRequestsTableNextEnableComputed ??=
          Computed<bool>(() => super.confirmationRequestsTableNextEnable, name: '_ActorCampaignsViewPageStore.confirmationRequestsTableNextEnable'))
      .value;
  Computed<List<ConfirmationRequestStore>> _$confirmationRequestsTablePagingListComputed;

  @override
  List<ConfirmationRequestStore> get confirmationRequestsTablePagingList =>
      (_$confirmationRequestsTablePagingListComputed ??= Computed<List<ConfirmationRequestStore>>(() => super.confirmationRequestsTablePagingList,
              name: '_ActorCampaignsViewPageStore.confirmationRequestsTablePagingList'))
          .value;
  Computed<int> _$futureRequestsTableItemsRangeStartComputed;

  @override
  int get futureRequestsTableItemsRangeStart => (_$futureRequestsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.futureRequestsTableItemsRangeStart, name: '_ActorCampaignsViewPageStore.futureRequestsTableItemsRangeStart'))
      .value;
  Computed<int> _$futureRequestsTableItemsRangeEndComputed;

  @override
  int get futureRequestsTableItemsRangeEnd => (_$futureRequestsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.futureRequestsTableItemsRangeEnd, name: '_ActorCampaignsViewPageStore.futureRequestsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$futureRequestsTablePreviousEnableComputed;

  @override
  bool get futureRequestsTablePreviousEnable => (_$futureRequestsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.futureRequestsTablePreviousEnable, name: '_ActorCampaignsViewPageStore.futureRequestsTablePreviousEnable'))
      .value;
  Computed<bool> _$futureRequestsTableNextEnableComputed;

  @override
  bool get futureRequestsTableNextEnable => (_$futureRequestsTableNextEnableComputed ??=
          Computed<bool>(() => super.futureRequestsTableNextEnable, name: '_ActorCampaignsViewPageStore.futureRequestsTableNextEnable'))
      .value;
  Computed<List<ConfirmationRequestStore>> _$futureRequestsTablePagingListComputed;

  @override
  List<ConfirmationRequestStore> get futureRequestsTablePagingList =>
      (_$futureRequestsTablePagingListComputed ??= Computed<List<ConfirmationRequestStore>>(() => super.futureRequestsTablePagingList,
              name: '_ActorCampaignsViewPageStore.futureRequestsTablePagingList'))
          .value;
  Computed<int> _$messagesTableItemsRangeStartComputed;

  @override
  int get messagesTableItemsRangeStart => (_$messagesTableItemsRangeStartComputed ??=
          Computed<int>(() => super.messagesTableItemsRangeStart, name: '_ActorCampaignsViewPageStore.messagesTableItemsRangeStart'))
      .value;
  Computed<int> _$messagesTableItemsRangeEndComputed;

  @override
  int get messagesTableItemsRangeEnd => (_$messagesTableItemsRangeEndComputed ??=
          Computed<int>(() => super.messagesTableItemsRangeEnd, name: '_ActorCampaignsViewPageStore.messagesTableItemsRangeEnd'))
      .value;
  Computed<bool> _$messagesTablePreviousEnableComputed;

  @override
  bool get messagesTablePreviousEnable => (_$messagesTablePreviousEnableComputed ??=
          Computed<bool>(() => super.messagesTablePreviousEnable, name: '_ActorCampaignsViewPageStore.messagesTablePreviousEnable'))
      .value;
  Computed<bool> _$messagesTableNextEnableComputed;

  @override
  bool get messagesTableNextEnable =>
      (_$messagesTableNextEnableComputed ??= Computed<bool>(() => super.messagesTableNextEnable, name: '_ActorCampaignsViewPageStore.messagesTableNextEnable'))
          .value;
  Computed<List<MessageStore>> _$messagesTablePagingListComputed;

  @override
  List<MessageStore> get messagesTablePagingList => (_$messagesTablePagingListComputed ??=
          Computed<List<MessageStore>>(() => super.messagesTablePagingList, name: '_ActorCampaignsViewPageStore.messagesTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorCampaignsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorCampaignsViewPageStore.targetStore');

  @override
  CampaignStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(CampaignStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$confirmationRequestsQueryLimitAtom = Atom(name: '_ActorCampaignsViewPageStore.confirmationRequestsQueryLimit');

  @override
  int get confirmationRequestsQueryLimit {
    _$confirmationRequestsQueryLimitAtom.reportRead();
    return super.confirmationRequestsQueryLimit;
  }

  @override
  set confirmationRequestsQueryLimit(int value) {
    _$confirmationRequestsQueryLimitAtom.reportWrite(value, super.confirmationRequestsQueryLimit, () {
      super.confirmationRequestsQueryLimit = value;
    });
  }

  final _$confirmationRequestsTablePageNumberAtom = Atom(name: '_ActorCampaignsViewPageStore.confirmationRequestsTablePageNumber');

  @override
  int get confirmationRequestsTablePageNumber {
    _$confirmationRequestsTablePageNumberAtom.reportRead();
    return super.confirmationRequestsTablePageNumber;
  }

  @override
  set confirmationRequestsTablePageNumber(int value) {
    _$confirmationRequestsTablePageNumberAtom.reportWrite(value, super.confirmationRequestsTablePageNumber, () {
      super.confirmationRequestsTablePageNumber = value;
    });
  }

  final _$futureRequestsQueryLimitAtom = Atom(name: '_ActorCampaignsViewPageStore.futureRequestsQueryLimit');

  @override
  int get futureRequestsQueryLimit {
    _$futureRequestsQueryLimitAtom.reportRead();
    return super.futureRequestsQueryLimit;
  }

  @override
  set futureRequestsQueryLimit(int value) {
    _$futureRequestsQueryLimitAtom.reportWrite(value, super.futureRequestsQueryLimit, () {
      super.futureRequestsQueryLimit = value;
    });
  }

  final _$futureRequestsTablePageNumberAtom = Atom(name: '_ActorCampaignsViewPageStore.futureRequestsTablePageNumber');

  @override
  int get futureRequestsTablePageNumber {
    _$futureRequestsTablePageNumberAtom.reportRead();
    return super.futureRequestsTablePageNumber;
  }

  @override
  set futureRequestsTablePageNumber(int value) {
    _$futureRequestsTablePageNumberAtom.reportWrite(value, super.futureRequestsTablePageNumber, () {
      super.futureRequestsTablePageNumber = value;
    });
  }

  final _$messagesQueryLimitAtom = Atom(name: '_ActorCampaignsViewPageStore.messagesQueryLimit');

  @override
  int get messagesQueryLimit {
    _$messagesQueryLimitAtom.reportRead();
    return super.messagesQueryLimit;
  }

  @override
  set messagesQueryLimit(int value) {
    _$messagesQueryLimitAtom.reportWrite(value, super.messagesQueryLimit, () {
      super.messagesQueryLimit = value;
    });
  }

  final _$messagesTablePageNumberAtom = Atom(name: '_ActorCampaignsViewPageStore.messagesTablePageNumber');

  @override
  int get messagesTablePageNumber {
    _$messagesTablePageNumberAtom.reportRead();
    return super.messagesTablePageNumber;
  }

  @override
  set messagesTablePageNumber(int value) {
    _$messagesTablePageNumberAtom.reportWrite(value, super.messagesTablePageNumber, () {
      super.messagesTablePageNumber = value;
    });
  }

  final _$confirmationRequestsSortColumnIndexAtom = Atom(name: '_ActorCampaignsViewPageStore.confirmationRequestsSortColumnIndex');

  @override
  int get confirmationRequestsSortColumnIndex {
    _$confirmationRequestsSortColumnIndexAtom.reportRead();
    return super.confirmationRequestsSortColumnIndex;
  }

  @override
  set confirmationRequestsSortColumnIndex(int value) {
    _$confirmationRequestsSortColumnIndexAtom.reportWrite(value, super.confirmationRequestsSortColumnIndex, () {
      super.confirmationRequestsSortColumnIndex = value;
    });
  }

  final _$confirmationRequestsSortColumnNameAtom = Atom(name: '_ActorCampaignsViewPageStore.confirmationRequestsSortColumnName');

  @override
  String get confirmationRequestsSortColumnName {
    _$confirmationRequestsSortColumnNameAtom.reportRead();
    return super.confirmationRequestsSortColumnName;
  }

  @override
  set confirmationRequestsSortColumnName(String value) {
    _$confirmationRequestsSortColumnNameAtom.reportWrite(value, super.confirmationRequestsSortColumnName, () {
      super.confirmationRequestsSortColumnName = value;
    });
  }

  final _$confirmationRequestsSortAscAtom = Atom(name: '_ActorCampaignsViewPageStore.confirmationRequestsSortAsc');

  @override
  bool get confirmationRequestsSortAsc {
    _$confirmationRequestsSortAscAtom.reportRead();
    return super.confirmationRequestsSortAsc;
  }

  @override
  set confirmationRequestsSortAsc(bool value) {
    _$confirmationRequestsSortAscAtom.reportWrite(value, super.confirmationRequestsSortAsc, () {
      super.confirmationRequestsSortAsc = value;
    });
  }

  final _$confirmationRequestsSortCompareAtom = Atom(name: '_ActorCampaignsViewPageStore.confirmationRequestsSortCompare');

  @override
  Comparator<dynamic> get confirmationRequestsSortCompare {
    _$confirmationRequestsSortCompareAtom.reportRead();
    return super.confirmationRequestsSortCompare;
  }

  @override
  set confirmationRequestsSortCompare(Comparator<dynamic> value) {
    _$confirmationRequestsSortCompareAtom.reportWrite(value, super.confirmationRequestsSortCompare, () {
      super.confirmationRequestsSortCompare = value;
    });
  }

  final _$futureRequestsSortColumnIndexAtom = Atom(name: '_ActorCampaignsViewPageStore.futureRequestsSortColumnIndex');

  @override
  int get futureRequestsSortColumnIndex {
    _$futureRequestsSortColumnIndexAtom.reportRead();
    return super.futureRequestsSortColumnIndex;
  }

  @override
  set futureRequestsSortColumnIndex(int value) {
    _$futureRequestsSortColumnIndexAtom.reportWrite(value, super.futureRequestsSortColumnIndex, () {
      super.futureRequestsSortColumnIndex = value;
    });
  }

  final _$futureRequestsSortColumnNameAtom = Atom(name: '_ActorCampaignsViewPageStore.futureRequestsSortColumnName');

  @override
  String get futureRequestsSortColumnName {
    _$futureRequestsSortColumnNameAtom.reportRead();
    return super.futureRequestsSortColumnName;
  }

  @override
  set futureRequestsSortColumnName(String value) {
    _$futureRequestsSortColumnNameAtom.reportWrite(value, super.futureRequestsSortColumnName, () {
      super.futureRequestsSortColumnName = value;
    });
  }

  final _$futureRequestsSortAscAtom = Atom(name: '_ActorCampaignsViewPageStore.futureRequestsSortAsc');

  @override
  bool get futureRequestsSortAsc {
    _$futureRequestsSortAscAtom.reportRead();
    return super.futureRequestsSortAsc;
  }

  @override
  set futureRequestsSortAsc(bool value) {
    _$futureRequestsSortAscAtom.reportWrite(value, super.futureRequestsSortAsc, () {
      super.futureRequestsSortAsc = value;
    });
  }

  final _$futureRequestsSortCompareAtom = Atom(name: '_ActorCampaignsViewPageStore.futureRequestsSortCompare');

  @override
  Comparator<dynamic> get futureRequestsSortCompare {
    _$futureRequestsSortCompareAtom.reportRead();
    return super.futureRequestsSortCompare;
  }

  @override
  set futureRequestsSortCompare(Comparator<dynamic> value) {
    _$futureRequestsSortCompareAtom.reportWrite(value, super.futureRequestsSortCompare, () {
      super.futureRequestsSortCompare = value;
    });
  }

  final _$campaignFutureRequestsStoreFutureAtom = Atom(name: '_ActorCampaignsViewPageStore.campaignFutureRequestsStoreFuture');

  @override
  ObservableFuture<dynamic> get campaignFutureRequestsStoreFuture {
    _$campaignFutureRequestsStoreFutureAtom.reportRead();
    return super.campaignFutureRequestsStoreFuture;
  }

  @override
  set campaignFutureRequestsStoreFuture(ObservableFuture<dynamic> value) {
    _$campaignFutureRequestsStoreFutureAtom.reportWrite(value, super.campaignFutureRequestsStoreFuture, () {
      super.campaignFutureRequestsStoreFuture = value;
    });
  }

  final _$messagesSortColumnIndexAtom = Atom(name: '_ActorCampaignsViewPageStore.messagesSortColumnIndex');

  @override
  int get messagesSortColumnIndex {
    _$messagesSortColumnIndexAtom.reportRead();
    return super.messagesSortColumnIndex;
  }

  @override
  set messagesSortColumnIndex(int value) {
    _$messagesSortColumnIndexAtom.reportWrite(value, super.messagesSortColumnIndex, () {
      super.messagesSortColumnIndex = value;
    });
  }

  final _$messagesSortColumnNameAtom = Atom(name: '_ActorCampaignsViewPageStore.messagesSortColumnName');

  @override
  String get messagesSortColumnName {
    _$messagesSortColumnNameAtom.reportRead();
    return super.messagesSortColumnName;
  }

  @override
  set messagesSortColumnName(String value) {
    _$messagesSortColumnNameAtom.reportWrite(value, super.messagesSortColumnName, () {
      super.messagesSortColumnName = value;
    });
  }

  final _$messagesSortAscAtom = Atom(name: '_ActorCampaignsViewPageStore.messagesSortAsc');

  @override
  bool get messagesSortAsc {
    _$messagesSortAscAtom.reportRead();
    return super.messagesSortAsc;
  }

  @override
  set messagesSortAsc(bool value) {
    _$messagesSortAscAtom.reportWrite(value, super.messagesSortAsc, () {
      super.messagesSortAsc = value;
    });
  }

  final _$messagesSortCompareAtom = Atom(name: '_ActorCampaignsViewPageStore.messagesSortCompare');

  @override
  Comparator<dynamic> get messagesSortCompare {
    _$messagesSortCompareAtom.reportRead();
    return super.messagesSortCompare;
  }

  @override
  set messagesSortCompare(Comparator<dynamic> value) {
    _$messagesSortCompareAtom.reportWrite(value, super.messagesSortCompare, () {
      super.messagesSortCompare = value;
    });
  }

  final _$refreshCampaignAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.refreshCampaign');

  @override
  Future<void> refreshCampaign(CampaignStore targetStore) {
    return _$refreshCampaignAsyncAction.run(() => super.refreshCampaign(targetStore));
  }

  final _$updateCampaignAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.updateCampaign');

  @override
  Future<CampaignStore> updateCampaign(CampaignStore targetStore) {
    return _$updateCampaignAsyncAction.run(() => super.updateCampaign(targetStore));
  }

  final _$deleteCampaignAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.deleteCampaign');

  @override
  Future<void> deleteCampaign(CampaignStore targetStore) {
    return _$deleteCampaignAsyncAction.run(() => super.deleteCampaign(targetStore));
  }

  final _$deleteFutureRequestsConfirmationRequestAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.deleteFutureRequestsConfirmationRequest');

  @override
  Future<void> deleteFutureRequestsConfirmationRequest(ConfirmationRequestStore targetStore, CampaignStore ownerStore) {
    return _$deleteFutureRequestsConfirmationRequestAsyncAction.run(() => super.deleteFutureRequestsConfirmationRequest(targetStore, ownerStore));
  }

  final _$updateFutureRequestsConfirmationRequestAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.updateFutureRequestsConfirmationRequest');

  @override
  Future<ConfirmationRequestStore> updateFutureRequestsConfirmationRequest(ConfirmationRequestStore targetStore, CampaignStore ownerStore) {
    return _$updateFutureRequestsConfirmationRequestAsyncAction.run(() => super.updateFutureRequestsConfirmationRequest(targetStore, ownerStore));
  }

  final _$testTransientFieldsCampaignCalculateMessageAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.testTransientFieldsCampaignCalculateMessage');

  @override
  Future<MessageStore> testTransientFieldsCampaignCalculateMessage(ConfirmationRequestStore targetStore, CampaignStore ownerStore) {
    return _$testTransientFieldsCampaignCalculateMessageAsyncAction.run(() => super.testTransientFieldsCampaignCalculateMessage(targetStore, ownerStore));
  }

  final _$testTransientFieldsCampaignSubmitRequestAsyncAction = AsyncAction('_ActorCampaignsViewPageStore.testTransientFieldsCampaignSubmitRequest');

  @override
  Future<ConfirmationRequestStore> testTransientFieldsCampaignSubmitRequest(MessageStore targetStore, CampaignStore ownerStore) {
    return _$testTransientFieldsCampaignSubmitRequestAsyncAction.run(() => super.testTransientFieldsCampaignSubmitRequest(targetStore, ownerStore));
  }

  final _$_ActorCampaignsViewPageStoreActionController = ActionController(name: '_ActorCampaignsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void confirmationRequestsTableNextPage() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.confirmationRequestsTableNextPage');
    try {
      return super.confirmationRequestsTableNextPage();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void confirmationRequestsTablePreviousPage() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.confirmationRequestsTablePreviousPage');
    try {
      return super.confirmationRequestsTablePreviousPage();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void futureRequestsTableNextPage() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.futureRequestsTableNextPage');
    try {
      return super.futureRequestsTableNextPage();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void futureRequestsTablePreviousPage() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.futureRequestsTablePreviousPage');
    try {
      return super.futureRequestsTablePreviousPage();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void messagesTableNextPage() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.messagesTableNextPage');
    try {
      return super.messagesTableNextPage();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void messagesTablePreviousPage() {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.messagesTablePreviousPage');
    try {
      return super.messagesTablePreviousPage();
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void confirmationRequestsSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CampaignStore store) {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.confirmationRequestsSetSort');
    try {
      return super.confirmationRequestsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void futureRequestsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CampaignStore store) {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.futureRequestsSetSort');
    try {
      return super.futureRequestsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void messagesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, CampaignStore store) {
    final _$actionInfo = _$_ActorCampaignsViewPageStoreActionController.startAction(name: '_ActorCampaignsViewPageStore.messagesSetSort');
    try {
      return super.messagesSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorCampaignsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
confirmationRequestsQueryLimit: ${confirmationRequestsQueryLimit},
confirmationRequestsTablePageNumber: ${confirmationRequestsTablePageNumber},
futureRequestsQueryLimit: ${futureRequestsQueryLimit},
futureRequestsTablePageNumber: ${futureRequestsTablePageNumber},
messagesQueryLimit: ${messagesQueryLimit},
messagesTablePageNumber: ${messagesTablePageNumber},
confirmationRequestsSortColumnIndex: ${confirmationRequestsSortColumnIndex},
confirmationRequestsSortColumnName: ${confirmationRequestsSortColumnName},
confirmationRequestsSortAsc: ${confirmationRequestsSortAsc},
confirmationRequestsSortCompare: ${confirmationRequestsSortCompare},
futureRequestsSortColumnIndex: ${futureRequestsSortColumnIndex},
futureRequestsSortColumnName: ${futureRequestsSortColumnName},
futureRequestsSortAsc: ${futureRequestsSortAsc},
futureRequestsSortCompare: ${futureRequestsSortCompare},
campaignFutureRequestsStoreFuture: ${campaignFutureRequestsStoreFuture},
messagesSortColumnIndex: ${messagesSortColumnIndex},
messagesSortColumnName: ${messagesSortColumnName},
messagesSortAsc: ${messagesSortAsc},
messagesSortCompare: ${messagesSortCompare},
confirmationRequestsTableItemsRangeStart: ${confirmationRequestsTableItemsRangeStart},
confirmationRequestsTableItemsRangeEnd: ${confirmationRequestsTableItemsRangeEnd},
confirmationRequestsTablePreviousEnable: ${confirmationRequestsTablePreviousEnable},
confirmationRequestsTableNextEnable: ${confirmationRequestsTableNextEnable},
confirmationRequestsTablePagingList: ${confirmationRequestsTablePagingList},
futureRequestsTableItemsRangeStart: ${futureRequestsTableItemsRangeStart},
futureRequestsTableItemsRangeEnd: ${futureRequestsTableItemsRangeEnd},
futureRequestsTablePreviousEnable: ${futureRequestsTablePreviousEnable},
futureRequestsTableNextEnable: ${futureRequestsTableNextEnable},
futureRequestsTablePagingList: ${futureRequestsTablePagingList},
messagesTableItemsRangeStart: ${messagesTableItemsRangeStart},
messagesTableItemsRangeEnd: ${messagesTableItemsRangeEnd},
messagesTablePreviousEnable: ${messagesTablePreviousEnable},
messagesTableNextEnable: ${messagesTableNextEnable},
messagesTablePagingList: ${messagesTablePagingList}
    ''';
  }
}
