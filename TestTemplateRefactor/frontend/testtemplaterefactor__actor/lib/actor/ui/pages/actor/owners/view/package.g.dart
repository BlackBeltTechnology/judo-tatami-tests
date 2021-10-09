// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.owners.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorOwnersViewPageStore on _ActorOwnersViewPageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorOwnersViewPageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd =>
      (_$shopsTableItemsRangeEndComputed ??= Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorOwnersViewPageStore.shopsTableItemsRangeEnd'))
          .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable =>
      (_$shopsTablePreviousEnableComputed ??= Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorOwnersViewPageStore.shopsTablePreviousEnable'))
          .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorOwnersViewPageStore.shopsTableNextEnable')).value;
  Computed<List<StrangePackageNameShopsGiftShopStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsGiftShopStore> get shopsTablePagingList => (_$shopsTablePagingListComputed ??=
          Computed<List<StrangePackageNameShopsGiftShopStore>>(() => super.shopsTablePagingList, name: '_ActorOwnersViewPageStore.shopsTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_ActorOwnersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorOwnersViewPageStore.targetStore');

  @override
  OwnerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(OwnerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$shopsQueryLimitAtom = Atom(name: '_ActorOwnersViewPageStore.shopsQueryLimit');

  @override
  int get shopsQueryLimit {
    _$shopsQueryLimitAtom.reportRead();
    return super.shopsQueryLimit;
  }

  @override
  set shopsQueryLimit(int value) {
    _$shopsQueryLimitAtom.reportWrite(value, super.shopsQueryLimit, () {
      super.shopsQueryLimit = value;
    });
  }

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorOwnersViewPageStore.shopsTablePageNumber');

  @override
  int get shopsTablePageNumber {
    _$shopsTablePageNumberAtom.reportRead();
    return super.shopsTablePageNumber;
  }

  @override
  set shopsTablePageNumber(int value) {
    _$shopsTablePageNumberAtom.reportWrite(value, super.shopsTablePageNumber, () {
      super.shopsTablePageNumber = value;
    });
  }

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorOwnersViewPageStore.shopsSortColumnIndex');

  @override
  int get shopsSortColumnIndex {
    _$shopsSortColumnIndexAtom.reportRead();
    return super.shopsSortColumnIndex;
  }

  @override
  set shopsSortColumnIndex(int value) {
    _$shopsSortColumnIndexAtom.reportWrite(value, super.shopsSortColumnIndex, () {
      super.shopsSortColumnIndex = value;
    });
  }

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorOwnersViewPageStore.shopsSortColumnName');

  @override
  String get shopsSortColumnName {
    _$shopsSortColumnNameAtom.reportRead();
    return super.shopsSortColumnName;
  }

  @override
  set shopsSortColumnName(String value) {
    _$shopsSortColumnNameAtom.reportWrite(value, super.shopsSortColumnName, () {
      super.shopsSortColumnName = value;
    });
  }

  final _$shopsSortAscAtom = Atom(name: '_ActorOwnersViewPageStore.shopsSortAsc');

  @override
  bool get shopsSortAsc {
    _$shopsSortAscAtom.reportRead();
    return super.shopsSortAsc;
  }

  @override
  set shopsSortAsc(bool value) {
    _$shopsSortAscAtom.reportWrite(value, super.shopsSortAsc, () {
      super.shopsSortAsc = value;
    });
  }

  final _$shopsSortCompareAtom = Atom(name: '_ActorOwnersViewPageStore.shopsSortCompare');

  @override
  Comparator<dynamic> get shopsSortCompare {
    _$shopsSortCompareAtom.reportRead();
    return super.shopsSortCompare;
  }

  @override
  set shopsSortCompare(Comparator<dynamic> value) {
    _$shopsSortCompareAtom.reportWrite(value, super.shopsSortCompare, () {
      super.shopsSortCompare = value;
    });
  }

  final _$ownerInfoShopsStoreFutureAtom = Atom(name: '_ActorOwnersViewPageStore.ownerInfoShopsStoreFuture');

  @override
  ObservableFuture<dynamic> get ownerInfoShopsStoreFuture {
    _$ownerInfoShopsStoreFutureAtom.reportRead();
    return super.ownerInfoShopsStoreFuture;
  }

  @override
  set ownerInfoShopsStoreFuture(ObservableFuture<dynamic> value) {
    _$ownerInfoShopsStoreFutureAtom.reportWrite(value, super.ownerInfoShopsStoreFuture, () {
      super.ownerInfoShopsStoreFuture = value;
    });
  }

  final _$refreshOwnerInfoAsyncAction = AsyncAction('_ActorOwnersViewPageStore.refreshOwnerInfo');

  @override
  Future<void> refreshOwnerInfo(OwnerInfoStore targetStore) {
    return _$refreshOwnerInfoAsyncAction.run(() => super.refreshOwnerInfo(targetStore));
  }

  final _$updateOwnerInfoAsyncAction = AsyncAction('_ActorOwnersViewPageStore.updateOwnerInfo');

  @override
  Future<void> updateOwnerInfo(OwnerInfoStore newTargetStore, OwnerInfoStore oldTargetStore) {
    return _$updateOwnerInfoAsyncAction.run(() => super.updateOwnerInfo(newTargetStore, oldTargetStore));
  }

  final _$deleteOwnerInfoAsyncAction = AsyncAction('_ActorOwnersViewPageStore.deleteOwnerInfo');

  @override
  Future<void> deleteOwnerInfo(OwnerInfoStore targetStore) {
    return _$deleteOwnerInfoAsyncAction.run(() => super.deleteOwnerInfo(targetStore));
  }

  final _$_ActorOwnersViewPageStoreActionController = ActionController(name: '_ActorOwnersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorOwnersViewPageStoreActionController.startAction(name: '_ActorOwnersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorOwnersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorOwnersViewPageStoreActionController.startAction(name: '_ActorOwnersViewPageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorOwnersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorOwnersViewPageStoreActionController.startAction(name: '_ActorOwnersViewPageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorOwnersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, OwnerInfoStore store) {
    final _$actionInfo = _$_ActorOwnersViewPageStoreActionController.startAction(name: '_ActorOwnersViewPageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorOwnersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
shopsQueryLimit: ${shopsQueryLimit},
shopsTablePageNumber: ${shopsTablePageNumber},
shopsSortColumnIndex: ${shopsSortColumnIndex},
shopsSortColumnName: ${shopsSortColumnName},
shopsSortAsc: ${shopsSortAsc},
shopsSortCompare: ${shopsSortCompare},
ownerInfoShopsStoreFuture: ${ownerInfoShopsStoreFuture},
shopsTableItemsRangeStart: ${shopsTableItemsRangeStart},
shopsTableItemsRangeEnd: ${shopsTableItemsRangeEnd},
shopsTablePreviousEnable: ${shopsTablePreviousEnable},
shopsTableNextEnable: ${shopsTableNextEnable},
shopsTablePagingList: ${shopsTablePagingList}
    ''';
  }
}
