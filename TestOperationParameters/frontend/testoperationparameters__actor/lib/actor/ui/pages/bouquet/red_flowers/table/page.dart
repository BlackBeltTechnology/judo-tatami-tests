//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.bouquet.red_flowers.table;

class BouquetRedFlowersTablePageStore extends _BouquetRedFlowersTablePageStore with _$BouquetRedFlowersTablePageStore {}

abstract class _BouquetRedFlowersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _BouquetRedFlowersTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  FlowerStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'colour', attributeLabel: 'colour', filterType: FilterType.string),
    FilterStore(attributeName: 'type', attributeLabel: 'type', filterType: FilterType.enumeration, enumValues: TypesFlowerType.values),
  ];

  final String mask = '{colour,type}';

  bool filtersHorizontalOrientation = true;

  void setFiltersHorizontalOrientation(bool horizontal) {
    filtersHorizontalOrientation = horizontal;
  }

  @observable
  int pageMaxCol = 12;

  @action
  void setPageMaxCol(int maxCol) {
    pageMaxCol = maxCol;
  }

  @computed
  int get getPlusRowSize {
    if (availableFilterList.isEmpty) {
      return 0;
    }

    if (!filtersHorizontalOrientation) {
      return availableFilterList.length;
    }

    if (availableFilterList.length % (pageMaxCol / 4) == 0) {
      return (availableFilterList.length / (pageMaxCol / 4)).round();
    } else {
      return (availableFilterList.length / (pageMaxCol / 4)).truncate() + 1;
    }
  }

  @observable
  ObservableList<FilterStore> availableFilterList = <FilterStore>[].asObservable();

  @action
  void addNewFilter(FilterStore newFilterStore) => availableFilterList.add(FilterStore.clone(newFilterStore));

  @observable
  int redFlowersQueryLimit = (12.0 - 2).round();

  @action
  void setRedFlowersQueryLimit(double queryLimit) {
    redFlowersQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * redFlowersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int redFlowersSortColumnIndex;

  @observable
  String redFlowersSortColumnName;

  @observable
  bool redFlowersSortAsc;

  @action
  void redFlowersSetSort(BouquetStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (redFlowersSortColumnIndex != sortColumnIndex) {
      redFlowersSortAsc = true;
    } else {
      redFlowersSortAsc = !redFlowersSortAsc;
    }

    redFlowersSortColumnIndex = sortColumnIndex;
    redFlowersSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersBouquetRedFlowersTableRedFlowers',
      sortColumnIndex: redFlowersSortColumnIndex,
      sortColumnName: redFlowersSortColumnName,
      sortAsc: redFlowersSortAsc,
    );
    getRedFlowers(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture bouquetRedFlowersStoreFuture;

  @action
  Future<List<FlowerStore>> getRedFlowers(BouquetStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      bouquetRedFlowersStoreFuture = ObservableFuture(_actorRepository.testOperationParametersBouquetRedFlowersList(
        ownerStore,
        sortColumn: redFlowersSortColumnName,
        sortAscending: redFlowersSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? redFlowersQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.redFlowers.last : ownerStore.redFlowers.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<FlowerStore> nextItemsList = await bouquetRedFlowersStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.redFlowers;
      }

      nextButtonEnable = true && nextItemsList.length >= redFlowersQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.redFlowers.clear();
      ownerStore.redFlowers.addAll(nextItemsList);

      return ownerStore.redFlowers;
    } on ApiException catch (error) {
      errorMessage = "Could not load redFlowers";
      throw error;
    }
  }

  // RedFlowers range actions

  @action
  Future<void> deleteFlower(FlowerStore targetStore, BouquetStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFlowerDelete(targetStore);
      getRedFlowers(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOperationParameters::Flower";
      throw error;
    }
  }

  @action
  Future<void> updateFlower(BouquetStore ownerStore, FlowerStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFlowerUpdate(newTargetStore);
      await getRedFlowers(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::Flower";
      throw error;
    }
  }
}

class BouquetRedFlowersTablePage extends StatefulWidget {
  static const String title = 'Table - Red Flowers';

  final BouquetStore ownerStore;

  const BouquetRedFlowersTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BouquetRedFlowersTablePageState(ownerStore: ownerStore);
}

class _BouquetRedFlowersTablePageState extends State<BouquetRedFlowersTablePage> {
  final BouquetStore ownerStore;

  final tableService = locator<TableService>();
  final BouquetRedFlowersTablePageStore pageStore = BouquetRedFlowersTablePageStore();
  final BouquetRedFlowersTableConfig pageConfig = BouquetRedFlowersTableConfig();
  BouquetRedFlowersTablePageActions pageActions;

  _BouquetRedFlowersTablePageState({@required this.ownerStore}) {
    if (pageConfig.redFlowersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.redFlowersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.redFlowersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.redFlowersTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.redFlowersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings redFlowersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersBouquetRedFlowersTableRedFlowers',
      sortColumnIndex: pageConfig.redFlowersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.redFlowersTableConfig.sortColumnName,
      sortAsc: pageConfig.redFlowersTableConfig.sortAsc,
    );

    pageStore.redFlowersSortColumnIndex = redFlowersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.redFlowersSortColumnName = redFlowersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.redFlowersSortAsc = redFlowersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = BouquetRedFlowersTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BouquetRedFlowersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getRedFlowers(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getBouquetRedFlowersTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getBouquetRedFlowersTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getBouquetRedFlowersTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getBouquetRedFlowersTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
