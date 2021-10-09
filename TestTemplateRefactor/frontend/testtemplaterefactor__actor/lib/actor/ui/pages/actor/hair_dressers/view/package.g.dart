// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.hair_dressers.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorHairDressersViewPageStore on _ActorHairDressersViewPageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorHairDressersViewPageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd => (_$shopsTableItemsRangeEndComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorHairDressersViewPageStore.shopsTableItemsRangeEnd'))
      .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable => (_$shopsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorHairDressersViewPageStore.shopsTablePreviousEnable'))
      .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorHairDressersViewPageStore.shopsTableNextEnable')).value;
  Computed<List<StrangePackageNameShopsServicesHairSalonStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsServicesHairSalonStore> get shopsTablePagingList =>
      (_$shopsTablePagingListComputed ??= Computed<List<StrangePackageNameShopsServicesHairSalonStore>>(() => super.shopsTablePagingList,
              name: '_ActorHairDressersViewPageStore.shopsTablePagingList'))
          .value;

  final _$errorMessageAtom = Atom(name: '_ActorHairDressersViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorHairDressersViewPageStore.targetStore');

  @override
  HairDresserStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(HairDresserStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$shopsQueryLimitAtom = Atom(name: '_ActorHairDressersViewPageStore.shopsQueryLimit');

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

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorHairDressersViewPageStore.shopsTablePageNumber');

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

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorHairDressersViewPageStore.shopsSortColumnIndex');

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

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorHairDressersViewPageStore.shopsSortColumnName');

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

  final _$shopsSortAscAtom = Atom(name: '_ActorHairDressersViewPageStore.shopsSortAsc');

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

  final _$shopsSortCompareAtom = Atom(name: '_ActorHairDressersViewPageStore.shopsSortCompare');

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

  final _$hairDresserShopsStoreFutureAtom = Atom(name: '_ActorHairDressersViewPageStore.hairDresserShopsStoreFuture');

  @override
  ObservableFuture<dynamic> get hairDresserShopsStoreFuture {
    _$hairDresserShopsStoreFutureAtom.reportRead();
    return super.hairDresserShopsStoreFuture;
  }

  @override
  set hairDresserShopsStoreFuture(ObservableFuture<dynamic> value) {
    _$hairDresserShopsStoreFutureAtom.reportWrite(value, super.hairDresserShopsStoreFuture, () {
      super.hairDresserShopsStoreFuture = value;
    });
  }

  final _$refreshHairDresserAsyncAction = AsyncAction('_ActorHairDressersViewPageStore.refreshHairDresser');

  @override
  Future<void> refreshHairDresser(HairDresserStore targetStore) {
    return _$refreshHairDresserAsyncAction.run(() => super.refreshHairDresser(targetStore));
  }

  final _$updateHairDresserAsyncAction = AsyncAction('_ActorHairDressersViewPageStore.updateHairDresser');

  @override
  Future<void> updateHairDresser(HairDresserStore newTargetStore, HairDresserStore oldTargetStore) {
    return _$updateHairDresserAsyncAction.run(() => super.updateHairDresser(newTargetStore, oldTargetStore));
  }

  final _$deleteHairDresserAsyncAction = AsyncAction('_ActorHairDressersViewPageStore.deleteHairDresser');

  @override
  Future<void> deleteHairDresser(HairDresserStore targetStore) {
    return _$deleteHairDresserAsyncAction.run(() => super.deleteHairDresser(targetStore));
  }

  final _$_ActorHairDressersViewPageStoreActionController = ActionController(name: '_ActorHairDressersViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorHairDressersViewPageStoreActionController.startAction(name: '_ActorHairDressersViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorHairDressersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorHairDressersViewPageStoreActionController.startAction(name: '_ActorHairDressersViewPageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorHairDressersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorHairDressersViewPageStoreActionController.startAction(name: '_ActorHairDressersViewPageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorHairDressersViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, HairDresserStore store) {
    final _$actionInfo = _$_ActorHairDressersViewPageStoreActionController.startAction(name: '_ActorHairDressersViewPageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorHairDressersViewPageStoreActionController.endAction(_$actionInfo);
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
hairDresserShopsStoreFuture: ${hairDresserShopsStoreFuture},
shopsTableItemsRangeStart: ${shopsTableItemsRangeStart},
shopsTableItemsRangeEnd: ${shopsTableItemsRangeEnd},
shopsTablePreviousEnable: ${shopsTablePreviousEnable},
shopsTableNextEnable: ${shopsTableNextEnable},
shopsTablePagingList: ${shopsTablePagingList}
    ''';
  }
}
