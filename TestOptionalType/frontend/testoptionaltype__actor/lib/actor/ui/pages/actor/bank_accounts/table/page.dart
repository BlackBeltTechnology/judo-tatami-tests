//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.bank_accounts.table;

class ActorBankAccountsTablePageStore extends _ActorBankAccountsTablePageStore with _$ActorBankAccountsTablePageStore {}

abstract class _ActorBankAccountsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorBankAccountsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankAccountInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'credit', attributeLabel: 'credit', filterType: FilterType.boolean),
    FilterStore(attributeName: 'number', attributeLabel: 'number', filterType: FilterType.string),
    FilterStore(attributeName: 'withdrawal', attributeLabel: 'withdrawal', filterType: FilterType.numeric),
    FilterStore(attributeName: 'deposit', attributeLabel: 'deposit', filterType: FilterType.numeric),
    FilterStore(attributeName: 'balance', attributeLabel: 'balance', filterType: FilterType.numeric),
    FilterStore(attributeName: 'bankName', attributeLabel: 'bankName', filterType: FilterType.string),
  ];

  final String mask = '{credit,number,withdrawal,deposit,balance,bankName}';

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
  int bankAccountsQueryLimit = (12.0 - 2).round();

  @action
  void setBankAccountsQueryLimit(double queryLimit) {
    bankAccountsQueryLimit = queryLimit.round();
  }

  @observable
  List<BankAccountInfoStore> bankAccountsStoreList = ObservableList<BankAccountInfoStore>();

  @computed
  bool get nextButtonEnable => bankAccountsStoreList.length == bankAccountsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * bankAccountsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int bankAccountsSortColumnIndex;

  @observable
  String bankAccountsSortColumnName;

  @observable
  bool bankAccountsSortAsc;

  @action
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (bankAccountsSortColumnIndex != sortColumnIndex) {
      bankAccountsSortAsc = true;
    } else {
      bankAccountsSortAsc = !bankAccountsSortAsc;
    }

    bankAccountsSortColumnIndex = sortColumnIndex;
    bankAccountsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeActorBankAccountsTableBankAccounts',
      sortColumnIndex: bankAccountsSortColumnIndex,
      sortColumnName: bankAccountsSortColumnName,
      sortAsc: bankAccountsSortAsc,
    );
    getBankAccounts().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorBankAccountsStoreFuture;

  @action
  Future<BankAccountInfoStore> createBankAccounts(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOptionalTypeActorBankAccountsCreate(targetStore);
      getBankAccounts();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create bankAccounts";
      throw error;
    }
  }

  @action
  Future<List<BankAccountInfoStore>> getBankAccounts({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorBankAccountsStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeActorBankAccountsList(
        sortColumn: bankAccountsSortColumnName,
        sortAscending: bankAccountsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? bankAccountsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? bankAccountsStoreList.last : bankAccountsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankAccountInfoStore> nextItemsList = await actorBankAccountsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return bankAccountsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      bankAccountsStoreList.clear();
      bankAccountsStoreList.addAll(nextItemsList);

      return bankAccountsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load bankAccounts";
      throw error;
    }
  }

  // BankAccounts range actions

  @action
  Future<void> deleteBankAccountInfo(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountInfoDelete(targetStore);
      getBankAccounts();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOptionalType::BankAccountInfo";
      throw error;
    }
  }

  @action
  Future<void> updateBankAccountInfo(BankAccountInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountInfoUpdate(newTargetStore);
      await getBankAccounts();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::BankAccountInfo";
      throw error;
    }
  }
}

class ActorBankAccountsTablePage extends StatefulWidget {
  static const String title = 'Table - Bank Accounts';

  @override
  State<StatefulWidget> createState() => _ActorBankAccountsTablePageState();
}

class _ActorBankAccountsTablePageState extends State<ActorBankAccountsTablePage> {
  final tableService = locator<TableService>();
  final ActorBankAccountsTablePageStore pageStore = ActorBankAccountsTablePageStore();
  final ActorBankAccountsTableConfig pageConfig = ActorBankAccountsTableConfig();
  ActorBankAccountsTablePageActions pageActions;

  _ActorBankAccountsTablePageState() {
    if (pageConfig.bankAccountsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.bankAccountsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.bankAccountsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.bankAccountsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.bankAccountsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings bankAccountsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorBankAccountsTableBankAccounts',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndex = bankAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnName = bankAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAsc = bankAccountsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorBankAccountsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorBankAccountsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getBankAccounts().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorBankAccountsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorBankAccountsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorBankAccountsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorBankAccountsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
