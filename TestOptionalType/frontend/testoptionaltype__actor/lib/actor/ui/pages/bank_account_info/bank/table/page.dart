//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank_account_info.bank.table;

class BankAccountInfoBankTablePageStore extends _BankAccountInfoBankTablePageStore with _$BankAccountInfoBankTablePageStore {}

abstract class _BankAccountInfoBankTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState unsetActionLoadingState;

  _BankAccountInfoBankTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    unsetActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankInfoStore targetStore;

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
  int bankQueryLimit = (2.0 - 2).round();

  @action
  void setBankQueryLimit(double queryLimit) {
    bankQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture bankAccountInfoBankStoreFuture;

  @action
  Future<BankInfoStore> getBank(BankAccountInfoStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      bankAccountInfoBankStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeBankAccountInfoBankGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.bank = await bankAccountInfoBankStoreFuture;
      return ownerStore.bank;
    } on ApiException catch (error) {
      errorMessage = "Could not load bank";
      throw error;
    }
  }

  // Bank range actions

  @observable
  ObservableFuture bankAccountInfoBankStoreRangeFuture;

  @observable
  int bankSortColumnIndexRange;

  @observable
  String bankSortColumnNameRange;

  @observable
  bool bankSortAscRange;

  @observable
  List<BankInfoStore> bankStoreRangeList = ObservableList<BankInfoStore>();

  @computed
  int get bankTableForRangeItemsRangeStart => nextPageCounterForBankRange * bankQueryLimit + 1;

  @computed
  int get bankTableForRangeItemsRangeEnd => bankTableForRangeItemsRangeStart - 1 + bankStoreRangeList.length;

  @computed
  bool get nextButtonEnableForBankRange => bankStoreRangeList.length == bankQueryLimit && !nextPageIsEmptyForBankRange;

  @observable
  int nextPageCounterForBankRange = 0;

  @computed
  bool get previousButtonEnableForBankRange => nextPageCounterForBankRange > 0;

  @observable
  bool nextPageIsEmptyForBankRange = false;

  @action
  void bankSetSortRange(BankAccountInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (bankSortColumnIndexRange != sortColumnIndex) {
      bankSortAscRange = true;
    } else {
      bankSortAscRange = !bankSortAscRange;
    }

    bankSortColumnIndexRange = sortColumnIndex;
    bankSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOptionalTypeBankAccountInfoBankTableBankRange',
      sortColumnIndex: bankSortColumnIndexRange,
      sortColumnName: bankSortColumnNameRange,
      sortAsc: bankSortAscRange,
    );

    getRangeForBank(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<BankInfoStore>> getRangeForBank(BankAccountInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForBankRange = 0;
      }

      bankAccountInfoBankStoreRangeFuture = ObservableFuture(_actorRepository.testOptionalTypeBankAccountInfoRangeOfBankToUpdate(
        ownerStore,
        sortColumn: bankSortColumnNameRange,
        sortAscending: bankSortAscRange,
        queryLimit: queryLimit ?? bankQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? bankStoreRangeList.last : bankStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankInfoStore> nextItemsList = await bankAccountInfoBankStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForBankRange = true;
        return bankStoreRangeList;
      }

      nextPageIsEmptyForBankRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForBankRange++;
        } else {
          nextPageCounterForBankRange--;
        }
      }

      bankStoreRangeList.clear();
      bankStoreRangeList.addAll(nextItemsList);
      return bankStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of bank";
      throw error;
    }
  }

  @action
  Future<void> setBank(BankAccountInfoStore ownerStore, BankInfoStore selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountInfoSetBank(ownerStore, selectedStore);
      getBank(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set bank";
      throw error;
    }
  }

  @action
  Future<void> unsetBank(BankAccountInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountInfoUnsetBank(ownerStore);
      getBank(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not unset bank";
      throw error;
    }
  }
}

class BankAccountInfoBankTablePage extends StatefulWidget {
  static const String title = 'Table - Bank';

  final BankAccountInfoStore ownerStore;

  const BankAccountInfoBankTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankAccountInfoBankTablePageState(ownerStore: ownerStore);
}

class _BankAccountInfoBankTablePageState extends State<BankAccountInfoBankTablePage> {
  final BankAccountInfoStore ownerStore;

  final tableService = locator<TableService>();
  final BankAccountInfoBankTablePageStore pageStore = BankAccountInfoBankTablePageStore();
  final BankAccountInfoBankTableConfig pageConfig = BankAccountInfoBankTableConfig();
  BankAccountInfoBankTablePageActions pageActions;

  _BankAccountInfoBankTablePageState({@required this.ownerStore}) {
    if (pageConfig.bankTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.bankTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.bankTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.bankTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.bankTableConfig.filtersHorizontalOrientation);

    // Rangeable sorting variables init with default values
    SortSettings bankSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeBankAccountInfoBankTableBankRange',
      sortColumnIndex: pageConfig.bankTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankTableConfig.sortColumnName,
      sortAsc: pageConfig.bankTableConfig.sortAsc,
    );

    pageStore.bankSortColumnIndexRange = bankSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankSortColumnNameRange = bankSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankSortAscRange = bankSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = BankAccountInfoBankTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankAccountInfoBankTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getBank(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getBankAccountInfoBankTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getBankAccountInfoBankTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getBankAccountInfoBankTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getBankAccountInfoBankTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
