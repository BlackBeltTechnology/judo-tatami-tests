//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.florist_info.decorate_garden.operation_output;

class FloristInfoDecorateGardenOperationOutputPageStore extends _FloristInfoDecorateGardenOperationOutputPageStore
    with _$FloristInfoDecorateGardenOperationOutputPageStore {}

abstract class _FloristInfoDecorateGardenOperationOutputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;

  _FloristInfoDecorateGardenOperationOutputPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.equipment != null)
      targetStore.equipment
          .sort(FloristInfoDecorateGardenOperationOutputPageStoreSortComparator.getEquipmentSortComparator(equipmentSortColumnIndex, equipmentSortAsc));
    if (targetStore.flowers != null)
      targetStore.flowers
          .sort(FloristInfoDecorateGardenOperationOutputPageStoreSortComparator.getFlowersSortComparator(flowersSortColumnIndex, flowersSortAsc));
    if (targetStore.redFlowers != null)
      targetStore.redFlowers
          .sort(FloristInfoDecorateGardenOperationOutputPageStoreSortComparator.getRedFlowersSortComparator(redFlowersSortColumnIndex, redFlowersSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  FlowerGardenStore targetStore;

  @observable
  ObservableFuture outputStoreFuture;

  @observable
  int equipmentQueryLimit = (3.0 - 2).round();

  // Equipment embedded table paging

  @computed
  int get equipmentTableItemsRangeStart => equipmentTablePageNumber * equipmentQueryLimit + 1;

  @computed
  int get equipmentTableItemsRangeEnd => equipmentTableItemsRangeStart - 1 + equipmentTablePagingList.length;

  @observable
  int equipmentTablePageNumber = 0;

  @computed
  bool get equipmentTablePreviousEnable => equipmentTablePageNumber > 0;

  @computed
  bool get equipmentTableNextEnable => (equipmentTablePageNumber * equipmentQueryLimit + equipmentQueryLimit) < targetStore.equipment.length;

  @action
  void equipmentTableNextPage() {
    if (equipmentTableNextEnable) {
      equipmentTablePageNumber++;
    }
  }

  @action
  void equipmentTablePreviousPage() {
    if (equipmentTablePreviousEnable) {
      equipmentTablePageNumber--;
    }
  }

  @computed
  List<EquipmentStore> get equipmentTablePagingList {
    int subListStart = equipmentTablePageNumber * equipmentQueryLimit;
    int subListEnd;
    if (equipmentTableNextEnable) {
      subListEnd = subListStart + equipmentQueryLimit;
    } else {
      subListEnd = targetStore.equipment.length;
    }
    return targetStore.equipment.sublist(subListStart, subListEnd);
  }

  // Equipment range actions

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
  int extraGnomeQueryLimit = 5; // For judo link setter dialog

  // ExtraGnome range actions

  @observable
  int gnomeQueryLimit = 5; // For judo link setter dialog

  // Gnome range actions

  @observable
  int lawnQueryLimit = 5; // For judo link setter dialog

  // Lawn range actions

  // Equipment embedded table order

  @observable
  int equipmentSortColumnIndex;

  @observable
  String equipmentSortColumnName;

  @observable
  bool equipmentSortAsc;

  @observable
  Comparator equipmentSortCompare;

  @action
  void equipmentSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, FlowerGardenStore store) {
    if (equipmentSortColumnIndex != sortColumnIndex) {
      equipmentSortAsc = true;
    } else {
      equipmentSortAsc = !equipmentSortAsc;
    }
    equipmentSortColumnIndex = sortColumnIndex;
    equipmentSortColumnName = sortColumnName;
    equipmentSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersFloristInfoDecorateGardenOutputEquipment',
      sortColumnIndex: equipmentSortColumnIndex,
      sortColumnName: equipmentSortColumnName,
      sortAsc: equipmentSortAsc,
    );

    store.equipment.sort(sortCompare);
  }

  // Equipment aggregation actions

  @observable
  ObservableFuture flowerGardenEquipmentStoreFuture;

  // ExtraGnome embedded table order

  // ExtraGnome aggregation actions

  @observable
  ObservableFuture flowerGardenExtraGnomeStoreFuture;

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
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, FlowerGardenStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersFloristInfoDecorateGardenOutputFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers aggregation actions

  @observable
  ObservableFuture flowerGardenFlowersStoreFuture;

  // Gnome embedded table order

  // Gnome aggregation actions

  @observable
  ObservableFuture flowerGardenGnomeStoreFuture;

  // Lawn embedded table order

  // Lawn aggregation actions

  @observable
  ObservableFuture flowerGardenLawnStoreFuture;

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
  void redFlowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, FlowerGardenStore store) {
    if (redFlowersSortColumnIndex != sortColumnIndex) {
      redFlowersSortAsc = true;
    } else {
      redFlowersSortAsc = !redFlowersSortAsc;
    }
    redFlowersSortColumnIndex = sortColumnIndex;
    redFlowersSortColumnName = sortColumnName;
    redFlowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersFloristInfoDecorateGardenOutputRedFlowers',
      sortColumnIndex: redFlowersSortColumnIndex,
      sortColumnName: redFlowersSortColumnName,
      sortAsc: redFlowersSortAsc,
    );

    store.redFlowers.sort(sortCompare);
  }

  // RedFlowers aggregation actions

  @observable
  ObservableFuture flowerGardenRedFlowersStoreFuture;

  //OPERATIONS
}

