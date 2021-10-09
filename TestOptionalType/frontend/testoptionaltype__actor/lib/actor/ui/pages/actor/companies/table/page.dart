//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.companies.table;

class ActorCompaniesTablePageStore extends _ActorCompaniesTablePageStore with _$ActorCompaniesTablePageStore {}

abstract class _ActorCompaniesTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorCompaniesTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  CompanyInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'address', attributeLabel: 'address', filterType: FilterType.string),
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'nameAndAddress', attributeLabel: 'nameAndAddress', filterType: FilterType.string),
    FilterStore(attributeName: 'nameAndRegNumber', attributeLabel: 'nameAndRegNumber', filterType: FilterType.string),
  ];

  final String mask = '{address,name,nameAndAddress,nameAndRegNumber}';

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
  int companiesQueryLimit = (12.0 - 2).round();

  @action
  void setCompaniesQueryLimit(double queryLimit) {
    companiesQueryLimit = queryLimit.round();
  }

  @observable
  List<CompanyInfoStore> companiesStoreList = ObservableList<CompanyInfoStore>();

  @computed
  bool get nextButtonEnable => companiesStoreList.length == companiesQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * companiesQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int companiesSortColumnIndex;

  @observable
  String companiesSortColumnName;

  @observable
  bool companiesSortAsc;

  @action
  void companiesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (companiesSortColumnIndex != sortColumnIndex) {
      companiesSortAsc = true;
    } else {
      companiesSortAsc = !companiesSortAsc;
    }

    companiesSortColumnIndex = sortColumnIndex;
    companiesSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeActorCompaniesTableCompanies',
      sortColumnIndex: companiesSortColumnIndex,
      sortColumnName: companiesSortColumnName,
      sortAsc: companiesSortAsc,
    );
    getCompanies().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorCompaniesStoreFuture;

  @action
  Future<CompanyInfoStore> createCompanies(CompanyInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOptionalTypeActorCompaniesCreate(targetStore);
      getCompanies();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create companies";
      throw error;
    }
  }

  @action
  Future<List<CompanyInfoStore>> getCompanies({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorCompaniesStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeActorCompaniesList(
        sortColumn: companiesSortColumnName,
        sortAscending: companiesSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? companiesQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? companiesStoreList.last : companiesStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<CompanyInfoStore> nextItemsList = await actorCompaniesStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return companiesStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      companiesStoreList.clear();
      companiesStoreList.addAll(nextItemsList);

      return companiesStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load companies";
      throw error;
    }
  }

  // Companies range actions

  @action
  Future<void> deleteCompanyInfo(CompanyInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyInfoDelete(targetStore);
      getCompanies();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOptionalType::CompanyInfo";
      throw error;
    }
  }

  @action
  Future<void> updateCompanyInfo(CompanyInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyInfoUpdate(newTargetStore);
      await getCompanies();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::CompanyInfo";
      throw error;
    }
  }
}

class ActorCompaniesTablePage extends StatefulWidget {
  static const String title = 'Table - Companies';

  @override
  State<StatefulWidget> createState() => _ActorCompaniesTablePageState();
}

class _ActorCompaniesTablePageState extends State<ActorCompaniesTablePage> {
  final tableService = locator<TableService>();
  final ActorCompaniesTablePageStore pageStore = ActorCompaniesTablePageStore();
  final ActorCompaniesTableConfig pageConfig = ActorCompaniesTableConfig();
  ActorCompaniesTablePageActions pageActions;

  _ActorCompaniesTablePageState() {
    if (pageConfig.companiesTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.companiesTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.companiesTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.companiesTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.companiesTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings companiesSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorCompaniesTableCompanies',
      sortColumnIndex: pageConfig.companiesTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.companiesTableConfig.sortColumnName,
      sortAsc: pageConfig.companiesTableConfig.sortAsc,
    );

    pageStore.companiesSortColumnIndex = companiesSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.companiesSortColumnName = companiesSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.companiesSortAsc = companiesSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorCompaniesTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorCompaniesTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getCompanies().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorCompaniesTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorCompaniesTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorCompaniesTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorCompaniesTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
