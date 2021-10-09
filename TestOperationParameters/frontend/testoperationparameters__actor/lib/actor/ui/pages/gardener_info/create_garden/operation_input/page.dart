//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.gardener_info.create_garden.operation_input;

class GardenerInfoCreateGardenOperationInputPageStore extends _GardenerInfoCreateGardenOperationInputPageStore
    with _$GardenerInfoCreateGardenOperationInputPageStore {}

abstract class _GardenerInfoCreateGardenOperationInputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState submitLoadingState;

  _GardenerInfoCreateGardenOperationInputPageStore() {
    submitLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  Function operationCall;

  @observable
  String errorMessage;

  @observable
  GardenPlanStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'desiredType': ErrorMessage(),
    'lastMowingDate': ErrorMessage(),
    'pretty': ErrorMessage(),
    'type': ErrorMessage(),
    'allFlowers': ErrorMessage(),
    'anyGnome': ErrorMessage(),
    'flowers': ErrorMessage(),
    'gnome': ErrorMessage(),
  }.asObservable();

  @action
  Future<GardenPlanStore> getDefaults() async {
    try {
      return await _actorRepository.testOperationParametersGardenPlanDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @observable
  int allFlowersQueryLimit = (3.0 - 2).round();

  // AllFlowers embedded table paging

  @computed
  int get allFlowersTableItemsRangeStart => allFlowersTablePageNumber * allFlowersQueryLimit + 1;

  @computed
  int get allFlowersTableItemsRangeEnd => allFlowersTableItemsRangeStart - 1 + allFlowersTablePagingList.length;

  @observable
  int allFlowersTablePageNumber = 0;

  @computed
  bool get allFlowersTablePreviousEnable => allFlowersTablePageNumber > 0;

  @computed
  bool get allFlowersTableNextEnable => (allFlowersTablePageNumber * allFlowersQueryLimit + allFlowersQueryLimit) < targetStore.allFlowers.length;

  @action
  void allFlowersTableNextPage() {
    if (allFlowersTableNextEnable) {
      allFlowersTablePageNumber++;
    }
  }

  @action
  void allFlowersTablePreviousPage() {
    if (allFlowersTablePreviousEnable) {
      allFlowersTablePageNumber--;
    }
  }

  @computed
  List<FlowerInfoStore> get allFlowersTablePagingList {
    int subListStart = allFlowersTablePageNumber * allFlowersQueryLimit;
    int subListEnd;
    if (allFlowersTableNextEnable) {
      subListEnd = subListStart + allFlowersQueryLimit;
    } else {
      subListEnd = targetStore.allFlowers.length;
    }
    return targetStore.allFlowers.sublist(subListStart, subListEnd);
  }

  // AllFlowers range actions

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
  ObservableFuture gardenPlanFlowersStoreRangeFuture;

  @observable
  int flowersSortColumnIndexRange;

  @observable
  String flowersSortColumnNameRange;

  @observable
  bool flowersSortAscRange;

  @observable
  List<FlowerInfoStore> flowersStoreRangeList = ObservableList<FlowerInfoStore>();

  @computed
  int get flowersTableForRangeItemsRangeStart => nextPageCounterForFlowersRange * flowersQueryLimit + 1;

  @computed
  int get flowersTableForRangeItemsRangeEnd => flowersTableForRangeItemsRangeStart - 1 + flowersStoreRangeList.length;

  @computed
  bool get nextButtonEnableForFlowersRange => flowersStoreRangeList.length == flowersQueryLimit && !nextPageIsEmptyForFlowersRange;

  @observable
  int nextPageCounterForFlowersRange = 0;

  @computed
  bool get previousButtonEnableForFlowersRange => nextPageCounterForFlowersRange > 0;

  @observable
  bool nextPageIsEmptyForFlowersRange = false;

  @action
  void flowersSetSortRange(GardenPlanStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (flowersSortColumnIndexRange != sortColumnIndex) {
      flowersSortAscRange = true;
    } else {
      flowersSortAscRange = !flowersSortAscRange;
    }

    flowersSortColumnIndexRange = sortColumnIndex;
    flowersSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersGardenerInfoCreateGardenInputFlowersRange',
      sortColumnIndex: flowersSortColumnIndexRange,
      sortColumnName: flowersSortColumnNameRange,
      sortAsc: flowersSortAscRange,
    );

    getRangeForFlowers(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<FlowerInfoStore>> getRangeForFlowers(GardenPlanStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForFlowersRange = 0;
      }

      gardenPlanFlowersStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenPlanRangeOfFlowersToCreate(
        ownerStore,
        sortColumn: flowersSortColumnNameRange,
        sortAscending: flowersSortAscRange,
        queryLimit: queryLimit ?? flowersQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? flowersStoreRangeList.last : flowersStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FlowerInfoStore> nextItemsList = await gardenPlanFlowersStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForFlowersRange = true;
        return flowersStoreRangeList;
      }

      nextPageIsEmptyForFlowersRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForFlowersRange++;
        } else {
          nextPageCounterForFlowersRange--;
        }
      }

      flowersStoreRangeList.clear();
      flowersStoreRangeList.addAll(nextItemsList);
      return flowersStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of flowers";
      throw error;
    }
  }

  @observable
  int anyGnomeQueryLimit = 5; // For judo link setter dialog

  // AnyGnome range actions

  @observable
  int gnomeQueryLimit = 5; // For judo link setter dialog

  // Gnome range actions

  @observable
  ObservableFuture gardenPlanGnomeStoreRangeFuture;

  @observable
  int gnomeSortColumnIndexRange;

  @observable
  String gnomeSortColumnNameRange;

  @observable
  bool gnomeSortAscRange;

  @observable
  List<GnomeInfoStore> gnomeStoreRangeList = ObservableList<GnomeInfoStore>();

  @computed
  int get gnomeTableForRangeItemsRangeStart => nextPageCounterForGnomeRange * gnomeQueryLimit + 1;

  @computed
  int get gnomeTableForRangeItemsRangeEnd => gnomeTableForRangeItemsRangeStart - 1 + gnomeStoreRangeList.length;

  @computed
  bool get nextButtonEnableForGnomeRange => gnomeStoreRangeList.length == gnomeQueryLimit && !nextPageIsEmptyForGnomeRange;

  @observable
  int nextPageCounterForGnomeRange = 0;

  @computed
  bool get previousButtonEnableForGnomeRange => nextPageCounterForGnomeRange > 0;

  @observable
  bool nextPageIsEmptyForGnomeRange = false;

  @action
  void gnomeSetSortRange(GardenPlanStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (gnomeSortColumnIndexRange != sortColumnIndex) {
      gnomeSortAscRange = true;
    } else {
      gnomeSortAscRange = !gnomeSortAscRange;
    }

    gnomeSortColumnIndexRange = sortColumnIndex;
    gnomeSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersGardenerInfoCreateGardenInputGnomeRange',
      sortColumnIndex: gnomeSortColumnIndexRange,
      sortColumnName: gnomeSortColumnNameRange,
      sortAsc: gnomeSortAscRange,
    );

    getRangeForGnome(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<GnomeInfoStore>> getRangeForGnome(GardenPlanStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForGnomeRange = 0;
      }

      gardenPlanGnomeStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenPlanRangeOfGnomeToCreate(
        ownerStore,
        sortColumn: gnomeSortColumnNameRange,
        sortAscending: gnomeSortAscRange,
        queryLimit: queryLimit ?? gnomeQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? gnomeStoreRangeList.last : gnomeStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<GnomeInfoStore> nextItemsList = await gardenPlanGnomeStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForGnomeRange = true;
        return gnomeStoreRangeList;
      }

      nextPageIsEmptyForGnomeRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForGnomeRange++;
        } else {
          nextPageCounterForGnomeRange--;
        }
      }

      gnomeStoreRangeList.clear();
      gnomeStoreRangeList.addAll(nextItemsList);
      return gnomeStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of gnome";
      throw error;
    }
  }

  // AllFlowers embedded table order

  @observable
  int allFlowersSortColumnIndex;

  @observable
  String allFlowersSortColumnName;

  @observable
  bool allFlowersSortAsc;

  @observable
  Comparator allFlowersSortCompare;

  @action
  void allFlowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenPlanStore store) {
    if (allFlowersSortColumnIndex != sortColumnIndex) {
      allFlowersSortAsc = true;
    } else {
      allFlowersSortAsc = !allFlowersSortAsc;
    }
    allFlowersSortColumnIndex = sortColumnIndex;
    allFlowersSortColumnName = sortColumnName;
    allFlowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersGardenerInfoCreateGardenInputAllFlowers',
      sortColumnIndex: allFlowersSortColumnIndex,
      sortColumnName: allFlowersSortColumnName,
      sortAsc: allFlowersSortAsc,
    );

    store.allFlowers.sort(sortCompare);
  }

  // AnyGnome embedded table order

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
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenPlanStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersGardenerInfoCreateGardenInputFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers input page transient actions

  @action
  Future<void> createFlowers(GardenPlanStore ownerStore, FlowerInfoStore targetStore) async {
    try {
      errorMessage = null;
      ownerStore.flowers.add(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create flowers";
      throw error;
    }
  }

  @action
  Future<void> deleteFlowersFlowerInfo(FlowerInfoStore targetStore, GardenPlanStore ownerStore) async {
    try {
      errorMessage = null;
      ownerStore.flowers.remove(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete flowerInfo";
      throw error;
    }
  }

  @action
  Future<FlowerInfoStore> updateFlowersFlowerInfo(FlowerInfoStore targetStore, GardenPlanStore ownerStore) async {
    try {
      errorMessage = null;
      return targetStore;
    } on ApiException catch (error) {
      errorMessage = "Could not update flowerInfo";
      throw error;
    }
  }

  // Gnome embedded table order

  // Gnome input page transient actions

  @action
  Future<void> createGnome(GardenPlanStore ownerStore, GnomeInfoStore targetStore) async {
    try {
      errorMessage = null;
      ownerStore.gnome = targetStore;
    } on ApiException catch (error) {
      errorMessage = "Could not create gnome";
      throw error;
    }
  }

  @action
  Future<void> deleteGnomeGnomeInfo(GnomeInfoStore targetStore, GardenPlanStore ownerStore) async {
    try {
      errorMessage = null;
      ownerStore.gnome = null;
    } on ApiException catch (error) {
      errorMessage = "Could not delete gnomeInfo";
      throw error;
    }
  }

  @action
  Future<GnomeInfoStore> updateGnomeGnomeInfo(GnomeInfoStore targetStore, GardenPlanStore ownerStore) async {
    try {
      errorMessage = null;
      return targetStore;
    } on ApiException catch (error) {
      errorMessage = "Could not update gnomeInfo";
      throw error;
    }
  }
}

class GardenerInfoCreateGardenOperationInputPage extends StatefulWidget {
  static const String title = 'Form - Create Garden';

  final Function operationCall;

  const GardenerInfoCreateGardenOperationInputPage({Key key, @required this.operationCall}) : super(key: key);

  @override
  _GardenerInfoCreateGardenOperationInputPageState createState() => _GardenerInfoCreateGardenOperationInputPageState(operationCall: operationCall);
}

class _GardenerInfoCreateGardenOperationInputPageState extends State<GardenerInfoCreateGardenOperationInputPage> {
  final GardenPlanStore targetStore = GardenPlanStore();

  final tableService = locator<TableService>();
  final GardenerInfoCreateGardenOperationInputPageStore pageStore = GardenerInfoCreateGardenOperationInputPageStore();
  final GardenerInfoCreateGardenOperationInputConfig pageConfig = GardenerInfoCreateGardenOperationInputConfig();
  GardenerInfoCreateGardenOperationInputPageActions pageActions;

  final Function operationCall;

  Future<GardenPlanStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _GardenerInfoCreateGardenOperationInputPageState({@required this.operationCall}) {
    pageStore.targetStore = targetStore;
    pageStore.operationCall = operationCall;

    /// Rangeable (link) sorting variables init with default values
    SortSettings gnomeLinkRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenerInfoCreateGardenInputGnomeRange',
      sortColumnIndex: pageConfig.gnomeTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.gnomeTableConfig.sortColumnName,
      sortAsc: pageConfig.gnomeTableConfig.sortAsc,
    );

    pageStore.gnomeSortColumnIndexRange = gnomeLinkRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.gnomeSortColumnNameRange = gnomeLinkRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.gnomeSortAscRange = gnomeLinkRangeSortSettings.sortAsc;

    /// Rangeable (table) sorting variables init with default values
    SortSettings flowersTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenerInfoCreateGardenInputFlowersRange',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndexRange = flowersTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnNameRange = flowersTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAscRange = flowersTableRangeSortSettings.sortAsc;

    final navigation = locator<NavigationState>();
    pageActions = GardenerInfoCreateGardenOperationInputPageActions(navigation, targetStore, pageStore, pageConfig);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenerInfoCreateGardenOperationInputPage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'address': GlobalKey(),
    'lastMowingDate': GlobalKey(),
    'type': GlobalKey(),
    'desiredType': GlobalKey(),
    'pretty': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenerInfoCreateGardenOperationInputMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenerInfoCreateGardenOperationInputTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenerInfoCreateGardenOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getGardenerInfoCreateGardenOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<GardenPlanStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.updateWith(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