class FloristInfoDecorateGardenOperationOutputPage extends StatefulWidget {
  static const String title = 'View - Decorate Garden';

  final FlowerGardenStore targetStore;

  const FloristInfoDecorateGardenOperationOutputPage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FloristInfoDecorateGardenOperationOutputPageState(targetStore: targetStore);
}

class _FloristInfoDecorateGardenOperationOutputPageState extends State<FloristInfoDecorateGardenOperationOutputPage> {
  final FlowerGardenStore targetStore;

  final tableService = locator<TableService>();
  final FloristInfoDecorateGardenOperationOutputPageStore pageStore = FloristInfoDecorateGardenOperationOutputPageStore();
  final FloristInfoDecorateGardenOperationOutputConfig pageConfig = FloristInfoDecorateGardenOperationOutputConfig();
  FloristInfoDecorateGardenOperationOutputPageActions pageActions;

  _FloristInfoDecorateGardenOperationOutputPageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Aggregate table sorting variables init with default values
    SortSettings equipmentSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersFloristInfoDecorateGardenOutputEquipment',
      sortColumnIndex: pageConfig.equipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.equipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.equipmentTableConfig.sortAsc,
    );

    pageStore.equipmentSortColumnIndex = equipmentSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.equipmentSortColumnName = equipmentSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.equipmentSortAsc = equipmentSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings flowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersFloristInfoDecorateGardenOutputFlowers',
      sortColumnIndex: pageConfig.flowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.flowersTableConfig.sortColumnName,
      sortAsc: pageConfig.flowersTableConfig.sortAsc,
    );

    pageStore.flowersSortColumnIndex = flowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.flowersSortColumnName = flowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.flowersSortAsc = flowersSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings redFlowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersFloristInfoDecorateGardenOutputRedFlowers',
      sortColumnIndex: pageConfig.redFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.redFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.redFlowersTableConfig.sortAsc,
    );

    pageStore.redFlowersSortColumnIndex = redFlowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.redFlowersSortColumnName = redFlowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.redFlowersSortAsc = redFlowersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = FloristInfoDecorateGardenOperationOutputPageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, FloristInfoDecorateGardenOperationOutputPage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFloristInfoDecorateGardenOperationOutputMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFloristInfoDecorateGardenOperationOutputTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFloristInfoDecorateGardenOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getFloristInfoDecorateGardenOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
