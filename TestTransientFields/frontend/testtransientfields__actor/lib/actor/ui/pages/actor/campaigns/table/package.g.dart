// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.campaigns.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorCampaignsTablePageStore on _ActorCampaignsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorCampaignsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorCampaignsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorCampaignsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorCampaignsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorCampaignsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorCampaignsTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_ActorCampaignsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorCampaignsTablePageStore.availableFilterList');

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

  final _$campaignsQueryLimitAtom = Atom(name: '_ActorCampaignsTablePageStore.campaignsQueryLimit');

  @override
  int get campaignsQueryLimit {
    _$campaignsQueryLimitAtom.reportRead();
    return super.campaignsQueryLimit;
  }

  @override
  set campaignsQueryLimit(int value) {
    _$campaignsQueryLimitAtom.reportWrite(value, super.campaignsQueryLimit, () {
      super.campaignsQueryLimit = value;
    });
  }

  final _$campaignsStoreListAtom = Atom(name: '_ActorCampaignsTablePageStore.campaignsStoreList');

  @override
  List<CampaignStore> get campaignsStoreList {
    _$campaignsStoreListAtom.reportRead();
    return super.campaignsStoreList;
  }

  @override
  set campaignsStoreList(List<CampaignStore> value) {
    _$campaignsStoreListAtom.reportWrite(value, super.campaignsStoreList, () {
      super.campaignsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorCampaignsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorCampaignsTablePageStore.nextPageIsEmpty');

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

  final _$campaignsSortColumnIndexAtom = Atom(name: '_ActorCampaignsTablePageStore.campaignsSortColumnIndex');

  @override
  int get campaignsSortColumnIndex {
    _$campaignsSortColumnIndexAtom.reportRead();
    return super.campaignsSortColumnIndex;
  }

  @override
  set campaignsSortColumnIndex(int value) {
    _$campaignsSortColumnIndexAtom.reportWrite(value, super.campaignsSortColumnIndex, () {
      super.campaignsSortColumnIndex = value;
    });
  }

  final _$campaignsSortColumnNameAtom = Atom(name: '_ActorCampaignsTablePageStore.campaignsSortColumnName');

  @override
  String get campaignsSortColumnName {
    _$campaignsSortColumnNameAtom.reportRead();
    return super.campaignsSortColumnName;
  }

  @override
  set campaignsSortColumnName(String value) {
    _$campaignsSortColumnNameAtom.reportWrite(value, super.campaignsSortColumnName, () {
      super.campaignsSortColumnName = value;
    });
  }

  final _$campaignsSortAscAtom = Atom(name: '_ActorCampaignsTablePageStore.campaignsSortAsc');

  @override
  bool get campaignsSortAsc {
    _$campaignsSortAscAtom.reportRead();
    return super.campaignsSortAsc;
  }

  @override
  set campaignsSortAsc(bool value) {
    _$campaignsSortAscAtom.reportWrite(value, super.campaignsSortAsc, () {
      super.campaignsSortAsc = value;
    });
  }

  final _$actorCampaignsStoreFutureAtom = Atom(name: '_ActorCampaignsTablePageStore.actorCampaignsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorCampaignsStoreFuture {
    _$actorCampaignsStoreFutureAtom.reportRead();
    return super.actorCampaignsStoreFuture;
  }

  @override
  set actorCampaignsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorCampaignsStoreFutureAtom.reportWrite(value, super.actorCampaignsStoreFuture, () {
      super.actorCampaignsStoreFuture = value;
    });
  }

  final _$createCampaignsAsyncAction = AsyncAction('_ActorCampaignsTablePageStore.createCampaigns');

  @override
  Future<CampaignStore> createCampaigns(CampaignStore targetStore) {
    return _$createCampaignsAsyncAction.run(() => super.createCampaigns(targetStore));
  }

  final _$getCampaignsAsyncAction = AsyncAction('_ActorCampaignsTablePageStore.getCampaigns');

  @override
  Future<List<CampaignStore>> getCampaigns({int queryLimit, bool isNext}) {
    return _$getCampaignsAsyncAction.run(() => super.getCampaigns(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteCampaignAsyncAction = AsyncAction('_ActorCampaignsTablePageStore.deleteCampaign');

  @override
  Future<void> deleteCampaign(CampaignStore targetStore) {
    return _$deleteCampaignAsyncAction.run(() => super.deleteCampaign(targetStore));
  }

  final _$updateCampaignAsyncAction = AsyncAction('_ActorCampaignsTablePageStore.updateCampaign');

  @override
  Future<CampaignStore> updateCampaign(CampaignStore targetStore) {
    return _$updateCampaignAsyncAction.run(() => super.updateCampaign(targetStore));
  }

  final _$_ActorCampaignsTablePageStoreActionController = ActionController(name: '_ActorCampaignsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorCampaignsTablePageStoreActionController.startAction(name: '_ActorCampaignsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorCampaignsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorCampaignsTablePageStoreActionController.startAction(name: '_ActorCampaignsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorCampaignsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCampaignsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorCampaignsTablePageStoreActionController.startAction(name: '_ActorCampaignsTablePageStore.setCampaignsQueryLimit');
    try {
      return super.setCampaignsQueryLimit(queryLimit);
    } finally {
      _$_ActorCampaignsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void campaignsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorCampaignsTablePageStoreActionController.startAction(name: '_ActorCampaignsTablePageStore.campaignsSetSort');
    try {
      return super.campaignsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorCampaignsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
campaignsQueryLimit: ${campaignsQueryLimit},
campaignsStoreList: ${campaignsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
campaignsSortColumnIndex: ${campaignsSortColumnIndex},
campaignsSortColumnName: ${campaignsSortColumnName},
campaignsSortAsc: ${campaignsSortAsc},
actorCampaignsStoreFuture: ${actorCampaignsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
