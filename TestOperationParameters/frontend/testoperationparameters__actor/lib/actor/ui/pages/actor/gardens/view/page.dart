//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardens.view;

class ActorGardensViewPageStore extends _ActorGardensViewPageStore with _$ActorGardensViewPageStore {}

abstract class _ActorGardensViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorGardensViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.daisies != null)
      targetStore.daisies.sort(ActorGardensViewPageStoreSortComparator.getDaisiesSortComparator(daisiesSortColumnIndex, daisiesSortAsc));
    if (targetStore.delicateFlowers != null)
      targetStore.delicateFlowers
          .sort(ActorGardensViewPageStoreSortComparator.getDelicateFlowersSortComparator(delicateFlowersSortColumnIndex, delicateFlowersSortAsc));
    if (targetStore.flowers != null)
      targetStore.flowers.sort(ActorGardensViewPageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
    if (targetStore.redFlowers != null)
      targetStore.redFlowers.sort(ActorGardensViewPageStoreSortComparator.getRedFlowersSortComparator(redFlowersSortColumnIndex, redFlowersSortAsc));
    if (targetStore.workingEquipment != null)
      targetStore.workingEquipment
          .sort(ActorGardensViewPageStoreSortComparator.getWorkingEquipmentSortComparator(workingEquipmentSortColumnIndex, workingEquipmentSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  GardenInfoStore targetStore;

  @action
  Future<void> refreshGardenInfo(GardenInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGardenInfoGetByIdentifier(
        targetStore,
        mask:
            '{id,address,pretty,type,lastMowingDate,desiredType,lawn{address},workingEquipment{name,idNumber,damaged},gnome{hatColour},welcomeFlower{type},delicateFlowers{type,colour},daisies{type,colour},redFlowers{type,colour},flowers{type,colour}}',
      ));

      targetStore.extraGnome = await _actorRepository.testOperationParametersGardenInfoExtraGnomeGet(targetStore, mask: '{}');
      targetStore.firstWorkingEquipment = await _actorRepository.testOperationParametersGardenInfoFirstWorkingEquipmentGet(targetStore, mask: '{}');
      targetStore.oneDaisy = await _actorRepository.testOperationParametersGardenInfoOneDaisyGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::GardenInfo";
      throw error;
    }
  }

  @action
  Future<void> updateGardenInfo(GardenInfoStore newTargetStore, GardenInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoUpdate(newTargetStore);
      await refreshGardenInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::GardenInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteGardenInfo(GardenInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete gardens";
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
      'TestOperationParametersActorGardensViewDaisies',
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
      'TestOperationParametersActorGardensViewDelicateFlowers',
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
      'TestOperationParametersActorGardensViewFlowers',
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
      'TestOperationParametersActorGardensViewRedFlowers',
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
      'TestOperationParametersActorGardensViewWorkingEquipment',
      sortColumnIndex: workingEquipmentSortColumnIndex,
      sortColumnName: workingEquipmentSortColumnName,
      sortAsc: workingEquipmentSortAsc,
    );

    store.workingEquipment.sort(sortCompare);
  }

  // WorkingEquipment aggregation actions

  @observable
  ObservableFuture gardenInfoWorkingEquipmentStoreFuture;

//OPERATIONS
}

class ActorGardensViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorGardensViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorGardensViewPageState(idParam: idParam);
}

class _ActorGardensViewPageState extends State<ActorGardensViewPage> {
  final String idParam;
  GardenInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorGardensViewPageStore pageStore = ActorGardensViewPageStore();
  final ActorGardensViewConfig pageConfig = ActorGardensViewConfig();
  ActorGardensViewPageActions pageActions;

  _ActorGardensViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings daisiesSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensViewDaisies',
      sortColumnIndex: pageConfig.daisiesTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.daisiesTableConfig.sortColumnName,
      sortAsc: pageConfig.daisiesTableConfig.sortAsc,
    );

    pageStore.daisiesSortColumnIndex = daisiesSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.daisiesSortColumnName = daisiesSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.daisiesSortAsc = daisiesSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings delicateFlowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensViewDelicateFlowers',
      sortColumnIndex: pageConfig.delicateFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.delicateFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.delicateFlowersTableConfig.sortAsc,
    );

    pageStore.delicateFlowersSortColumnIndex = delicateFlowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.delicateFlowersSortColumnName = delicateFlowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.delicateFlowersSortAsc = delicateFlowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensViewFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings redFlowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensViewRedFlowers',
      sortColumnIndex: pageConfig.redFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.redFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.redFlowersTableConfig.sortAsc,
    );

    pageStore.redFlowersSortColumnIndex = redFlowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.redFlowersSortColumnName = redFlowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.redFlowersSortAsc = redFlowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings workingEquipmentSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersActorGardensViewWorkingEquipment',
      sortColumnIndex: pageConfig.workingEquipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.workingEquipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.workingEquipmentTableConfig.sortAsc,
    );

    pageStore.workingEquipmentSortColumnIndex = workingEquipmentSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.workingEquipmentSortColumnName = workingEquipmentSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.workingEquipmentSortAsc = workingEquipmentSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = GardenInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorGardensViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshGardenInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardensViewPage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorGardensViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorGardensViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorGardensViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorGardensViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
