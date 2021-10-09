//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.bouquet.origin.view;

class BouquetOriginViewPageStore extends _BouquetOriginViewPageStore with _$BouquetOriginViewPageStore {}

abstract class _BouquetOriginViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _BouquetOriginViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.flowers != null)
      targetStore.flowers.sort(BouquetOriginViewPageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  GardenStore targetStore;

  @action
  Future<void> refreshGarden(GardenStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGardenGetByIdentifier(
        targetStore,
        mask: '{lastMowingDate,id,pretty,address,type,gnome{hatColour},flowers{colour,type}}',
      ));

      targetStore.extraGnome = await _actorRepository.testOperationParametersGardenExtraGnomeGet(targetStore, mask: '{}');
      targetStore.firstWorkingEquipment = await _actorRepository.testOperationParametersGardenFirstWorkingEquipmentGet(targetStore, mask: '{}');
      targetStore.lawn = await _actorRepository.testOperationParametersGardenLawnGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Garden";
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
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, GardenStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersBouquetOriginViewFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers aggregation actions

  @observable
  ObservableFuture gardenFlowersStoreFuture;

  @action
  Future<void> createFlowers(GardenStore ownerStore, FlowerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenFlowersCreate(ownerStore, targetStore);
      refreshGarden(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create flowers";
      throw error;
    }
  }

  @action
  Future<void> deleteFlowersFlower(FlowerStore targetStore, GardenStore ownerStore) async {
    try {
      await _actorRepository.testOperationParametersFlowerDelete(targetStore);
      refreshGarden(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete flower";
      throw error;
    }
  }

  @action
  Future<void> updateFlowersFlower(FlowerStore targetStore, GardenStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFlowerUpdate(targetStore);
      await refreshGarden(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update flower";
      throw error;
    }
  }

  // Gnome embedded table order

  // Gnome aggregation actions

  @observable
  ObservableFuture gardenGnomeStoreFuture;

//OPERATIONS
}

class BouquetOriginViewPage extends StatefulWidget {
  static const String title = 'View';

  final GardenStore targetStore;
  final BouquetStore ownerStore;

  const BouquetOriginViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BouquetOriginViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BouquetOriginViewPageState extends State<BouquetOriginViewPage> {
  GardenStore targetStore;
  final BouquetStore ownerStore;

  final tableService = locator<TableService>();
  final BouquetOriginViewPageStore pageStore = BouquetOriginViewPageStore();
  final BouquetOriginViewConfig pageConfig = BouquetOriginViewConfig();
  BouquetOriginViewPageActions pageActions;

  _BouquetOriginViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersBouquetOriginViewFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716

    pageStore.targetStore = targetStore;
    pageActions = BouquetOriginViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGarden(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BouquetOriginViewPage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBouquetOriginViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBouquetOriginViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBouquetOriginViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBouquetOriginViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
