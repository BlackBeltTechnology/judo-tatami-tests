// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.campaign.messages.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CampaignMessagesViewPageStore on _CampaignMessagesViewPageStore, Store {
  Computed<int> _$allManagersTableItemsRangeStartComputed;

  @override
  int get allManagersTableItemsRangeStart => (_$allManagersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.allManagersTableItemsRangeStart, name: '_CampaignMessagesViewPageStore.allManagersTableItemsRangeStart'))
      .value;
  Computed<int> _$allManagersTableItemsRangeEndComputed;

  @override
  int get allManagersTableItemsRangeEnd => (_$allManagersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.allManagersTableItemsRangeEnd, name: '_CampaignMessagesViewPageStore.allManagersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$allManagersTablePreviousEnableComputed;

  @override
  bool get allManagersTablePreviousEnable => (_$allManagersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.allManagersTablePreviousEnable, name: '_CampaignMessagesViewPageStore.allManagersTablePreviousEnable'))
      .value;
  Computed<bool> _$allManagersTableNextEnableComputed;

  @override
  bool get allManagersTableNextEnable => (_$allManagersTableNextEnableComputed ??=
          Computed<bool>(() => super.allManagersTableNextEnable, name: '_CampaignMessagesViewPageStore.allManagersTableNextEnable'))
      .value;
  Computed<List<ManagerStore>> _$allManagersTablePagingListComputed;

  @override
  List<ManagerStore> get allManagersTablePagingList => (_$allManagersTablePagingListComputed ??=
          Computed<List<ManagerStore>>(() => super.allManagersTablePagingList, name: '_CampaignMessagesViewPageStore.allManagersTablePagingList'))
      .value;
  Computed<int> _$assistantsTableItemsRangeStartComputed;

  @override
  int get assistantsTableItemsRangeStart => (_$assistantsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.assistantsTableItemsRangeStart, name: '_CampaignMessagesViewPageStore.assistantsTableItemsRangeStart'))
      .value;
  Computed<int> _$assistantsTableItemsRangeEndComputed;

  @override
  int get assistantsTableItemsRangeEnd => (_$assistantsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.assistantsTableItemsRangeEnd, name: '_CampaignMessagesViewPageStore.assistantsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$assistantsTablePreviousEnableComputed;

  @override
  bool get assistantsTablePreviousEnable => (_$assistantsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.assistantsTablePreviousEnable, name: '_CampaignMessagesViewPageStore.assistantsTablePreviousEnable'))
      .value;
  Computed<bool> _$assistantsTableNextEnableComputed;

  @override
  bool get assistantsTableNextEnable => (_$assistantsTableNextEnableComputed ??=
          Computed<bool>(() => super.assistantsTableNextEnable, name: '_CampaignMessagesViewPageStore.assistantsTableNextEnable'))
      .value;
  Computed<List<ManagerStore>> _$assistantsTablePagingListComputed;

  @override
  List<ManagerStore> get assistantsTablePagingList => (_$assistantsTablePagingListComputed ??=
          Computed<List<ManagerStore>>(() => super.assistantsTablePagingList, name: '_CampaignMessagesViewPageStore.assistantsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_CampaignMessagesViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_CampaignMessagesViewPageStore.targetStore');

  @override
  MessageStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(MessageStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$allManagersQueryLimitAtom = Atom(name: '_CampaignMessagesViewPageStore.allManagersQueryLimit');

  @override
  int get allManagersQueryLimit {
    _$allManagersQueryLimitAtom.reportRead();
    return super.allManagersQueryLimit;
  }

  @override
  set allManagersQueryLimit(int value) {
    _$allManagersQueryLimitAtom.reportWrite(value, super.allManagersQueryLimit, () {
      super.allManagersQueryLimit = value;
    });
  }

  final _$allManagersTablePageNumberAtom = Atom(name: '_CampaignMessagesViewPageStore.allManagersTablePageNumber');

  @override
  int get allManagersTablePageNumber {
    _$allManagersTablePageNumberAtom.reportRead();
    return super.allManagersTablePageNumber;
  }

  @override
  set allManagersTablePageNumber(int value) {
    _$allManagersTablePageNumberAtom.reportWrite(value, super.allManagersTablePageNumber, () {
      super.allManagersTablePageNumber = value;
    });
  }

  final _$assistantsQueryLimitAtom = Atom(name: '_CampaignMessagesViewPageStore.assistantsQueryLimit');

  @override
  int get assistantsQueryLimit {
    _$assistantsQueryLimitAtom.reportRead();
    return super.assistantsQueryLimit;
  }

  @override
  set assistantsQueryLimit(int value) {
    _$assistantsQueryLimitAtom.reportWrite(value, super.assistantsQueryLimit, () {
      super.assistantsQueryLimit = value;
    });
  }

  final _$assistantsTablePageNumberAtom = Atom(name: '_CampaignMessagesViewPageStore.assistantsTablePageNumber');

  @override
  int get assistantsTablePageNumber {
    _$assistantsTablePageNumberAtom.reportRead();
    return super.assistantsTablePageNumber;
  }

  @override
  set assistantsTablePageNumber(int value) {
    _$assistantsTablePageNumberAtom.reportWrite(value, super.assistantsTablePageNumber, () {
      super.assistantsTablePageNumber = value;
    });
  }

  final _$allManagersSortColumnIndexAtom = Atom(name: '_CampaignMessagesViewPageStore.allManagersSortColumnIndex');

  @override
  int get allManagersSortColumnIndex {
    _$allManagersSortColumnIndexAtom.reportRead();
    return super.allManagersSortColumnIndex;
  }

  @override
  set allManagersSortColumnIndex(int value) {
    _$allManagersSortColumnIndexAtom.reportWrite(value, super.allManagersSortColumnIndex, () {
      super.allManagersSortColumnIndex = value;
    });
  }

  final _$allManagersSortColumnNameAtom = Atom(name: '_CampaignMessagesViewPageStore.allManagersSortColumnName');

  @override
  String get allManagersSortColumnName {
    _$allManagersSortColumnNameAtom.reportRead();
    return super.allManagersSortColumnName;
  }

  @override
  set allManagersSortColumnName(String value) {
    _$allManagersSortColumnNameAtom.reportWrite(value, super.allManagersSortColumnName, () {
      super.allManagersSortColumnName = value;
    });
  }

  final _$allManagersSortAscAtom = Atom(name: '_CampaignMessagesViewPageStore.allManagersSortAsc');

  @override
  bool get allManagersSortAsc {
    _$allManagersSortAscAtom.reportRead();
    return super.allManagersSortAsc;
  }

  @override
  set allManagersSortAsc(bool value) {
    _$allManagersSortAscAtom.reportWrite(value, super.allManagersSortAsc, () {
      super.allManagersSortAsc = value;
    });
  }

  final _$allManagersSortCompareAtom = Atom(name: '_CampaignMessagesViewPageStore.allManagersSortCompare');

  @override
  Comparator<dynamic> get allManagersSortCompare {
    _$allManagersSortCompareAtom.reportRead();
    return super.allManagersSortCompare;
  }

  @override
  set allManagersSortCompare(Comparator<dynamic> value) {
    _$allManagersSortCompareAtom.reportWrite(value, super.allManagersSortCompare, () {
      super.allManagersSortCompare = value;
    });
  }

  final _$messageAllManagersStoreFutureAtom = Atom(name: '_CampaignMessagesViewPageStore.messageAllManagersStoreFuture');

  @override
  ObservableFuture<dynamic> get messageAllManagersStoreFuture {
    _$messageAllManagersStoreFutureAtom.reportRead();
    return super.messageAllManagersStoreFuture;
  }

  @override
  set messageAllManagersStoreFuture(ObservableFuture<dynamic> value) {
    _$messageAllManagersStoreFutureAtom.reportWrite(value, super.messageAllManagersStoreFuture, () {
      super.messageAllManagersStoreFuture = value;
    });
  }

  final _$assistantsSortColumnIndexAtom = Atom(name: '_CampaignMessagesViewPageStore.assistantsSortColumnIndex');

  @override
  int get assistantsSortColumnIndex {
    _$assistantsSortColumnIndexAtom.reportRead();
    return super.assistantsSortColumnIndex;
  }

  @override
  set assistantsSortColumnIndex(int value) {
    _$assistantsSortColumnIndexAtom.reportWrite(value, super.assistantsSortColumnIndex, () {
      super.assistantsSortColumnIndex = value;
    });
  }

  final _$assistantsSortColumnNameAtom = Atom(name: '_CampaignMessagesViewPageStore.assistantsSortColumnName');

  @override
  String get assistantsSortColumnName {
    _$assistantsSortColumnNameAtom.reportRead();
    return super.assistantsSortColumnName;
  }

  @override
  set assistantsSortColumnName(String value) {
    _$assistantsSortColumnNameAtom.reportWrite(value, super.assistantsSortColumnName, () {
      super.assistantsSortColumnName = value;
    });
  }

  final _$assistantsSortAscAtom = Atom(name: '_CampaignMessagesViewPageStore.assistantsSortAsc');

  @override
  bool get assistantsSortAsc {
    _$assistantsSortAscAtom.reportRead();
    return super.assistantsSortAsc;
  }

  @override
  set assistantsSortAsc(bool value) {
    _$assistantsSortAscAtom.reportWrite(value, super.assistantsSortAsc, () {
      super.assistantsSortAsc = value;
    });
  }

  final _$assistantsSortCompareAtom = Atom(name: '_CampaignMessagesViewPageStore.assistantsSortCompare');

  @override
  Comparator<dynamic> get assistantsSortCompare {
    _$assistantsSortCompareAtom.reportRead();
    return super.assistantsSortCompare;
  }

  @override
  set assistantsSortCompare(Comparator<dynamic> value) {
    _$assistantsSortCompareAtom.reportWrite(value, super.assistantsSortCompare, () {
      super.assistantsSortCompare = value;
    });
  }

  final _$deleteAllManagersManagerAsyncAction = AsyncAction('_CampaignMessagesViewPageStore.deleteAllManagersManager');

  @override
  Future<void> deleteAllManagersManager(ManagerStore targetStore, MessageStore ownerStore) {
    return _$deleteAllManagersManagerAsyncAction.run(() => super.deleteAllManagersManager(targetStore, ownerStore));
  }

  final _$updateAllManagersManagerAsyncAction = AsyncAction('_CampaignMessagesViewPageStore.updateAllManagersManager');

  @override
  Future<ManagerStore> updateAllManagersManager(ManagerStore targetStore, MessageStore ownerStore) {
    return _$updateAllManagersManagerAsyncAction.run(() => super.updateAllManagersManager(targetStore, ownerStore));
  }

  final _$_CampaignMessagesViewPageStoreActionController = ActionController(name: '_CampaignMessagesViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void allManagersTableNextPage() {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.allManagersTableNextPage');
    try {
      return super.allManagersTableNextPage();
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void allManagersTablePreviousPage() {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.allManagersTablePreviousPage');
    try {
      return super.allManagersTablePreviousPage();
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void assistantsTableNextPage() {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.assistantsTableNextPage');
    try {
      return super.assistantsTableNextPage();
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void assistantsTablePreviousPage() {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.assistantsTablePreviousPage');
    try {
      return super.assistantsTablePreviousPage();
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void allManagersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, MessageStore store) {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.allManagersSetSort');
    try {
      return super.allManagersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void assistantsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, MessageStore store) {
    final _$actionInfo = _$_CampaignMessagesViewPageStoreActionController.startAction(name: '_CampaignMessagesViewPageStore.assistantsSetSort');
    try {
      return super.assistantsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_CampaignMessagesViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
allManagersQueryLimit: ${allManagersQueryLimit},
allManagersTablePageNumber: ${allManagersTablePageNumber},
assistantsQueryLimit: ${assistantsQueryLimit},
assistantsTablePageNumber: ${assistantsTablePageNumber},
allManagersSortColumnIndex: ${allManagersSortColumnIndex},
allManagersSortColumnName: ${allManagersSortColumnName},
allManagersSortAsc: ${allManagersSortAsc},
allManagersSortCompare: ${allManagersSortCompare},
messageAllManagersStoreFuture: ${messageAllManagersStoreFuture},
assistantsSortColumnIndex: ${assistantsSortColumnIndex},
assistantsSortColumnName: ${assistantsSortColumnName},
assistantsSortAsc: ${assistantsSortAsc},
assistantsSortCompare: ${assistantsSortCompare},
allManagersTableItemsRangeStart: ${allManagersTableItemsRangeStart},
allManagersTableItemsRangeEnd: ${allManagersTableItemsRangeEnd},
allManagersTablePreviousEnable: ${allManagersTablePreviousEnable},
allManagersTableNextEnable: ${allManagersTableNextEnable},
allManagersTablePagingList: ${allManagersTablePagingList},
assistantsTableItemsRangeStart: ${assistantsTableItemsRangeStart},
assistantsTableItemsRangeEnd: ${assistantsTableItemsRangeEnd},
assistantsTablePreviousEnable: ${assistantsTablePreviousEnable},
assistantsTableNextEnable: ${assistantsTableNextEnable},
assistantsTablePagingList: ${assistantsTablePagingList}
    ''';
  }
}
