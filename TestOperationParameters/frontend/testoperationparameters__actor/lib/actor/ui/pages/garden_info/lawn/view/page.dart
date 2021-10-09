//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.lawn.view;

class GardenInfoLawnViewPageStore extends _GardenInfoLawnViewPageStore with _$GardenInfoLawnViewPageStore {}

abstract class _GardenInfoLawnViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoLawnViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.flowers != null)
      targetStore.flowers.sort(GardenInfoLawnViewPageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  LawnStore targetStore;

  @action
  Future<void> refreshLawn(LawnStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersLawnGetByIdentifier(
        targetStore,
        mask: '{address,lastMowingDate,purpose,id,gnome{hatColour},flowers{colour,type}}',
      ));

      targetStore.extraGnome = await _actorRepository.testOperationParametersLawnExtraGnomeGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Lawn";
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
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, LawnStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersGardenInfoLawnViewFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers aggregation actions

  @observable
  ObservableFuture lawnFlowersStoreFuture;

  @action
  Future<void> createFlowers(LawnStore ownerStore, FlowerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersLawnFlowersCreate(ownerStore, targetStore);
      refreshLawn(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create flowers";
      throw error;
    }
  }

  @action
  Future<void> deleteFlowersFlower(FlowerStore targetStore, LawnStore ownerStore) async {
    try {
      await _actorRepository.testOperationParametersFlowerDelete(targetStore);
      refreshLawn(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete flower";
      throw error;
    }
  }

  @action
  Future<void> updateFlowersFlower(FlowerStore targetStore, LawnStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFlowerUpdate(targetStore);
      await refreshLawn(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update flower";
      throw error;
    }
  }

  // Gnome embedded table order

  // Gnome aggregation actions

  @observable
  ObservableFuture lawnGnomeStoreFuture;

//OPERATIONS
}

class GardenInfoLawnViewPage extends StatefulWidget {
  static const String title = 'View';

  final LawnStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoLawnViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoLawnViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoLawnViewPageState extends State<GardenInfoLawnViewPage> {
  LawnStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoLawnViewPageStore pageStore = GardenInfoLawnViewPageStore();
  final GardenInfoLawnViewConfig pageConfig = GardenInfoLawnViewConfig();
  GardenInfoLawnViewPageActions pageActions;

  _GardenInfoLawnViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenInfoLawnViewFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoLawnViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshLawn(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoLawnViewPage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoLawnViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoLawnViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoLawnViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoLawnViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
