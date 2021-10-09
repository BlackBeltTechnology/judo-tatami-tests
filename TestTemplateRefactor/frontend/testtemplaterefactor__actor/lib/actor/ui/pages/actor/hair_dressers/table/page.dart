//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.hair_dressers.table;

class ActorHairDressersTablePageStore extends _ActorHairDressersTablePageStore with _$ActorHairDressersTablePageStore {}

abstract class _ActorHairDressersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorHairDressersTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  HairDresserStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
  ];

  final String mask = '{name}';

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
  int hairDressersQueryLimit = (12.0 - 2).round();

  @action
  void setHairDressersQueryLimit(double queryLimit) {
    hairDressersQueryLimit = queryLimit.round();
  }

  @observable
  List<HairDresserStore> hairDressersStoreList = ObservableList<HairDresserStore>();

  @computed
  bool get nextButtonEnable => hairDressersStoreList.length == hairDressersQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * hairDressersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int hairDressersSortColumnIndex;

  @observable
  String hairDressersSortColumnName;

  @observable
  bool hairDressersSortAsc;

  @action
  void hairDressersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (hairDressersSortColumnIndex != sortColumnIndex) {
      hairDressersSortAsc = true;
    } else {
      hairDressersSortAsc = !hairDressersSortAsc;
    }

    hairDressersSortColumnIndex = sortColumnIndex;
    hairDressersSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestTemplateRefactorActorHairDressersTableHairDressers',
      sortColumnIndex: hairDressersSortColumnIndex,
      sortColumnName: hairDressersSortColumnName,
      sortAsc: hairDressersSortAsc,
    );
    getHairDressers().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorHairDressersStoreFuture;

  @action
  Future<HairDresserStore> createHairDressers(HairDresserStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testTemplateRefactorActorHairDressersCreate(targetStore);
      getHairDressers();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create hairDressers";
      throw error;
    }
  }

  @action
  Future<List<HairDresserStore>> getHairDressers({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorHairDressersStoreFuture = ObservableFuture(_actorRepository.testTemplateRefactorActorHairDressersList(
        sortColumn: hairDressersSortColumnName,
        sortAscending: hairDressersSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? hairDressersQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? hairDressersStoreList.last : hairDressersStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<HairDresserStore> nextItemsList = await actorHairDressersStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return hairDressersStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      hairDressersStoreList.clear();
      hairDressersStoreList.addAll(nextItemsList);

      return hairDressersStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load hairDressers";
      throw error;
    }
  }

  // HairDressers range actions

  @action
  Future<void> deleteHairDresser(HairDresserStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorHairDresserDelete(targetStore);
      getHairDressers();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestTemplateRefactor::HairDresser";
      throw error;
    }
  }

  @action
  Future<void> updateHairDresser(HairDresserStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorHairDresserUpdate(newTargetStore);
      await getHairDressers();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::HairDresser";
      throw error;
    }
  }
}

class ActorHairDressersTablePage extends StatefulWidget {
  static const String title = 'Table - Hair Dressers';

  @override
  State<StatefulWidget> createState() => _ActorHairDressersTablePageState();
}

class _ActorHairDressersTablePageState extends State<ActorHairDressersTablePage> {
  final tableService = locator<TableService>();
  final ActorHairDressersTablePageStore pageStore = ActorHairDressersTablePageStore();
  final ActorHairDressersTableConfig pageConfig = ActorHairDressersTableConfig();
  ActorHairDressersTablePageActions pageActions;

  _ActorHairDressersTablePageState() {
    if (pageConfig.hairDressersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.hairDressersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.hairDressersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.hairDressersTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.hairDressersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings hairDressersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorHairDressersTableHairDressers',
      sortColumnIndex: pageConfig.hairDressersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.hairDressersTableConfig.sortColumnName,
      sortAsc: pageConfig.hairDressersTableConfig.sortAsc,
    );

    pageStore.hairDressersSortColumnIndex = hairDressersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.hairDressersSortColumnName = hairDressersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.hairDressersSortAsc = hairDressersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorHairDressersTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorHairDressersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getHairDressers().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorHairDressersTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorHairDressersTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorHairDressersTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorHairDressersTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
