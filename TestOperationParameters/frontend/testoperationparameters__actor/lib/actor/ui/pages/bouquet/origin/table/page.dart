//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.bouquet.origin.table;

class BouquetOriginTablePageStore extends _BouquetOriginTablePageStore with _$BouquetOriginTablePageStore {}

abstract class _BouquetOriginTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _BouquetOriginTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GardenStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'lastMowingDate', attributeLabel: 'lastMowingDate', filterType: FilterType.date),
    FilterStore(attributeName: 'id', attributeLabel: 'id', filterType: FilterType.numeric),
    FilterStore(attributeName: 'pretty', attributeLabel: 'pretty', filterType: FilterType.boolean),
    FilterStore(attributeName: 'address', attributeLabel: 'address', filterType: FilterType.string),
    FilterStore(attributeName: 'type', attributeLabel: 'type', filterType: FilterType.enumeration, enumValues: TypesGardenType.values),
  ];

  final String mask = '{lastMowingDate,id,pretty,address,type}';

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
  int originQueryLimit = (12.0 - 2).round();

  @action
  void setOriginQueryLimit(double queryLimit) {
    originQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * originQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int originSortColumnIndex;

  @observable
  String originSortColumnName;

  @observable
  bool originSortAsc;

  @action
  void originSetSort(BouquetStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (originSortColumnIndex != sortColumnIndex) {
      originSortAsc = true;
    } else {
      originSortAsc = !originSortAsc;
    }

    originSortColumnIndex = sortColumnIndex;
    originSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersBouquetOriginTableOrigin',
      sortColumnIndex: originSortColumnIndex,
      sortColumnName: originSortColumnName,
      sortAsc: originSortAsc,
    );
    getOrigin(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture bouquetOriginStoreFuture;

  @action
  Future<List<GardenStore>> getOrigin(BouquetStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      bouquetOriginStoreFuture = ObservableFuture(_actorRepository.testOperationParametersBouquetOriginList(
        ownerStore,
        sortColumn: originSortColumnName,
        sortAscending: originSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? originQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.origin.last : ownerStore.origin.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<GardenStore> nextItemsList = await bouquetOriginStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.origin;
      }

      nextButtonEnable = true && nextItemsList.length >= originQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.origin.clear();
      ownerStore.origin.addAll(nextItemsList);

      return ownerStore.origin;
    } on ApiException catch (error) {
      errorMessage = "Could not load origin";
      throw error;
    }
  }

  // Origin range actions

}

class BouquetOriginTablePage extends StatefulWidget {
  static const String title = 'Table - Origin';

  final BouquetStore ownerStore;

  const BouquetOriginTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BouquetOriginTablePageState(ownerStore: ownerStore);
}

class _BouquetOriginTablePageState extends State<BouquetOriginTablePage> {
  final BouquetStore ownerStore;

  final tableService = locator<TableService>();
  final BouquetOriginTablePageStore pageStore = BouquetOriginTablePageStore();
  final BouquetOriginTableConfig pageConfig = BouquetOriginTableConfig();
  BouquetOriginTablePageActions pageActions;

  _BouquetOriginTablePageState({@required this.ownerStore}) {
    if (pageConfig.originTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.originTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.originTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.originTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.originTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings originSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersBouquetOriginTableOrigin',
      sortColumnIndex: pageConfig.originTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.originTableConfig.sortColumnName,
      sortAsc: pageConfig.originTableConfig.sortAsc,
    );

    pageStore.originSortColumnIndex = originSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.originSortColumnName = originSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.originSortAsc = originSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = BouquetOriginTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BouquetOriginTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getOrigin(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getBouquetOriginTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getBouquetOriginTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getBouquetOriginTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getBouquetOriginTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
