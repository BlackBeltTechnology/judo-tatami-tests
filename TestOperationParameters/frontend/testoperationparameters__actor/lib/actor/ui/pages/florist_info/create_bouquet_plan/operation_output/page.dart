//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.florist_info.create_bouquet_plan.operation_output;

class FloristInfoCreateBouquetPlanOperationOutputPageStore extends _FloristInfoCreateBouquetPlanOperationOutputPageStore
    with _$FloristInfoCreateBouquetPlanOperationOutputPageStore {}

abstract class _FloristInfoCreateBouquetPlanOperationOutputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;

  _FloristInfoCreateBouquetPlanOperationOutputPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.flowers != null)
      targetStore.flowers
          .sort(FloristInfoCreateBouquetPlanOperationOutputPageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
    if (targetStore.roses != null)
      targetStore.roses.sort(FloristInfoCreateBouquetPlanOperationOutputPageStoreSortComparator.getRosesSortComparator(rosesSortColumnIndex, rosesSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  BouquetPlanStore targetStore;

  @observable
  ObservableFuture outputStoreFuture;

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
  int rosesQueryLimit = (3.0 - 2).round();

  // Roses embedded table paging

  @computed
  int get rosesTableItemsRangeStart => rosesTablePageNumber * rosesQueryLimit + 1;

  @computed
  int get rosesTableItemsRangeEnd => rosesTableItemsRangeStart - 1 + rosesTablePagingList.length;

  @observable
  int rosesTablePageNumber = 0;

  @computed
  bool get rosesTablePreviousEnable => rosesTablePageNumber > 0;

  @computed
  bool get rosesTableNextEnable => (rosesTablePageNumber * rosesQueryLimit + rosesQueryLimit) < targetStore.roses.length;

  @action
  void rosesTableNextPage() {
    if (rosesTableNextEnable) {
      rosesTablePageNumber++;
    }
  }

  @action
  void rosesTablePreviousPage() {
    if (rosesTablePreviousEnable) {
      rosesTablePageNumber--;
    }
  }

  @computed
  List<FlowerInfoStore> get rosesTablePagingList {
    int subListStart = rosesTablePageNumber * rosesQueryLimit;
    int subListEnd;
    if (rosesTableNextEnable) {
      subListEnd = subListStart + rosesQueryLimit;
    } else {
      subListEnd = targetStore.roses.length;
    }
    return targetStore.roses.sublist(subListStart, subListEnd);
  }

  // Roses range actions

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
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, BouquetPlanStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersFloristInfoCreateBouquetPlanOutputFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Roses embedded table order

  @observable
  int rosesSortColumnIndex;

  @observable
  String rosesSortColumnName;

  @observable
  bool rosesSortAsc;

  @observable
  Comparator rosesSortCompare;

  @action
  void rosesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, BouquetPlanStore store) {
    if (rosesSortColumnIndex != sortColumnIndex) {
      rosesSortAsc = true;
    } else {
      rosesSortAsc = !rosesSortAsc;
    }
    rosesSortColumnIndex = sortColumnIndex;
    rosesSortColumnName = sortColumnName;
    rosesSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersFloristInfoCreateBouquetPlanOutputRoses',
      sortColumnIndex: rosesSortColumnIndex,
      sortColumnName: rosesSortColumnName,
      sortAsc: rosesSortAsc,
    );

    store.roses.sort(sortCompare);
  }

  // Roses aggregation actions

  @observable
  ObservableFuture bouquetPlanRosesStoreFuture;

  //OPERATIONS
}

class FloristInfoCreateBouquetPlanOperationOutputPage extends StatefulWidget {
  static const String title = 'View - Create Bouquet Plan';

  final BouquetPlanStore targetStore;

  const FloristInfoCreateBouquetPlanOperationOutputPage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FloristInfoCreateBouquetPlanOperationOutputPageState(targetStore: targetStore);
}

class _FloristInfoCreateBouquetPlanOperationOutputPageState extends State<FloristInfoCreateBouquetPlanOperationOutputPage> {
  final BouquetPlanStore targetStore;

  final tableService = locator<TableService>();
  final FloristInfoCreateBouquetPlanOperationOutputPageStore pageStore = FloristInfoCreateBouquetPlanOperationOutputPageStore();
  final FloristInfoCreateBouquetPlanOperationOutputConfig pageConfig = FloristInfoCreateBouquetPlanOperationOutputConfig();
  FloristInfoCreateBouquetPlanOperationOutputPageActions pageActions;

  _FloristInfoCreateBouquetPlanOperationOutputPageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersFloristInfoCreateBouquetPlanOutputFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings rosesSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersFloristInfoCreateBouquetPlanOutputRoses',
      sortColumnIndex: pageConfig.rosesTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.rosesTableConfig.sortColumnName,
      sortAsc: pageConfig.rosesTableConfig.sortAsc,
    );

    pageStore.rosesSortColumnIndex = rosesSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.rosesSortColumnName = rosesSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.rosesSortAsc = rosesSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = FloristInfoCreateBouquetPlanOperationOutputPageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(
          AppLocalizations.of(context).lookUpValue(context, FloristInfoCreateBouquetPlanOperationOutputPage.title) + ' - ${targetStore.wrapperColour}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFloristInfoCreateBouquetPlanOperationOutputMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFloristInfoCreateBouquetPlanOperationOutputTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFloristInfoCreateBouquetPlanOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getFloristInfoCreateBouquetPlanOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
