//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.company.main_bank_account.table;

class CompanyMainBankAccountTablePageStore extends _CompanyMainBankAccountTablePageStore with _$CompanyMainBankAccountTablePageStore {}

abstract class _CompanyMainBankAccountTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState unsetActionLoadingState;

  _CompanyMainBankAccountTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    unsetActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  int mainBankAccountQueryLimit = (2.0 - 2).round();

  @action
  void setMainBankAccountQueryLimit(double queryLimit) {
    mainBankAccountQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture companyMainBankAccountStoreFuture;

  @action
  Future<BankAccountStore> getMainBankAccount(CompanyStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      companyMainBankAccountStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeCompanyMainBankAccountGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.mainBankAccount = await companyMainBankAccountStoreFuture;
      return ownerStore.mainBankAccount;
    } on ApiException catch (error) {
      errorMessage = "Could not load mainBankAccount";
      throw error;
    }
  }

  // MainBankAccount range actions

  @observable
  ObservableFuture companyMainBankAccountStoreRangeFuture;

  @observable
  int mainBankAccountSortColumnIndexRange;

  @observable
  String mainBankAccountSortColumnNameRange;

  @observable
  bool mainBankAccountSortAscRange;

  @observable
  List<BankAccountStore> mainBankAccountStoreRangeList = ObservableList<BankAccountStore>();

  @computed
  int get mainBankAccountTableForRangeItemsRangeStart => nextPageCounterForMainBankAccountRange * mainBankAccountQueryLimit + 1;

  @computed
  int get mainBankAccountTableForRangeItemsRangeEnd => mainBankAccountTableForRangeItemsRangeStart - 1 + mainBankAccountStoreRangeList.length;

  @computed
  bool get nextButtonEnableForMainBankAccountRange =>
      mainBankAccountStoreRangeList.length == mainBankAccountQueryLimit && !nextPageIsEmptyForMainBankAccountRange;

  @observable
  int nextPageCounterForMainBankAccountRange = 0;

  @computed
  bool get previousButtonEnableForMainBankAccountRange => nextPageCounterForMainBankAccountRange > 0;

  @observable
  bool nextPageIsEmptyForMainBankAccountRange = false;

  @action
  void mainBankAccountSetSortRange(CompanyStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (mainBankAccountSortColumnIndexRange != sortColumnIndex) {
      mainBankAccountSortAscRange = true;
    } else {
      mainBankAccountSortAscRange = !mainBankAccountSortAscRange;
    }

    mainBankAccountSortColumnIndexRange = sortColumnIndex;
    mainBankAccountSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOptionalTypeCompanyMainBankAccountTableMainBankAccountRange',
      sortColumnIndex: mainBankAccountSortColumnIndexRange,
      sortColumnName: mainBankAccountSortColumnNameRange,
      sortAsc: mainBankAccountSortAscRange,
    );

    getRangeForMainBankAccount(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<BankAccountStore>> getRangeForMainBankAccount(CompanyStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForMainBankAccountRange = 0;
      }

      companyMainBankAccountStoreRangeFuture = ObservableFuture(_actorRepository.testOptionalTypeCompanyRangeOfMainBankAccountToUpdate(
        ownerStore,
        sortColumn: mainBankAccountSortColumnNameRange,
        sortAscending: mainBankAccountSortAscRange,
        queryLimit: queryLimit ?? mainBankAccountQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? mainBankAccountStoreRangeList.last : mainBankAccountStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankAccountStore> nextItemsList = await companyMainBankAccountStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForMainBankAccountRange = true;
        return mainBankAccountStoreRangeList;
      }

      nextPageIsEmptyForMainBankAccountRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForMainBankAccountRange++;
        } else {
          nextPageCounterForMainBankAccountRange--;
        }
      }

      mainBankAccountStoreRangeList.clear();
      mainBankAccountStoreRangeList.addAll(nextItemsList);
      return mainBankAccountStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of mainBankAccount";
      throw error;
    }
  }

  @action
  Future<void> setMainBankAccount(CompanyStore ownerStore, BankAccountStore selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanySetMainBankAccount(ownerStore, selectedStore);
      getMainBankAccount(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set mainBankAccount";
      throw error;
    }
  }

  @action
  Future<void> unsetMainBankAccount(CompanyStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyUnsetMainBankAccount(ownerStore);
      getMainBankAccount(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not unset mainBankAccount";
      throw error;
    }
  }
}

class CompanyMainBankAccountTablePage extends StatefulWidget {
  static const String title = 'Table - Main Bank Account';

  final CompanyStore ownerStore;

  const CompanyMainBankAccountTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CompanyMainBankAccountTablePageState(ownerStore: ownerStore);
}

class _CompanyMainBankAccountTablePageState extends State<CompanyMainBankAccountTablePage> {
  final CompanyStore ownerStore;

  final tableService = locator<TableService>();
  final CompanyMainBankAccountTablePageStore pageStore = CompanyMainBankAccountTablePageStore();
  final CompanyMainBankAccountTableConfig pageConfig = CompanyMainBankAccountTableConfig();
  CompanyMainBankAccountTablePageActions pageActions;

  _CompanyMainBankAccountTablePageState({@required this.ownerStore}) {
    if (pageConfig.mainBankAccountTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.mainBankAccountTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.mainBankAccountTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.mainBankAccountTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.mainBankAccountTableConfig.filtersHorizontalOrientation);

    // Rangeable sorting variables init with default values
    SortSettings mainBankAccountSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeCompanyMainBankAccountTableMainBankAccountRange',
      sortColumnIndex: pageConfig.mainBankAccountTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.mainBankAccountTableConfig.sortColumnName,
      sortAsc: pageConfig.mainBankAccountTableConfig.sortAsc,
    );

    pageStore.mainBankAccountSortColumnIndexRange = mainBankAccountSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.mainBankAccountSortColumnNameRange = mainBankAccountSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.mainBankAccountSortAscRange = mainBankAccountSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = CompanyMainBankAccountTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CompanyMainBankAccountTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getMainBankAccount(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getCompanyMainBankAccountTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getCompanyMainBankAccountTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getCompanyMainBankAccountTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getCompanyMainBankAccountTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
