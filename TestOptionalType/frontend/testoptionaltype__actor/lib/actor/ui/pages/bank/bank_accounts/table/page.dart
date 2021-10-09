//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank.bank_accounts.table;

class BankBankAccountsTablePageStore extends _BankBankAccountsTablePageStore with _$BankBankAccountsTablePageStore {}

abstract class _BankBankAccountsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState addActionLoadingState;

  _BankBankAccountsTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    addActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  int bankAccountsQueryLimit = (12.0 - 2).round();

  @action
  void setBankAccountsQueryLimit(double queryLimit) {
    bankAccountsQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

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
  void bankAccountsSetSort(BankStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (bankAccountsSortColumnIndex != sortColumnIndex) {
      bankAccountsSortAsc = true;
    } else {
      bankAccountsSortAsc = !bankAccountsSortAsc;
    }

    bankAccountsSortColumnIndex = sortColumnIndex;
    bankAccountsSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeBankBankAccountsTableBankAccounts',
      sortColumnIndex: bankAccountsSortColumnIndex,
      sortColumnName: bankAccountsSortColumnName,
      sortAsc: bankAccountsSortAsc,
    );
    getBankAccounts(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture bankBankAccountsStoreFuture;

  @action
  Future<List<BankAccountStore>> addBankAccounts(BankStore ownerStore, List<BankAccountStore> selectedStore) async {
    try {
      await _actorRepository.testOptionalTypeBankAddBankAccounts(ownerStore, selectedStore);
      ownerStore.bankAccounts.addAll(selectedStore);
      return ownerStore.bankAccounts;
    } on ApiException catch (error) {
      errorMessage = "Could not add bankAccounts";
      throw error;
    }
  }

  @action
  Future<void> removeBankAccounts(BankStore ownerStore, BankAccountStore selectedStore) async {
    try {
      errorMessage = null;
      bankBankAccountsStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeBankRemoveBankAccounts(ownerStore, [selectedStore]));
      await bankBankAccountsStoreFuture;
      ownerStore.bankAccounts.remove(selectedStore); // TODO: fix with remove more than 1 element
    } on ApiException catch (error) {
      errorMessage = "Could not remove bankAccounts";
      throw error;
    }
  }

  @action
  Future<List<BankAccountStore>> getBankAccounts(BankStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      bankBankAccountsStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeBankBankAccountsList(
        ownerStore,
        sortColumn: bankAccountsSortColumnName,
        sortAscending: bankAccountsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? bankAccountsQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.bankAccounts.last : ownerStore.bankAccounts.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankAccountStore> nextItemsList = await bankBankAccountsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.bankAccounts;
      }

      nextButtonEnable = true && nextItemsList.length >= bankAccountsQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.bankAccounts.clear();
      ownerStore.bankAccounts.addAll(nextItemsList);

      return ownerStore.bankAccounts;
    } on ApiException catch (error) {
      errorMessage = "Could not load bankAccounts";
      throw error;
    }
  }

  // BankAccounts range actions

  @observable
  ObservableFuture bankBankAccountsStoreRangeFuture;

  @observable
  int bankAccountsSortColumnIndexRange;

  @observable
  String bankAccountsSortColumnNameRange;

  @observable
  bool bankAccountsSortAscRange;

  @observable
  List<BankAccountStore> bankAccountsStoreRangeList = ObservableList<BankAccountStore>();

  @computed
  int get bankAccountsTableForRangeItemsRangeStart => nextPageCounterForBankAccountsRange * bankAccountsQueryLimit + 1;

  @computed
  int get bankAccountsTableForRangeItemsRangeEnd => bankAccountsTableForRangeItemsRangeStart - 1 + bankAccountsStoreRangeList.length;

  @computed
  bool get nextButtonEnableForBankAccountsRange => bankAccountsStoreRangeList.length == bankAccountsQueryLimit && !nextPageIsEmptyForBankAccountsRange;

  @observable
  int nextPageCounterForBankAccountsRange = 0;

  @computed
  bool get previousButtonEnableForBankAccountsRange => nextPageCounterForBankAccountsRange > 0;

  @observable
  bool nextPageIsEmptyForBankAccountsRange = false;

  @action
  void bankAccountsSetSortRange(BankStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (bankAccountsSortColumnIndexRange != sortColumnIndex) {
      bankAccountsSortAscRange = true;
    } else {
      bankAccountsSortAscRange = !bankAccountsSortAscRange;
    }

    bankAccountsSortColumnIndexRange = sortColumnIndex;
    bankAccountsSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOptionalTypeBankBankAccountsTableBankAccountsRange',
      sortColumnIndex: bankAccountsSortColumnIndexRange,
      sortColumnName: bankAccountsSortColumnNameRange,
      sortAsc: bankAccountsSortAscRange,
    );

    getRangeForBankAccounts(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<BankAccountStore>> getRangeForBankAccounts(BankStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForBankAccountsRange = 0;
      }

      bankBankAccountsStoreRangeFuture = ObservableFuture(_actorRepository.testOptionalTypeBankRangeOfBankAccountsToUpdate(
        ownerStore,
        sortColumn: bankAccountsSortColumnNameRange,
        sortAscending: bankAccountsSortAscRange,
        queryLimit: queryLimit ?? bankAccountsQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? bankAccountsStoreRangeList.last : bankAccountsStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankAccountStore> nextItemsList = await bankBankAccountsStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForBankAccountsRange = true;
        return bankAccountsStoreRangeList;
      }

      nextPageIsEmptyForBankAccountsRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForBankAccountsRange++;
        } else {
          nextPageCounterForBankAccountsRange--;
        }
      }

      bankAccountsStoreRangeList.clear();
      bankAccountsStoreRangeList.addAll(nextItemsList);
      return bankAccountsStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of bankAccounts";
      throw error;
    }
  }

  @action
  Future<void> setBankAccounts(BankStore ownerStore, List<BankAccountStore> selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankSetBankAccounts(ownerStore, selectedStore);
      getBankAccounts(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set bankAccounts";
      throw error;
    }
  }
}

class BankBankAccountsTablePage extends StatefulWidget {
  static const String title = 'Table - Bank Accounts';

  final BankStore ownerStore;

  const BankBankAccountsTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankBankAccountsTablePageState(ownerStore: ownerStore);
}

class _BankBankAccountsTablePageState extends State<BankBankAccountsTablePage> {
  final BankStore ownerStore;

  final tableService = locator<TableService>();
  final BankBankAccountsTablePageStore pageStore = BankBankAccountsTablePageStore();
  final BankBankAccountsTableConfig pageConfig = BankBankAccountsTableConfig();
  BankBankAccountsTablePageActions pageActions;

  _BankBankAccountsTablePageState({@required this.ownerStore}) {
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
      'TestOptionalTypeBankBankAccountsTableBankAccounts',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndex = bankAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnName = bankAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAsc = bankAccountsSortSettings.sortAsc; // TODO: JNG-2716

    // Rangeable sorting variables init with default values
    SortSettings bankAccountsSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeBankBankAccountsTableBankAccountsRange',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndexRange = bankAccountsSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnNameRange = bankAccountsSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAscRange = bankAccountsSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = BankBankAccountsTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankBankAccountsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getBankAccounts(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getBankBankAccountsTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getBankBankAccountsTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getBankBankAccountsTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getBankBankAccountsTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
