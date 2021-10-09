//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.dentists.table;

class ActorDentistsTablePageStore extends _ActorDentistsTablePageStore with _$ActorDentistsTablePageStore {}

abstract class _ActorDentistsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorDentistsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  DentistStore targetStore;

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
  int dentistsQueryLimit = (12.0 - 2).round();

  @action
  void setDentistsQueryLimit(double queryLimit) {
    dentistsQueryLimit = queryLimit.round();
  }

  @observable
  List<DentistStore> dentistsStoreList = ObservableList<DentistStore>();

  @computed
  bool get nextButtonEnable => dentistsStoreList.length == dentistsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * dentistsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int dentistsSortColumnIndex;

  @observable
  String dentistsSortColumnName;

  @observable
  bool dentistsSortAsc;

  @action
  void dentistsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (dentistsSortColumnIndex != sortColumnIndex) {
      dentistsSortAsc = true;
    } else {
      dentistsSortAsc = !dentistsSortAsc;
    }

    dentistsSortColumnIndex = sortColumnIndex;
    dentistsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsTableDentists',
      sortColumnIndex: dentistsSortColumnIndex,
      sortColumnName: dentistsSortColumnName,
      sortAsc: dentistsSortAsc,
    );
    getDentists().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorDentistsStoreFuture;

  @action
  Future<DentistStore> createDentists(DentistStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testTemplateRefactorActorDentistsCreate(targetStore);
      getDentists();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create dentists";
      throw error;
    }
  }

  @action
  Future<List<DentistStore>> getDentists({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorDentistsStoreFuture = ObservableFuture(_actorRepository.testTemplateRefactorActorDentistsList(
        sortColumn: dentistsSortColumnName,
        sortAscending: dentistsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? dentistsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? dentistsStoreList.last : dentistsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<DentistStore> nextItemsList = await actorDentistsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return dentistsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      dentistsStoreList.clear();
      dentistsStoreList.addAll(nextItemsList);

      return dentistsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load dentists";
      throw error;
    }
  }

  // Dentists range actions

  @action
  Future<void> deleteDentist(DentistStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorDentistDelete(targetStore);
      getDentists();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestTemplateRefactor::Dentist";
      throw error;
    }
  }

  @action
  Future<void> updateDentist(DentistStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorDentistUpdate(newTargetStore);
      await getDentists();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::Dentist";
      throw error;
    }
  }
}

class ActorDentistsTablePage extends StatefulWidget {
  static const String title = 'Table - Dentists';

  @override
  State<StatefulWidget> createState() => _ActorDentistsTablePageState();
}

class _ActorDentistsTablePageState extends State<ActorDentistsTablePage> {
  final tableService = locator<TableService>();
  final ActorDentistsTablePageStore pageStore = ActorDentistsTablePageStore();
  final ActorDentistsTableConfig pageConfig = ActorDentistsTableConfig();
  ActorDentistsTablePageActions pageActions;

  _ActorDentistsTablePageState() {
    if (pageConfig.dentistsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.dentistsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.dentistsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.dentistsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.dentistsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings dentistsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsTableDentists',
      sortColumnIndex: pageConfig.dentistsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.dentistsTableConfig.sortColumnName,
      sortAsc: pageConfig.dentistsTableConfig.sortAsc,
    );

    pageStore.dentistsSortColumnIndex = dentistsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.dentistsSortColumnName = dentistsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.dentistsSortAsc = dentistsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorDentistsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorDentistsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getDentists().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorDentistsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorDentistsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorDentistsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorDentistsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
