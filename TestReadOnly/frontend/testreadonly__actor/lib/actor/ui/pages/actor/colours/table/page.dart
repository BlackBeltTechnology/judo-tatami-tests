//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.colours.table;

class ActorColoursTablePageStore extends _ActorColoursTablePageStore with _$ActorColoursTablePageStore {}

abstract class _ActorColoursTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorColoursTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  ColourInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'red', attributeLabel: 'red', filterType: FilterType.numeric),
    FilterStore(attributeName: 'green', attributeLabel: 'green', filterType: FilterType.numeric),
    FilterStore(attributeName: 'blue', attributeLabel: 'blue', filterType: FilterType.numeric),
  ];

  final String mask = '{name,red,green,blue}';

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
  int coloursQueryLimit = (12.0 - 2).round();

  @action
  void setColoursQueryLimit(double queryLimit) {
    coloursQueryLimit = queryLimit.round();
  }

  @observable
  List<ColourInfoStore> coloursStoreList = ObservableList<ColourInfoStore>();

  @computed
  bool get nextButtonEnable => coloursStoreList.length == coloursQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * coloursQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int coloursSortColumnIndex;

  @observable
  String coloursSortColumnName;

  @observable
  bool coloursSortAsc;

  @action
  void coloursSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (coloursSortColumnIndex != sortColumnIndex) {
      coloursSortAsc = true;
    } else {
      coloursSortAsc = !coloursSortAsc;
    }

    coloursSortColumnIndex = sortColumnIndex;
    coloursSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestReadOnlyActorColoursTableColours',
      sortColumnIndex: coloursSortColumnIndex,
      sortColumnName: coloursSortColumnName,
      sortAsc: coloursSortAsc,
    );
    getColours().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorColoursStoreFuture;

  @action
  Future<ColourInfoStore> createColours(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testReadOnlyActorColoursCreate(targetStore);
      getColours();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create colours";
      throw error;
    }
  }

  @action
  Future<List<ColourInfoStore>> getColours({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorColoursStoreFuture = ObservableFuture(_actorRepository.testReadOnlyActorColoursList(
        sortColumn: coloursSortColumnName,
        sortAscending: coloursSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? coloursQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? coloursStoreList.last : coloursStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ColourInfoStore> nextItemsList = await actorColoursStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return coloursStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      coloursStoreList.clear();
      coloursStoreList.addAll(nextItemsList);

      return coloursStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load colours";
      throw error;
    }
  }

  // Colours range actions

  @action
  Future<void> deleteColourInfo(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoDelete(targetStore);
      getColours();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestReadOnly::ColourInfo";
      throw error;
    }
  }

  @action
  Future<void> updateColourInfo(ColourInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoUpdate(newTargetStore);
      await getColours();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::ColourInfo";
      throw error;
    }
  }
}

class ActorColoursTablePage extends StatefulWidget {
  static const String title = 'Table - Colours';

  @override
  State<StatefulWidget> createState() => _ActorColoursTablePageState();
}

class _ActorColoursTablePageState extends State<ActorColoursTablePage> {
  final tableService = locator<TableService>();
  final ActorColoursTablePageStore pageStore = ActorColoursTablePageStore();
  final ActorColoursTableConfig pageConfig = ActorColoursTableConfig();
  ActorColoursTablePageActions pageActions;

  _ActorColoursTablePageState() {
    if (pageConfig.coloursTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.coloursTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.coloursTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.coloursTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.coloursTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings coloursSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestReadOnlyActorColoursTableColours',
      sortColumnIndex: pageConfig.coloursTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.coloursTableConfig.sortColumnName,
      sortAsc: pageConfig.coloursTableConfig.sortAsc,
    );

    pageStore.coloursSortColumnIndex = coloursSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.coloursSortColumnName = coloursSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.coloursSortAsc = coloursSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorColoursTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorColoursTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getColours().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorColoursTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorColoursTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorColoursTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorColoursTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
