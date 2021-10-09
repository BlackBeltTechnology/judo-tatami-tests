//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardens.update;

class ActorGardensUpdatePageStore extends _ActorGardensUpdatePageStore with _$ActorGardensUpdatePageStore {}

abstract class _ActorGardensUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorGardensUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.daisies != null)
      targetStore.daisies.sort(ActorGardensUpdatePageStoreSortComparator.getDaisiesSortComparator(daisiesSortColumnIndex, daisiesSortAsc));
    if (targetStore.delicateFlowers != null)
      targetStore.delicateFlowers
          .sort(ActorGardensUpdatePageStoreSortComparator.getDelicateFlowersSortComparator(delicateFlowersSortColumnIndex, delicateFlowersSortAsc));
    if (targetStore.flowers != null)
      targetStore.flowers.sort(ActorGardensUpdatePageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
    if (targetStore.redFlowers != null)
      targetStore.redFlowers.sort(ActorGardensUpdatePageStoreSortComparator.getRedFlowersSortComparator(redFlowersSortColumnIndex, redFlowersSortAsc));
    if (targetStore.workingEquipment != null)
      targetStore.workingEquipment
          .sort(ActorGardensUpdatePageStoreSortComparator.getWorkingEquipmentSortComparator(workingEquipmentSortColumnIndex, workingEquipmentSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  GardenInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'desiredType': ErrorMessage(),
    'id': ErrorMessage(),
    'lastMowingDate': ErrorMessage(),
    'pretty': ErrorMessage(),
    'type': ErrorMessage(),
    'daisies': ErrorMessage(),
    'delicateFlowers': ErrorMessage(),
    'equipment': ErrorMessage(),
    'extraGnome': ErrorMessage(),
    'firstWorkingEquipment': ErrorMessage(),
    'flowers': ErrorMessage(),
    'gnome': ErrorMessage(),
    'lawn': ErrorMessage(),
    'oneDaisy': ErrorMessage(),
    'redFlowers': ErrorMessage(),
    'welcomeFlower': ErrorMessage(),
    'workingEquipment': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshGardenInfo(GardenInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGardenInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::GardenInfo";
      throw error;
    }
  }

  @action
  Future<GardenInfoStore> validate(GardenInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersGardenInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOperationParameters::GardenInfo";
      throw error;
    }
  }

  @observable
  int daisiesQueryLimit = (3.0 - 2).round();

  // Daisies embedded table paging

  @computed
  int get daisiesTableItemsRangeStart => daisiesTablePageNumber * daisiesQueryLimit + 1;

  @computed
  int get daisiesTableItemsRangeEnd => daisiesTableItemsRangeStart - 1 + daisiesTablePagingList.length;

  @observable
  int daisiesTablePageNumber = 0;

  @computed
  bool get daisiesTablePreviousEnable => daisiesTablePageNumber > 0;

  @computed
  bool get daisiesTableNextEnable => (daisiesTablePageNumber * daisiesQueryLimit + daisiesQueryLimit) < targetStore.daisies.length;

  @action
  void daisiesTableNextPage() {
    if (daisiesTableNextEnable) {
      daisiesTablePageNumber++;
    }
  }

  @action
  void daisiesTablePreviousPage() {
    if (daisiesTablePreviousEnable) {
      daisiesTablePageNumber--;
    }
  }

  @computed
  List<FlowerInfoStore> get daisiesTablePagingList {
    int subListStart = daisiesTablePageNumber * daisiesQueryLimit;
    int subListEnd;
    if (daisiesTableNextEnable) {
      subListEnd = subListStart + daisiesQueryLimit;
    } else {
      subListEnd = targetStore.daisies.length;
    }
    return targetStore.daisies.sublist(subListStart, subListEnd);
  }

  // Daisies range actions

  @observable
  int delicateFlowersQueryLimit = (3.0 - 2).round();

  // DelicateFlowers embedded table paging

  @computed
  int get delicateFlowersTableItemsRangeStart => delicateFlowersTablePageNumber * delicateFlowersQueryLimit + 1;

  @computed
  int get delicateFlowersTableItemsRangeEnd => delicateFlowersTableItemsRangeStart - 1 + delicateFlowersTablePagingList.length;

  @observable
  int delicateFlowersTablePageNumber = 0;

  @computed
  bool get delicateFlowersTablePreviousEnable => delicateFlowersTablePageNumber > 0;

  @computed
  bool get delicateFlowersTableNextEnable =>
      (delicateFlowersTablePageNumber * delicateFlowersQueryLimit + delicateFlowersQueryLimit) < targetStore.delicateFlowers.length;

  @action
  void delicateFlowersTableNextPage() {
    if (delicateFlowersTableNextEnable) {
      delicateFlowersTablePageNumber++;
    }
  }

  @action
  void delicateFlowersTablePreviousPage() {
    if (delicateFlowersTablePreviousEnable) {
      delicateFlowersTablePageNumber--;
    }
  }

  @computed
  List<FlowerInfoStore> get delicateFlowersTablePagingList {
    int subListStart = delicateFlowersTablePageNumber * delicateFlowersQueryLimit;
    int subListEnd;
    if (delicateFlowersTableNextEnable) {
      subListEnd = subListStart + delicateFlowersQueryLimit;
    } else {
      subListEnd = targetStore.delicateFlowers.length;
    }
    return targetStore.delicateFlowers.sublist(subListStart, subListEnd);
  }

  // DelicateFlowers range actions

  @observable
  ObservableFuture gardenInfoDelicateFlowersStoreRangeFuture;

  @observable
  int delicateFlowersSortColumnIndexRange;

  @observable
  String delicateFlowersSortColumnNameRange;

  @observable
  bool delicateFlowersSortAscRange;

  @observable
  List<FlowerInfoStore> delicateFlowersStoreRangeList = ObservableList<FlowerInfoStore>();

  @computed
  int get delicateFlowersTableForRangeItemsRangeStart => nextPageCounterForDelicateFlowersRange * delicateFlowersQueryLimit + 1;

  @computed
  int get delicateFlowersTableForRangeItemsRangeEnd => delicateFlowersTableForRangeItemsRangeStart - 1 + delicateFlowersStoreRangeList.length;

  @computed
  bool get nextButtonEnableForDelicateFlowersRange =>
      delicateFlowersStoreRangeList.length == delicateFlowersQueryLimit && !nextPageIsEmptyForDelicateFlowersRange;

  @observable
  int nextPageCounterForDelicateFlowersRange = 0;

  @computed
  bool get previousButtonEnableForDelicateFlowersRange => nextPageCounterForDelicateFlowersRange > 0;

  @observable
  bool nextPageIsEmptyForDelicateFlowersRange = false;

  @action
  void delicateFlowersSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (delicateFlowersSortColumnIndexRange != sortColumnIndex) {
      delicateFlowersSortAscRange = true;
    } else {
      delicateFlowersSortAscRange = !delicateFlowersSortAscRange;
    }

    delicateFlowersSortColumnIndexRange = sortColumnIndex;
    delicateFlowersSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditDelicateFlowersRange',
      sortColumnIndex: delicateFlowersSortColumnIndexRange,
      sortColumnName: delicateFlowersSortColumnNameRange,
      sortAsc: delicateFlowersSortAscRange,
    );

    getRangeForDelicateFlowers(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<FlowerInfoStore>> getRangeForDelicateFlowers(GardenInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForDelicateFlowersRange = 0;
      }

      gardenInfoDelicateFlowersStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRangeOfDelicateFlowersToUpdate(
        ownerStore,
        sortColumn: delicateFlowersSortColumnNameRange,
        sortAscending: delicateFlowersSortAscRange,
        queryLimit: queryLimit ?? delicateFlowersQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? delicateFlowersStoreRangeList.last : delicateFlowersStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FlowerInfoStore> nextItemsList = await gardenInfoDelicateFlowersStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForDelicateFlowersRange = true;
        return delicateFlowersStoreRangeList;
      }

      nextPageIsEmptyForDelicateFlowersRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForDelicateFlowersRange++;
        } else {
          nextPageCounterForDelicateFlowersRange--;
        }
      }

      delicateFlowersStoreRangeList.clear();
      delicateFlowersStoreRangeList.addAll(nextItemsList);
      return delicateFlowersStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of delicateFlowers";
      throw error;
    }
  }

  @observable
  int flowersQueryLimit = (3.0 - 2).round();

  // Flowers embedded table paging

  @computed
  int get flowersTableItemsRangeStart => flowersTablePageNumber * flowersQueryLimit + 1;

  @computed
  int get flowersTableItemsRangeEnd => flowersTableItemsRangeStart - 1 + flowersTablePagingList.length;

  @observable
  int flowersTablePageNumber = 0;

  @computed
  bool get flowersTablePreviousEnable => flowersTablePageNumber > 0;

  @computed
  bool get flowersTableNextEnable => (flowersTablePageNumber * flowersQueryLimit + flowersQueryLimit) < targetStore.flowers.length;

  @action
  void flowersTableNextPage() {
    if (flowersTableNextEnable) {
      flowersTablePageNumber++;
    }
  }

  @action
  void flowersTablePreviousPage() {
    if (flowersTablePreviousEnable) {
      flowersTablePageNumber--;
    }
  }

  @computed
  List<FlowerInfoStore> get flowersTablePagingList {
    int subListStart = flowersTablePageNumber * flowersQueryLimit;
    int subListEnd;
    if (flowersTableNextEnable) {
      subListEnd = subListStart + flowersQueryLimit;
    } else {
      subListEnd = targetStore.flowers.length;
    }
    return targetStore.flowers.sublist(subListStart, subListEnd);
  }

  // Flowers range actions

  @observable
  int redFlowersQueryLimit = (3.0 - 2).round();

  // RedFlowers embedded table paging

  @computed
  int get redFlowersTableItemsRangeStart => redFlowersTablePageNumber * redFlowersQueryLimit + 1;

  @computed
  int get redFlowersTableItemsRangeEnd => redFlowersTableItemsRangeStart - 1 + redFlowersTablePagingList.length;

  @observable
  int redFlowersTablePageNumber = 0;

  @computed
  bool get redFlowersTablePreviousEnable => redFlowersTablePageNumber > 0;

  @computed
  bool get redFlowersTableNextEnable => (redFlowersTablePageNumber * redFlowersQueryLimit + redFlowersQueryLimit) < targetStore.redFlowers.length;

  @action
  void redFlowersTableNextPage() {
    if (redFlowersTableNextEnable) {
      redFlowersTablePageNumber++;
    }
  }

  @action
  void redFlowersTablePreviousPage() {
    if (redFlowersTablePreviousEnable) {
      redFlowersTablePageNumber--;
    }
  }

  @computed
  List<FlowerInfoStore> get redFlowersTablePagingList {
    int subListStart = redFlowersTablePageNumber * redFlowersQueryLimit;
    int subListEnd;
    if (redFlowersTableNextEnable) {
      subListEnd = subListStart + redFlowersQueryLimit;
    } else {
      subListEnd = targetStore.redFlowers.length;
    }
    return targetStore.redFlowers.sublist(subListStart, subListEnd);
  }

  // RedFlowers range actions

  @observable
  int workingEquipmentQueryLimit = (3.0 - 2).round();

  // WorkingEquipment embedded table paging

  @computed
  int get workingEquipmentTableItemsRangeStart => workingEquipmentTablePageNumber * workingEquipmentQueryLimit + 1;

  @computed
  int get workingEquipmentTableItemsRangeEnd => workingEquipmentTableItemsRangeStart - 1 + workingEquipmentTablePagingList.length;

  @observable
  int workingEquipmentTablePageNumber = 0;

  @computed
  bool get workingEquipmentTablePreviousEnable => workingEquipmentTablePageNumber > 0;

  @computed
  bool get workingEquipmentTableNextEnable =>
      (workingEquipmentTablePageNumber * workingEquipmentQueryLimit + workingEquipmentQueryLimit) < targetStore.workingEquipment.length;

  @action
  void workingEquipmentTableNextPage() {
    if (workingEquipmentTableNextEnable) {
      workingEquipmentTablePageNumber++;
    }
  }

  @action
  void workingEquipmentTablePreviousPage() {
    if (workingEquipmentTablePreviousEnable) {
      workingEquipmentTablePageNumber--;
    }
  }

  @computed
  List<EquipmentStore> get workingEquipmentTablePagingList {
    int subListStart = workingEquipmentTablePageNumber * workingEquipmentQueryLimit;
    int subListEnd;
    if (workingEquipmentTableNextEnable) {
      subListEnd = subListStart + workingEquipmentQueryLimit;
    } else {
      subListEnd = targetStore.workingEquipment.length;
    }
    return targetStore.workingEquipment.sublist(subListStart, subListEnd);
  }

  // WorkingEquipment range actions

  @observable
  ObservableFuture gardenInfoWorkingEquipmentStoreRangeFuture;

  @observable
  int workingEquipmentSortColumnIndexRange;

  @observable
  String workingEquipmentSortColumnNameRange;

  @observable
  bool workingEquipmentSortAscRange;

  @observable
  List<EquipmentStore> workingEquipmentStoreRangeList = ObservableList<EquipmentStore>();

  @computed
  int get workingEquipmentTableForRangeItemsRangeStart => nextPageCounterForWorkingEquipmentRange * workingEquipmentQueryLimit + 1;

  @computed
  int get workingEquipmentTableForRangeItemsRangeEnd => workingEquipmentTableForRangeItemsRangeStart - 1 + workingEquipmentStoreRangeList.length;

  @computed
  bool get nextButtonEnableForWorkingEquipmentRange =>
      workingEquipmentStoreRangeList.length == workingEquipmentQueryLimit && !nextPageIsEmptyForWorkingEquipmentRange;

  @observable
  int nextPageCounterForWorkingEquipmentRange = 0;

  @computed
  bool get previousButtonEnableForWorkingEquipmentRange => nextPageCounterForWorkingEquipmentRange > 0;

  @observable
  bool nextPageIsEmptyForWorkingEquipmentRange = false;

  @action
  void workingEquipmentSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (workingEquipmentSortColumnIndexRange != sortColumnIndex) {
      workingEquipmentSortAscRange = true;
    } else {
      workingEquipmentSortAscRange = !workingEquipmentSortAscRange;
    }

    workingEquipmentSortColumnIndexRange = sortColumnIndex;
    workingEquipmentSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditWorkingEquipmentRange',
      sortColumnIndex: workingEquipmentSortColumnIndexRange,
      sortColumnName: workingEquipmentSortColumnNameRange,
      sortAsc: workingEquipmentSortAscRange,
    );

    getRangeForWorkingEquipment(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<EquipmentStore>> getRangeForWorkingEquipment(GardenInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForWorkingEquipmentRange = 0;
      }

      gardenInfoWorkingEquipmentStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRangeOfWorkingEquipmentToUpdate(
        ownerStore,
        sortColumn: workingEquipmentSortColumnNameRange,
        sortAscending: workingEquipmentSortAscRange,
        queryLimit: queryLimit ?? workingEquipmentQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? workingEquipmentStoreRangeList.last : workingEquipmentStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<EquipmentStore> nextItemsList = await gardenInfoWorkingEquipmentStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForWorkingEquipmentRange = true;
        return workingEquipmentStoreRangeList;
      }

      nextPageIsEmptyForWorkingEquipmentRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForWorkingEquipmentRange++;
        } else {
          nextPageCounterForWorkingEquipmentRange--;
        }
      }

      workingEquipmentStoreRangeList.clear();
      workingEquipmentStoreRangeList.addAll(nextItemsList);
      return workingEquipmentStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of workingEquipment";
      throw error;
    }
  }

  @observable
  int gnomeQueryLimit = 5; // For judo link setter dialog

  // Gnome range actions

  @observable
  int lawnQueryLimit = 5; // For judo link setter dialog

  // Lawn range actions

  @observable
  ObservableFuture gardenInfoLawnStoreRangeFuture;

  @observable
  int lawnSortColumnIndexRange;

  @observable
  String lawnSortColumnNameRange;

  @observable
  bool lawnSortAscRange;

  @observable
  List<LawnStore> lawnStoreRangeList = ObservableList<LawnStore>();

  @computed
  int get lawnTableForRangeItemsRangeStart => nextPageCounterForLawnRange * lawnQueryLimit + 1;

  @computed
  int get lawnTableForRangeItemsRangeEnd => lawnTableForRangeItemsRangeStart - 1 + lawnStoreRangeList.length;

  @computed
  bool get nextButtonEnableForLawnRange => lawnStoreRangeList.length == lawnQueryLimit && !nextPageIsEmptyForLawnRange;

  @observable
  int nextPageCounterForLawnRange = 0;

  @computed
  bool get previousButtonEnableForLawnRange => nextPageCounterForLawnRange > 0;

  @observable
  bool nextPageIsEmptyForLawnRange = false;

  @action
  void lawnSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (lawnSortColumnIndexRange != sortColumnIndex) {
      lawnSortAscRange = true;
    } else {
      lawnSortAscRange = !lawnSortAscRange;
    }

    lawnSortColumnIndexRange = sortColumnIndex;
    lawnSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditLawnRange',
      sortColumnIndex: lawnSortColumnIndexRange,
      sortColumnName: lawnSortColumnNameRange,
      sortAsc: lawnSortAscRange,
    );

    getRangeForLawn(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<LawnStore>> getRangeForLawn(GardenInfoStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForLawnRange = 0;
      }

      gardenInfoLawnStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRangeOfLawnToUpdate(
        ownerStore,
        sortColumn: lawnSortColumnNameRange,
        sortAscending: lawnSortAscRange,
        queryLimit: queryLimit ?? lawnQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? lawnStoreRangeList.last : lawnStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<LawnStore> nextItemsList = await gardenInfoLawnStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForLawnRange = true;
        return lawnStoreRangeList;
      }

      nextPageIsEmptyForLawnRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForLawnRange++;
        } else {
          nextPageCounterForLawnRange--;
        }
      }

      lawnStoreRangeList.clear();
      lawnStoreRangeList.addAll(nextItemsList);
      return lawnStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of lawn";
      throw error;
    }
  }

  @observable
  int welcomeFlowerQueryLimit = 5; // For judo link setter dialog

  // WelcomeFlower range actions

  @observable
  ObservableFuture gardenInfoWelcomeFlowerStoreRangeFuture;

  @observable
  int welcomeFlowerSortColumnIndexRange;

  @observable
  String welcomeFlowerSortColumnNameRange;

  @observable
  bool welcomeFlowerSortAscRange;

  @observable
  List<FlowerInfoStore> welcomeFlowerStoreRangeList = ObservableList<FlowerInfoStore>();

  @computed
  int get welcomeFlowerTableForRangeItemsRangeStart => nextPageCounterForWelcomeFlowerRange * welcomeFlowerQueryLimit + 1;

  @computed
  int get welcomeFlowerTableForRangeItemsRangeEnd => welcomeFlowerTableForRangeItemsRangeStart - 1 + welcomeFlowerStoreRangeList.length;

  @computed
  bool get nextButtonEnableForWelcomeFlowerRange => welcomeFlowerStoreRangeList.length == welcomeFlowerQueryLimit && !nextPageIsEmptyForWelcomeFlowerRange;

  @observable
  int nextPageCounterForWelcomeFlowerRange = 0;

  @computed
  bool get previousButtonEnableForWelcomeFlowerRange => nextPageCounterForWelcomeFlowerRange > 0;

  @observable
  bool nextPageIsEmptyForWelcomeFlowerRange = false;

  @action
  void welcomeFlowerSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (welcomeFlowerSortColumnIndexRange != sortColumnIndex) {
      welcomeFlowerSortAscRange = true;
    } else {
      welcomeFlowerSortAscRange = !welcomeFlowerSortAscRange;
    }

    welcomeFlowerSortColumnIndexRange = sortColumnIndex;
    welcomeFlowerSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditWelcomeFlowerRange',
      sortColumnIndex: welcomeFlowerSortColumnIndexRange,
      sortColumnName: welcomeFlowerSortColumnNameRange,
      sortAsc: welcomeFlowerSortAscRange,
    );

    getRangeForWelcomeFlower(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<FlowerInfoStore>> getRangeForWelcomeFlower(GardenInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForWelcomeFlowerRange = 0;
      }

      gardenInfoWelcomeFlowerStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRangeOfWelcomeFlowerToUpdate(
        ownerStore,
        sortColumn: welcomeFlowerSortColumnNameRange,
        sortAscending: welcomeFlowerSortAscRange,
        queryLimit: queryLimit ?? welcomeFlowerQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? welcomeFlowerStoreRangeList.last : welcomeFlowerStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FlowerInfoStore> nextItemsList = await gardenInfoWelcomeFlowerStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForWelcomeFlowerRange = true;
        return welcomeFlowerStoreRangeList;
      }

      nextPageIsEmptyForWelcomeFlowerRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForWelcomeFlowerRange++;
        } else {
          nextPageCounterForWelcomeFlowerRange--;
        }
      }

      welcomeFlowerStoreRangeList.clear();
      welcomeFlowerStoreRangeList.addAll(nextItemsList);
      return welcomeFlowerStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of welcomeFlower";
      throw error;
    }
  }

  // Daisies embedded table order

  @observable
  int daisiesSortColumnIndex;

  @observable
  String daisiesSortColumnName;

  @observable
  bool daisiesSortAsc;

  @observable
  Comparator daisiesSortCompare;

  @action
  void daisiesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenInfoStore store) {
    if (daisiesSortColumnIndex != sortColumnIndex) {
      daisiesSortAsc = true;
    } else {
      daisiesSortAsc = !daisiesSortAsc;
    }
    daisiesSortColumnIndex = sortColumnIndex;
    daisiesSortColumnName = sortColumnName;
    daisiesSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditDaisies',
      sortColumnIndex: daisiesSortColumnIndex,
      sortColumnName: daisiesSortColumnName,
      sortAsc: daisiesSortAsc,
    );

    store.daisies.sort(sortCompare);
  }

  // Daisies aggregation actions

  @observable
  ObservableFuture gardenInfoDaisiesStoreFuture;

  // DelicateFlowers embedded table order

  @observable
  int delicateFlowersSortColumnIndex;

  @observable
  String delicateFlowersSortColumnName;

  @observable
  bool delicateFlowersSortAsc;

  @observable
  Comparator delicateFlowersSortCompare;

  @action
  void delicateFlowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenInfoStore store) {
    if (delicateFlowersSortColumnIndex != sortColumnIndex) {
      delicateFlowersSortAsc = true;
    } else {
      delicateFlowersSortAsc = !delicateFlowersSortAsc;
    }
    delicateFlowersSortColumnIndex = sortColumnIndex;
    delicateFlowersSortColumnName = sortColumnName;
    delicateFlowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditDelicateFlowers',
      sortColumnIndex: delicateFlowersSortColumnIndex,
      sortColumnName: delicateFlowersSortColumnName,
      sortAsc: delicateFlowersSortAsc,
    );

    store.delicateFlowers.sort(sortCompare);
  }

  // Flowers embedded table order

  @observable
  int flowersSortColumnIndex;

  @observable
  String flowersSortColumnName;

  @observable
  bool flowersSortAsc;

  @observable
  Comparator flowersSortCompare;

  @action
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenInfoStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers aggregation actions

  @observable
  ObservableFuture gardenInfoFlowersStoreFuture;

  // Gnome embedded table order

  // Gnome aggregation actions

  @observable
  ObservableFuture gardenInfoGnomeStoreFuture;

  // Lawn embedded table order

  // Lawn aggregation actions

  @observable
  ObservableFuture gardenInfoLawnStoreFuture;

  @action
  Future<void> setLawn(GardenInfoStore ownerStore, LawnStore selectedStore) async {
    try {
      ownerStore.lawn = selectedStore;
    } on ApiException catch (error) {
      errorMessage = "Could not set lawn";
      throw error;
    }
  }

  @action
  Future<void> unsetLawn(GardenInfoStore ownerStore) async {
    try {
      ownerStore.lawn = null;
    } on ApiException catch (error) {
      errorMessage = "Could not unset lawn";
      throw error;
    }
  }

  // RedFlowers embedded table order

  @observable
  int redFlowersSortColumnIndex;

  @observable
  String redFlowersSortColumnName;

  @observable
  bool redFlowersSortAsc;

  @observable
  Comparator redFlowersSortCompare;

  @action
  void redFlowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenInfoStore store) {
    if (redFlowersSortColumnIndex != sortColumnIndex) {
      redFlowersSortAsc = true;
    } else {
      redFlowersSortAsc = !redFlowersSortAsc;
    }
    redFlowersSortColumnIndex = sortColumnIndex;
    redFlowersSortColumnName = sortColumnName;
    redFlowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditRedFlowers',
      sortColumnIndex: redFlowersSortColumnIndex,
      sortColumnName: redFlowersSortColumnName,
      sortAsc: redFlowersSortAsc,
    );

    store.redFlowers.sort(sortCompare);
  }

  // RedFlowers aggregation actions

  @observable
  ObservableFuture gardenInfoRedFlowersStoreFuture;

  // WelcomeFlower embedded table order

  // WorkingEquipment embedded table order

  @observable
  int workingEquipmentSortColumnIndex;

  @observable
  String workingEquipmentSortColumnName;

  @observable
  bool workingEquipmentSortAsc;

  @observable
  Comparator workingEquipmentSortCompare;

  @action
  void workingEquipmentSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenInfoStore store) {
    if (workingEquipmentSortColumnIndex != sortColumnIndex) {
      workingEquipmentSortAsc = true;
    } else {
      workingEquipmentSortAsc = !workingEquipmentSortAsc;
    }
    workingEquipmentSortColumnIndex = sortColumnIndex;
    workingEquipmentSortColumnName = sortColumnName;
    workingEquipmentSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersActorGardensEditWorkingEquipment',
      sortColumnIndex: workingEquipmentSortColumnIndex,
      sortColumnName: workingEquipmentSortColumnName,
      sortAsc: workingEquipmentSortAsc,
    );

    store.workingEquipment.sort(sortCompare);
  }

  // WorkingEquipment aggregation actions

  @observable
  ObservableFuture gardenInfoWorkingEquipmentStoreFuture;

  @action
  Future<List<EquipmentStore>> addWorkingEquipment(GardenInfoStore ownerStore, List<EquipmentStore> selectedStore) async {
    try {
      ownerStore.workingEquipment.addAll(selectedStore);
      return ownerStore.workingEquipment;
    } on ApiException catch (error) {
      errorMessage = "Could not add workingEquipment";
      throw error;
    }
  }

  @action
  Future<void> removeWorkingEquipment(GardenInfoStore ownerStore, EquipmentStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.workingEquipment.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove workingEquipment";
      throw error;
    }
  }

  @action
  Future<void> setWorkingEquipment(GardenInfoStore ownerStore, List<EquipmentStore> selectedStore) async {
    try {
      ownerStore.workingEquipment = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set workingEquipment";
      throw error;
    }
  }
}

class ActorGardensUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final GardenInfoStore targetStore;

  const ActorGardensUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorGardensUpdatePageState(targetStore: targetStore);
}

class _ActorGardensUpdatePageState extends State<ActorGardensUpdatePage> {
  final GardenInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorGardensUpdatePageStore pageStore = ActorGardensUpdatePageStore();
  final ActorGardensUpdateConfig pageConfig = ActorGardensUpdateConfig();
  ActorGardensUpdatePageActions pageActions;

  _ActorGardensUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    SortSettings lawnLinkRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditLawnRange',
      sortColumnIndex: pageConfig.lawnTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.lawnTableConfig.sortColumnName,
      sortAsc: pageConfig.lawnTableConfig.sortAsc,
    );

    pageStore.lawnSortColumnIndexRange = lawnLinkRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.lawnSortColumnNameRange = lawnLinkRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.lawnSortAscRange = lawnLinkRangeSortSettings.sortAsc;

    /// Rangeable (table) sorting variables init with default values
    SortSettings delicateFlowersTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditDelicateFlowersRange',
      sortColumnIndex: pageConfig.delicateFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.delicateFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.delicateFlowersTableConfig.sortAsc,
    );

    pageStore.delicateFlowersSortColumnIndexRange = delicateFlowersTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.delicateFlowersSortColumnNameRange = delicateFlowersTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.delicateFlowersSortAscRange = delicateFlowersTableRangeSortSettings.sortAsc;

    /// Rangeable (table) sorting variables init with default values
    SortSettings workingEquipmentTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditWorkingEquipmentRange',
      sortColumnIndex: pageConfig.workingEquipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.workingEquipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.workingEquipmentTableConfig.sortAsc,
    );

    pageStore.workingEquipmentSortColumnIndexRange = workingEquipmentTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.workingEquipmentSortColumnNameRange = workingEquipmentTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.workingEquipmentSortAscRange = workingEquipmentTableRangeSortSettings.sortAsc;

    /// Aggregate table sorting variables init with default values
    SortSettings daisiesSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditDaisies',
      sortColumnIndex: pageConfig.daisiesTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.daisiesTableConfig.sortColumnName,
      sortAsc: pageConfig.daisiesTableConfig.sortAsc,
    );

    pageStore.daisiesSortColumnIndex = daisiesSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.daisiesSortColumnName = daisiesSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.daisiesSortAsc = daisiesSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings delicateFlowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditDelicateFlowers',
      sortColumnIndex: pageConfig.delicateFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.delicateFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.delicateFlowersTableConfig.sortAsc,
    );

    pageStore.delicateFlowersSortColumnIndex = delicateFlowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.delicateFlowersSortColumnName = delicateFlowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.delicateFlowersSortAsc = delicateFlowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings redFlowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditRedFlowers',
      sortColumnIndex: pageConfig.redFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.redFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.redFlowersTableConfig.sortAsc,
    );

    pageStore.redFlowersSortColumnIndex = redFlowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.redFlowersSortColumnName = redFlowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.redFlowersSortAsc = redFlowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings workingEquipmentSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensEditWorkingEquipment',
      sortColumnIndex: pageConfig.workingEquipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.workingEquipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.workingEquipmentTableConfig.sortAsc,
    );

    pageStore.workingEquipmentSortColumnIndex = workingEquipmentSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.workingEquipmentSortColumnName = workingEquipmentSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.workingEquipmentSortAsc = workingEquipmentSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorGardensUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardensUpdatePage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'id': GlobalKey(),
    'address': GlobalKey(),
    'pretty': GlobalKey(),
    'type': GlobalKey(),
    'lastMowingDate': GlobalKey(),
    'desiredType': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorGardensUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorGardensUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorGardensUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorGardensUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
