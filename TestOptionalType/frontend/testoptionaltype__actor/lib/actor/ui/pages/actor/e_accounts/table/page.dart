//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_accounts.table;

class ActorEAccountsTablePageStore extends _ActorEAccountsTablePageStore with _$ActorEAccountsTablePageStore {}

abstract class _ActorEAccountsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorEAccountsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankAccountStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'number', attributeLabel: 'number', filterType: FilterType.string),
    FilterStore(attributeName: 'deposit', attributeLabel: 'deposit', filterType: FilterType.numeric),
    FilterStore(attributeName: 'withdrawal', attributeLabel: 'withdrawal', filterType: FilterType.numeric),
    FilterStore(attributeName: 'credit', attributeLabel: 'credit', filterType: FilterType.boolean),
    FilterStore(attributeName: 'bankName', attributeLabel: 'bankName', filterType: FilterType.string),
  ];

  final String mask = '{number,deposit,withdrawal,credit,bankName}';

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
  int eAccountsQueryLimit = (12.0 - 2).round();

  @action
  void setEAccountsQueryLimit(double queryLimit) {
    eAccountsQueryLimit = queryLimit.round();
  }

  @observable
  List<BankAccountStore> eAccountsStoreList = ObservableList<BankAccountStore>();

  @computed
  bool get nextButtonEnable => eAccountsStoreList.length == eAccountsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * eAccountsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int eAccountsSortColumnIndex;

  @observable
  String eAccountsSortColumnName;

  @observable
  bool eAccountsSortAsc;

  @action
  void eAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (eAccountsSortColumnIndex != sortColumnIndex) {
      eAccountsSortAsc = true;
    } else {
      eAccountsSortAsc = !eAccountsSortAsc;
    }

    eAccountsSortColumnIndex = sortColumnIndex;
    eAccountsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeActorEAccountsTableEAccounts',
      sortColumnIndex: eAccountsSortColumnIndex,
      sortColumnName: eAccountsSortColumnName,
      sortAsc: eAccountsSortAsc,
    );
    getEAccounts().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorEAccountsStoreFuture;

  @action
  Future<BankAccountStore> createEAccounts(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOptionalTypeActorEAccountsCreate(targetStore);
      getEAccounts();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create eAccounts";
      throw error;
    }
  }

  @action
  Future<List<BankAccountStore>> getEAccounts({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorEAccountsStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeActorEAccountsList(
        sortColumn: eAccountsSortColumnName,
        sortAscending: eAccountsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? eAccountsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? eAccountsStoreList.last : eAccountsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankAccountStore> nextItemsList = await actorEAccountsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return eAccountsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      eAccountsStoreList.clear();
      eAccountsStoreList.addAll(nextItemsList);

      return eAccountsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load eAccounts";
      throw error;
    }
  }

  // EAccounts range actions

  @action
  Future<void> deleteBankAccount(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountDelete(targetStore);
      getEAccounts();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOptionalType::BankAccount";
      throw error;
    }
  }

  @action
  Future<void> updateBankAccount(BankAccountStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountUpdate(newTargetStore);
      await getEAccounts();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::BankAccount";
      throw error;
    }
  }
}

class ActorEAccountsTablePage extends StatefulWidget {
  static const String title = 'Table - E Accounts';

  @override
  State<StatefulWidget> createState() => _ActorEAccountsTablePageState();
}

class _ActorEAccountsTablePageState extends State<ActorEAccountsTablePage> {
  final tableService = locator<TableService>();
  final ActorEAccountsTablePageStore pageStore = ActorEAccountsTablePageStore();
  final ActorEAccountsTableConfig pageConfig = ActorEAccountsTableConfig();
  ActorEAccountsTablePageActions pageActions;

  _ActorEAccountsTablePageState() {
    if (pageConfig.eAccountsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.eAccountsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.eAccountsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.eAccountsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.eAccountsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings eAccountsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorEAccountsTableEAccounts',
      sortColumnIndex: pageConfig.eAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.eAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.eAccountsTableConfig.sortAsc,
    );

    pageStore.eAccountsSortColumnIndex = eAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.eAccountsSortColumnName = eAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.eAccountsSortAsc = eAccountsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorEAccountsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEAccountsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getEAccounts().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorEAccountsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorEAccountsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorEAccountsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorEAccountsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
