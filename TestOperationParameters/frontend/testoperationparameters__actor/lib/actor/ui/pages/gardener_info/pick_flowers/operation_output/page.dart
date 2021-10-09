//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.gardener_info.pick_flowers.operation_output;

class GardenerInfoPickFlowersOperationOutputPageStore extends _GardenerInfoPickFlowersOperationOutputPageStore
    with _$GardenerInfoPickFlowersOperationOutputPageStore {}

abstract class _GardenerInfoPickFlowersOperationOutputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;

  _GardenerInfoPickFlowersOperationOutputPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.flowers != null)
      targetStore.flowers.sort(GardenerInfoPickFlowersOperationOutputPageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  BouquetStore targetStore;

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
  List<FlowerStore> get flowersTablePagingList {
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
  int decorationQueryLimit = 5; // For judo link setter dialog

  // Decoration range actions

  // Decoration embedded table order

  // Decoration aggregation actions

  @observable
  ObservableFuture bouquetDecorationStoreFuture;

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
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, BouquetStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersGardenerInfoPickFlowersOutputFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers aggregation actions

  @observable
  ObservableFuture bouquetFlowersStoreFuture;

  //OPERATIONS
}

class GardenerInfoPickFlowersOperationOutputPage extends StatefulWidget {
  static const String title = 'View - Pick Flowers';

  final BouquetStore targetStore;

  const GardenerInfoPickFlowersOperationOutputPage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenerInfoPickFlowersOperationOutputPageState(targetStore: targetStore);
}

class _GardenerInfoPickFlowersOperationOutputPageState extends State<GardenerInfoPickFlowersOperationOutputPage> {
  final BouquetStore targetStore;

  final tableService = locator<TableService>();
  final GardenerInfoPickFlowersOperationOutputPageStore pageStore = GardenerInfoPickFlowersOperationOutputPageStore();
  final GardenerInfoPickFlowersOperationOutputConfig pageConfig = GardenerInfoPickFlowersOperationOutputConfig();
  GardenerInfoPickFlowersOperationOutputPageActions pageActions;

  _GardenerInfoPickFlowersOperationOutputPageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenerInfoPickFlowersOutputFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = GardenerInfoPickFlowersOperationOutputPageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenerInfoPickFlowersOperationOutputPage.title) + ' - ${targetStore.pretty}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenerInfoPickFlowersOperationOutputMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenerInfoPickFlowersOperationOutputTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenerInfoPickFlowersOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getGardenerInfoPickFlowersOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
