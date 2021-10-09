//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_companies.table;

class ActorECompaniesTablePageStore extends _ActorECompaniesTablePageStore with _$ActorECompaniesTablePageStore {}

abstract class _ActorECompaniesTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorECompaniesTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  CompanyStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'address', attributeLabel: 'address', filterType: FilterType.string),
    FilterStore(attributeName: 'nameAndAddress', attributeLabel: 'nameAndAddress', filterType: FilterType.string),
    FilterStore(attributeName: 'regNumber', attributeLabel: 'regNumber', filterType: FilterType.numeric),
  ];

  final String mask = '{name,address,nameAndAddress,regNumber}';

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
  int eCompaniesQueryLimit = (12.0 - 2).round();

  @action
  void setECompaniesQueryLimit(double queryLimit) {
    eCompaniesQueryLimit = queryLimit.round();
  }

  @observable
  List<CompanyStore> eCompaniesStoreList = ObservableList<CompanyStore>();

  @computed
  bool get nextButtonEnable => eCompaniesStoreList.length == eCompaniesQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * eCompaniesQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int eCompaniesSortColumnIndex;

  @observable
  String eCompaniesSortColumnName;

  @observable
  bool eCompaniesSortAsc;

  @action
  void eCompaniesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (eCompaniesSortColumnIndex != sortColumnIndex) {
      eCompaniesSortAsc = true;
    } else {
      eCompaniesSortAsc = !eCompaniesSortAsc;
    }

    eCompaniesSortColumnIndex = sortColumnIndex;
    eCompaniesSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeActorECompaniesTableECompanies',
      sortColumnIndex: eCompaniesSortColumnIndex,
      sortColumnName: eCompaniesSortColumnName,
      sortAsc: eCompaniesSortAsc,
    );
    getECompanies().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorECompaniesStoreFuture;

  @action
  Future<CompanyStore> createECompanies(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOptionalTypeActorECompaniesCreate(targetStore);
      getECompanies();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create eCompanies";
      throw error;
    }
  }

  @action
  Future<List<CompanyStore>> getECompanies({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorECompaniesStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeActorECompaniesList(
        sortColumn: eCompaniesSortColumnName,
        sortAscending: eCompaniesSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? eCompaniesQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? eCompaniesStoreList.last : eCompaniesStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<CompanyStore> nextItemsList = await actorECompaniesStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return eCompaniesStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      eCompaniesStoreList.clear();
      eCompaniesStoreList.addAll(nextItemsList);

      return eCompaniesStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load eCompanies";
      throw error;
    }
  }

  // ECompanies range actions

  @action
  Future<void> deleteCompany(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyDelete(targetStore);
      getECompanies();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOptionalType::Company";
      throw error;
    }
  }

  @action
  Future<void> updateCompany(CompanyStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyUpdate(newTargetStore);
      await getECompanies();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::Company";
      throw error;
    }
  }
}

class ActorECompaniesTablePage extends StatefulWidget {
  static const String title = 'Table - E Companies';

  @override
  State<StatefulWidget> createState() => _ActorECompaniesTablePageState();
}

class _ActorECompaniesTablePageState extends State<ActorECompaniesTablePage> {
  final tableService = locator<TableService>();
  final ActorECompaniesTablePageStore pageStore = ActorECompaniesTablePageStore();
  final ActorECompaniesTableConfig pageConfig = ActorECompaniesTableConfig();
  ActorECompaniesTablePageActions pageActions;

  _ActorECompaniesTablePageState() {
    if (pageConfig.eCompaniesTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.eCompaniesTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.eCompaniesTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.eCompaniesTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.eCompaniesTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings eCompaniesSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorECompaniesTableECompanies',
      sortColumnIndex: pageConfig.eCompaniesTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.eCompaniesTableConfig.sortColumnName,
      sortAsc: pageConfig.eCompaniesTableConfig.sortAsc,
    );

    pageStore.eCompaniesSortColumnIndex = eCompaniesSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.eCompaniesSortColumnName = eCompaniesSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.eCompaniesSortAsc = eCompaniesSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorECompaniesTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorECompaniesTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getECompanies().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorECompaniesTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorECompaniesTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorECompaniesTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorECompaniesTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
