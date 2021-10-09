// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.dentists.view;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorDentistsViewPageStore on _ActorDentistsViewPageStore, Store {
  Computed<int> _$shopsTableItemsRangeStartComputed;

  @override
  int get shopsTableItemsRangeStart => (_$shopsTableItemsRangeStartComputed ??=
          Computed<int>(() => super.shopsTableItemsRangeStart, name: '_ActorDentistsViewPageStore.shopsTableItemsRangeStart'))
      .value;
  Computed<int> _$shopsTableItemsRangeEndComputed;

  @override
  int get shopsTableItemsRangeEnd =>
      (_$shopsTableItemsRangeEndComputed ??= Computed<int>(() => super.shopsTableItemsRangeEnd, name: '_ActorDentistsViewPageStore.shopsTableItemsRangeEnd'))
          .value;
  Computed<bool> _$shopsTablePreviousEnableComputed;

  @override
  bool get shopsTablePreviousEnable => (_$shopsTablePreviousEnableComputed ??=
          Computed<bool>(() => super.shopsTablePreviousEnable, name: '_ActorDentistsViewPageStore.shopsTablePreviousEnable'))
      .value;
  Computed<bool> _$shopsTableNextEnableComputed;

  @override
  bool get shopsTableNextEnable =>
      (_$shopsTableNextEnableComputed ??= Computed<bool>(() => super.shopsTableNextEnable, name: '_ActorDentistsViewPageStore.shopsTableNextEnable')).value;
  Computed<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> _$shopsTablePagingListComputed;

  @override
  List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> get shopsTablePagingList =>
      (_$shopsTablePagingListComputed ??= Computed<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>>(() => super.shopsTablePagingList,
              name: '_ActorDentistsViewPageStore.shopsTablePagingList'))
          .value;
  Computed<int> _$shopsStrangeNameRelationTableItemsRangeStartComputed;

  @override
  int get shopsStrangeNameRelationTableItemsRangeStart =>
      (_$shopsStrangeNameRelationTableItemsRangeStartComputed ??= Computed<int>(() => super.shopsStrangeNameRelationTableItemsRangeStart,
              name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTableItemsRangeStart'))
          .value;
  Computed<int> _$shopsStrangeNameRelationTableItemsRangeEndComputed;

  @override
  int get shopsStrangeNameRelationTableItemsRangeEnd => (_$shopsStrangeNameRelationTableItemsRangeEndComputed ??=
          Computed<int>(() => super.shopsStrangeNameRelationTableItemsRangeEnd, name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTableItemsRangeEnd'))
      .value;
  Computed<bool> _$shopsStrangeNameRelationTablePreviousEnableComputed;

  @override
  bool get shopsStrangeNameRelationTablePreviousEnable =>
      (_$shopsStrangeNameRelationTablePreviousEnableComputed ??= Computed<bool>(() => super.shopsStrangeNameRelationTablePreviousEnable,
              name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTablePreviousEnable'))
          .value;
  Computed<bool> _$shopsStrangeNameRelationTableNextEnableComputed;

  @override
  bool get shopsStrangeNameRelationTableNextEnable => (_$shopsStrangeNameRelationTableNextEnableComputed ??=
          Computed<bool>(() => super.shopsStrangeNameRelationTableNextEnable, name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTableNextEnable'))
      .value;
  Computed<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> _$shopsStrangeNameRelationTablePagingListComputed;

  @override
  List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> get shopsStrangeNameRelationTablePagingList =>
      (_$shopsStrangeNameRelationTablePagingListComputed ??= Computed<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>>(
              () => super.shopsStrangeNameRelationTablePagingList,
              name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTablePagingList'))
          .value;

  final _$errorMessageAtom = Atom(name: '_ActorDentistsViewPageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorDentistsViewPageStore.targetStore');

  @override
  DentistStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(DentistStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$shopsQueryLimitAtom = Atom(name: '_ActorDentistsViewPageStore.shopsQueryLimit');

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

  final _$shopsTablePageNumberAtom = Atom(name: '_ActorDentistsViewPageStore.shopsTablePageNumber');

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

  final _$shopsStrangeNameRelationQueryLimitAtom = Atom(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationQueryLimit');

  @override
  int get shopsStrangeNameRelationQueryLimit {
    _$shopsStrangeNameRelationQueryLimitAtom.reportRead();
    return super.shopsStrangeNameRelationQueryLimit;
  }

  @override
  set shopsStrangeNameRelationQueryLimit(int value) {
    _$shopsStrangeNameRelationQueryLimitAtom.reportWrite(value, super.shopsStrangeNameRelationQueryLimit, () {
      super.shopsStrangeNameRelationQueryLimit = value;
    });
  }

  final _$shopsStrangeNameRelationTablePageNumberAtom = Atom(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTablePageNumber');

  @override
  int get shopsStrangeNameRelationTablePageNumber {
    _$shopsStrangeNameRelationTablePageNumberAtom.reportRead();
    return super.shopsStrangeNameRelationTablePageNumber;
  }

  @override
  set shopsStrangeNameRelationTablePageNumber(int value) {
    _$shopsStrangeNameRelationTablePageNumberAtom.reportWrite(value, super.shopsStrangeNameRelationTablePageNumber, () {
      super.shopsStrangeNameRelationTablePageNumber = value;
    });
  }

  final _$shopsSortColumnIndexAtom = Atom(name: '_ActorDentistsViewPageStore.shopsSortColumnIndex');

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

  final _$shopsSortColumnNameAtom = Atom(name: '_ActorDentistsViewPageStore.shopsSortColumnName');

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

  final _$shopsSortAscAtom = Atom(name: '_ActorDentistsViewPageStore.shopsSortAsc');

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

  final _$shopsSortCompareAtom = Atom(name: '_ActorDentistsViewPageStore.shopsSortCompare');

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

  final _$dentistShopsStoreFutureAtom = Atom(name: '_ActorDentistsViewPageStore.dentistShopsStoreFuture');

  @override
  ObservableFuture<dynamic> get dentistShopsStoreFuture {
    _$dentistShopsStoreFutureAtom.reportRead();
    return super.dentistShopsStoreFuture;
  }

  @override
  set dentistShopsStoreFuture(ObservableFuture<dynamic> value) {
    _$dentistShopsStoreFutureAtom.reportWrite(value, super.dentistShopsStoreFuture, () {
      super.dentistShopsStoreFuture = value;
    });
  }

  final _$shopsStrangeNameRelationSortColumnIndexAtom = Atom(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationSortColumnIndex');

  @override
  int get shopsStrangeNameRelationSortColumnIndex {
    _$shopsStrangeNameRelationSortColumnIndexAtom.reportRead();
    return super.shopsStrangeNameRelationSortColumnIndex;
  }

  @override
  set shopsStrangeNameRelationSortColumnIndex(int value) {
    _$shopsStrangeNameRelationSortColumnIndexAtom.reportWrite(value, super.shopsStrangeNameRelationSortColumnIndex, () {
      super.shopsStrangeNameRelationSortColumnIndex = value;
    });
  }

  final _$shopsStrangeNameRelationSortColumnNameAtom = Atom(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationSortColumnName');

  @override
  String get shopsStrangeNameRelationSortColumnName {
    _$shopsStrangeNameRelationSortColumnNameAtom.reportRead();
    return super.shopsStrangeNameRelationSortColumnName;
  }

  @override
  set shopsStrangeNameRelationSortColumnName(String value) {
    _$shopsStrangeNameRelationSortColumnNameAtom.reportWrite(value, super.shopsStrangeNameRelationSortColumnName, () {
      super.shopsStrangeNameRelationSortColumnName = value;
    });
  }

  final _$shopsStrangeNameRelationSortAscAtom = Atom(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationSortAsc');

  @override
  bool get shopsStrangeNameRelationSortAsc {
    _$shopsStrangeNameRelationSortAscAtom.reportRead();
    return super.shopsStrangeNameRelationSortAsc;
  }

  @override
  set shopsStrangeNameRelationSortAsc(bool value) {
    _$shopsStrangeNameRelationSortAscAtom.reportWrite(value, super.shopsStrangeNameRelationSortAsc, () {
      super.shopsStrangeNameRelationSortAsc = value;
    });
  }

  final _$shopsStrangeNameRelationSortCompareAtom = Atom(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationSortCompare');

  @override
  Comparator<dynamic> get shopsStrangeNameRelationSortCompare {
    _$shopsStrangeNameRelationSortCompareAtom.reportRead();
    return super.shopsStrangeNameRelationSortCompare;
  }

  @override
  set shopsStrangeNameRelationSortCompare(Comparator<dynamic> value) {
    _$shopsStrangeNameRelationSortCompareAtom.reportWrite(value, super.shopsStrangeNameRelationSortCompare, () {
      super.shopsStrangeNameRelationSortCompare = value;
    });
  }

  final _$dentistShopsStrangeNameRelationStoreFutureAtom = Atom(name: '_ActorDentistsViewPageStore.dentistShopsStrangeNameRelationStoreFuture');

  @override
  ObservableFuture<dynamic> get dentistShopsStrangeNameRelationStoreFuture {
    _$dentistShopsStrangeNameRelationStoreFutureAtom.reportRead();
    return super.dentistShopsStrangeNameRelationStoreFuture;
  }

  @override
  set dentistShopsStrangeNameRelationStoreFuture(ObservableFuture<dynamic> value) {
    _$dentistShopsStrangeNameRelationStoreFutureAtom.reportWrite(value, super.dentistShopsStrangeNameRelationStoreFuture, () {
      super.dentistShopsStrangeNameRelationStoreFuture = value;
    });
  }

  final _$refreshDentistAsyncAction = AsyncAction('_ActorDentistsViewPageStore.refreshDentist');

  @override
  Future<void> refreshDentist(DentistStore targetStore) {
    return _$refreshDentistAsyncAction.run(() => super.refreshDentist(targetStore));
  }

  final _$updateDentistAsyncAction = AsyncAction('_ActorDentistsViewPageStore.updateDentist');

  @override
  Future<void> updateDentist(DentistStore newTargetStore, DentistStore oldTargetStore) {
    return _$updateDentistAsyncAction.run(() => super.updateDentist(newTargetStore, oldTargetStore));
  }

  final _$deleteDentistAsyncAction = AsyncAction('_ActorDentistsViewPageStore.deleteDentist');

  @override
  Future<void> deleteDentist(DentistStore targetStore) {
    return _$deleteDentistAsyncAction.run(() => super.deleteDentist(targetStore));
  }

  final _$_ActorDentistsViewPageStoreActionController = ActionController(name: '_ActorDentistsViewPageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTableNextPage() {
    final _$actionInfo = _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.shopsTableNextPage');
    try {
      return super.shopsTableNextPage();
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsTablePreviousPage() {
    final _$actionInfo = _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.shopsTablePreviousPage');
    try {
      return super.shopsTablePreviousPage();
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsStrangeNameRelationTableNextPage() {
    final _$actionInfo = _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTableNextPage');
    try {
      return super.shopsStrangeNameRelationTableNextPage();
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsStrangeNameRelationTablePreviousPage() {
    final _$actionInfo =
        _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationTablePreviousPage');
    try {
      return super.shopsStrangeNameRelationTablePreviousPage();
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, DentistStore store) {
    final _$actionInfo = _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.shopsSetSort');
    try {
      return super.shopsSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void shopsStrangeNameRelationSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, DentistStore store) {
    final _$actionInfo = _$_ActorDentistsViewPageStoreActionController.startAction(name: '_ActorDentistsViewPageStore.shopsStrangeNameRelationSetSort');
    try {
      return super.shopsStrangeNameRelationSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_ActorDentistsViewPageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
shopsQueryLimit: ${shopsQueryLimit},
shopsTablePageNumber: ${shopsTablePageNumber},
shopsStrangeNameRelationQueryLimit: ${shopsStrangeNameRelationQueryLimit},
shopsStrangeNameRelationTablePageNumber: ${shopsStrangeNameRelationTablePageNumber},
shopsSortColumnIndex: ${shopsSortColumnIndex},
shopsSortColumnName: ${shopsSortColumnName},
shopsSortAsc: ${shopsSortAsc},
shopsSortCompare: ${shopsSortCompare},
dentistShopsStoreFuture: ${dentistShopsStoreFuture},
shopsStrangeNameRelationSortColumnIndex: ${shopsStrangeNameRelationSortColumnIndex},
shopsStrangeNameRelationSortColumnName: ${shopsStrangeNameRelationSortColumnName},
shopsStrangeNameRelationSortAsc: ${shopsStrangeNameRelationSortAsc},
shopsStrangeNameRelationSortCompare: ${shopsStrangeNameRelationSortCompare},
dentistShopsStrangeNameRelationStoreFuture: ${dentistShopsStrangeNameRelationStoreFuture},
shopsTableItemsRangeStart: ${shopsTableItemsRangeStart},
shopsTableItemsRangeEnd: ${shopsTableItemsRangeEnd},
shopsTablePreviousEnable: ${shopsTablePreviousEnable},
shopsTableNextEnable: ${shopsTableNextEnable},
shopsTablePagingList: ${shopsTablePagingList},
shopsStrangeNameRelationTableItemsRangeStart: ${shopsStrangeNameRelationTableItemsRangeStart},
shopsStrangeNameRelationTableItemsRangeEnd: ${shopsStrangeNameRelationTableItemsRangeEnd},
shopsStrangeNameRelationTablePreviousEnable: ${shopsStrangeNameRelationTablePreviousEnable},
shopsStrangeNameRelationTableNextEnable: ${shopsStrangeNameRelationTableNextEnable},
shopsStrangeNameRelationTablePagingList: ${shopsStrangeNameRelationTablePagingList}
    ''';
  }
}
