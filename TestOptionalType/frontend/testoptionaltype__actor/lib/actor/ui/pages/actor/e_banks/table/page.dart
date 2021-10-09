//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_banks.table;

class ActorEBanksTablePageStore extends _ActorEBanksTablePageStore with _$ActorEBanksTablePageStore {}

abstract class _ActorEBanksTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorEBanksTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'address', attributeLabel: 'address', filterType: FilterType.string),
  ];

  final String mask = '{name,address}';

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
  int eBanksQueryLimit = (12.0 - 2).round();

  @action
  void setEBanksQueryLimit(double queryLimit) {
    eBanksQueryLimit = queryLimit.round();
  }

  @observable
  List<BankStore> eBanksStoreList = ObservableList<BankStore>();

  @computed
  bool get nextButtonEnable => eBanksStoreList.length == eBanksQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * eBanksQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int eBanksSortColumnIndex;

  @observable
  String eBanksSortColumnName;

  @observable
  bool eBanksSortAsc;

  @action
  void eBanksSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (eBanksSortColumnIndex != sortColumnIndex) {
      eBanksSortAsc = true;
    } else {
      eBanksSortAsc = !eBanksSortAsc;
    }

    eBanksSortColumnIndex = sortColumnIndex;
    eBanksSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeActorEBanksTableEBanks',
      sortColumnIndex: eBanksSortColumnIndex,
      sortColumnName: eBanksSortColumnName,
      sortAsc: eBanksSortAsc,
    );
    getEBanks().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorEBanksStoreFuture;

  @action
  Future<BankStore> createEBanks(BankStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOptionalTypeActorEBanksCreate(targetStore);
      getEBanks();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create eBanks";
      throw error;
    }
  }

  @action
  Future<List<BankStore>> getEBanks({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorEBanksStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeActorEBanksList(
        sortColumn: eBanksSortColumnName,
        sortAscending: eBanksSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? eBanksQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? eBanksStoreList.last : eBanksStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankStore> nextItemsList = await actorEBanksStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return eBanksStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      eBanksStoreList.clear();
      eBanksStoreList.addAll(nextItemsList);

      return eBanksStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load eBanks";
      throw error;
    }
  }

  // EBanks range actions

  @action
  Future<void> deleteBank(BankStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankDelete(targetStore);
      getEBanks();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOptionalType::Bank";
      throw error;
    }
  }

  @action
  Future<void> updateBank(BankStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankUpdate(newTargetStore);
      await getEBanks();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::Bank";
      throw error;
    }
  }
}

class ActorEBanksTablePage extends StatefulWidget {
  static const String title = 'Table - E Banks';

  @override
  State<StatefulWidget> createState() => _ActorEBanksTablePageState();
}

class _ActorEBanksTablePageState extends State<ActorEBanksTablePage> {
  final tableService = locator<TableService>();
  final ActorEBanksTablePageStore pageStore = ActorEBanksTablePageStore();
  final ActorEBanksTableConfig pageConfig = ActorEBanksTableConfig();
  ActorEBanksTablePageActions pageActions;

  _ActorEBanksTablePageState() {
    if (pageConfig.eBanksTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.eBanksTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.eBanksTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.eBanksTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.eBanksTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings eBanksSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorEBanksTableEBanks',
      sortColumnIndex: pageConfig.eBanksTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.eBanksTableConfig.sortColumnName,
      sortAsc: pageConfig.eBanksTableConfig.sortAsc,
    );

    pageStore.eBanksSortColumnIndex = eBanksSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.eBanksSortColumnName = eBanksSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.eBanksSortAsc = eBanksSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorEBanksTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEBanksTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getEBanks().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorEBanksTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorEBanksTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorEBanksTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorEBanksTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
