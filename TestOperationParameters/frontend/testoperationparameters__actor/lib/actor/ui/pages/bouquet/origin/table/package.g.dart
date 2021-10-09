// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.bouquet.origin.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$BouquetOriginTablePageStore on _BouquetOriginTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_BouquetOriginTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_BouquetOriginTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_BouquetOriginTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_BouquetOriginTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_BouquetOriginTablePageStore.targetStore');

  @override
  GardenStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GardenStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_BouquetOriginTablePageStore.pageMaxCol');

  @override
  int get pageMaxCol {
    _$pageMaxColAtom.reportRead();
    return super.pageMaxCol;
  }

  @override
  set pageMaxCol(int value) {
    _$pageMaxColAtom.reportWrite(value, super.pageMaxCol, () {
      super.pageMaxCol = value;
    });
  }

  final _$availableFilterListAtom = Atom(name: '_BouquetOriginTablePageStore.availableFilterList');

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

  final _$originQueryLimitAtom = Atom(name: '_BouquetOriginTablePageStore.originQueryLimit');

  @override
  int get originQueryLimit {
    _$originQueryLimitAtom.reportRead();
    return super.originQueryLimit;
  }

  @override
  set originQueryLimit(int value) {
    _$originQueryLimitAtom.reportWrite(value, super.originQueryLimit, () {
      super.originQueryLimit = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_BouquetOriginTablePageStore.nextButtonEnable');

  @override
  bool get nextButtonEnable {
    _$nextButtonEnableAtom.reportRead();
    return super.nextButtonEnable;
  }

  @override
  set nextButtonEnable(bool value) {
    _$nextButtonEnableAtom.reportWrite(value, super.nextButtonEnable, () {
      super.nextButtonEnable = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_BouquetOriginTablePageStore.nextPageCounter');

  @override
  int get nextPageCounter {
    _$nextPageCounterAtom.reportRead();
    return super.nextPageCounter;
  }

  @override
  set nextPageCounter(int value) {
    _$nextPageCounterAtom.reportWrite(value, super.nextPageCounter, () {
      super.nextPageCounter = value;
    });
  }

  final _$nextPageIsEmptyAtom = Atom(name: '_BouquetOriginTablePageStore.nextPageIsEmpty');

  @override
  bool get nextPageIsEmpty {
    _$nextPageIsEmptyAtom.reportRead();
    return super.nextPageIsEmpty;
  }

  @override
  set nextPageIsEmpty(bool value) {
    _$nextPageIsEmptyAtom.reportWrite(value, super.nextPageIsEmpty, () {
      super.nextPageIsEmpty = value;
    });
  }

  final _$originSortColumnIndexAtom = Atom(name: '_BouquetOriginTablePageStore.originSortColumnIndex');

  @override
  int get originSortColumnIndex {
    _$originSortColumnIndexAtom.reportRead();
    return super.originSortColumnIndex;
  }

  @override
  set originSortColumnIndex(int value) {
    _$originSortColumnIndexAtom.reportWrite(value, super.originSortColumnIndex, () {
      super.originSortColumnIndex = value;
    });
  }

  final _$originSortColumnNameAtom = Atom(name: '_BouquetOriginTablePageStore.originSortColumnName');

  @override
  String get originSortColumnName {
    _$originSortColumnNameAtom.reportRead();
    return super.originSortColumnName;
  }

  @override
  set originSortColumnName(String value) {
    _$originSortColumnNameAtom.reportWrite(value, super.originSortColumnName, () {
      super.originSortColumnName = value;
    });
  }

  final _$originSortAscAtom = Atom(name: '_BouquetOriginTablePageStore.originSortAsc');

  @override
  bool get originSortAsc {
    _$originSortAscAtom.reportRead();
    return super.originSortAsc;
  }

  @override
  set originSortAsc(bool value) {
    _$originSortAscAtom.reportWrite(value, super.originSortAsc, () {
      super.originSortAsc = value;
    });
  }

  final _$bouquetOriginStoreFutureAtom = Atom(name: '_BouquetOriginTablePageStore.bouquetOriginStoreFuture');

  @override
  ObservableFuture<dynamic> get bouquetOriginStoreFuture {
    _$bouquetOriginStoreFutureAtom.reportRead();
    return super.bouquetOriginStoreFuture;
  }

  @override
  set bouquetOriginStoreFuture(ObservableFuture<dynamic> value) {
    _$bouquetOriginStoreFutureAtom.reportWrite(value, super.bouquetOriginStoreFuture, () {
      super.bouquetOriginStoreFuture = value;
    });
  }

  final _$getOriginAsyncAction = AsyncAction('_BouquetOriginTablePageStore.getOrigin');

  @override
  Future<List<GardenStore>> getOrigin(BouquetStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getOriginAsyncAction.run(() => super.getOrigin(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_BouquetOriginTablePageStoreActionController = ActionController(name: '_BouquetOriginTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_BouquetOriginTablePageStoreActionController.startAction(name: '_BouquetOriginTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_BouquetOriginTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_BouquetOriginTablePageStoreActionController.startAction(name: '_BouquetOriginTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_BouquetOriginTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOriginQueryLimit(double queryLimit) {
    final _$actionInfo = _$_BouquetOriginTablePageStoreActionController.startAction(name: '_BouquetOriginTablePageStore.setOriginQueryLimit');
    try {
      return super.setOriginQueryLimit(queryLimit);
    } finally {
      _$_BouquetOriginTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void originSetSort(BouquetStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_BouquetOriginTablePageStoreActionController.startAction(name: '_BouquetOriginTablePageStore.originSetSort');
    try {
      return super.originSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_BouquetOriginTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
originQueryLimit: ${originQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
originSortColumnIndex: ${originSortColumnIndex},
originSortColumnName: ${originSortColumnName},
originSortAsc: ${originSortAsc},
bouquetOriginStoreFuture: ${bouquetOriginStoreFuture},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
