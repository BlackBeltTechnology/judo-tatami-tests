//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.companies.update;

class ActorCompaniesUpdatePageStore extends _ActorCompaniesUpdatePageStore with _$ActorCompaniesUpdatePageStore {}

abstract class _ActorCompaniesUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorCompaniesUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.bankAccounts != null)
      targetStore.bankAccounts
          .sort(ActorCompaniesUpdatePageStoreSortComparator.getBankAccountsSortComparator(bankAccountsSortColumnIndex, bankAccountsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  CompanyInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'name': ErrorMessage(),
    'nameAndAddress': ErrorMessage(),
    'nameAndRegNumber': ErrorMessage(),
    'bankAccounts': ErrorMessage(),
    'mainAccount': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshCompanyInfo(CompanyInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeCompanyInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::CompanyInfo";
      throw error;
    }
  }

  @action
  Future<CompanyInfoStore> validate(CompanyInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeCompanyInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOptionalType::CompanyInfo";
      throw error;
    }
  }

  @observable
  int bankAccountsQueryLimit = (3.0 - 2).round();

  // BankAccounts embedded table paging

  @computed
  int get bankAccountsTableItemsRangeStart => bankAccountsTablePageNumber * bankAccountsQueryLimit + 1;

  @computed
  int get bankAccountsTableItemsRangeEnd => bankAccountsTableItemsRangeStart - 1 + bankAccountsTablePagingList.length;

  @observable
  int bankAccountsTablePageNumber = 0;

  @computed
  bool get bankAccountsTablePreviousEnable => bankAccountsTablePageNumber > 0;

  @computed
  bool get bankAccountsTableNextEnable => (bankAccountsTablePageNumber * bankAccountsQueryLimit + bankAccountsQueryLimit) < targetStore.bankAccounts.length;

  @action
  void bankAccountsTableNextPage() {
    if (bankAccountsTableNextEnable) {
      bankAccountsTablePageNumber++;
    }
  }

  @action
  void bankAccountsTablePreviousPage() {
    if (bankAccountsTablePreviousEnable) {
      bankAccountsTablePageNumber--;
    }
  }

  @computed
  List<BankAccountInfoStore> get bankAccountsTablePagingList {
    int subListStart = bankAccountsTablePageNumber * bankAccountsQueryLimit;
    int subListEnd;
    if (bankAccountsTableNextEnable) {
      subListEnd = subListStart + bankAccountsQueryLimit;
    } else {
      subListEnd = targetStore.bankAccounts.length;
    }
    return targetStore.bankAccounts.sublist(subListStart, subListEnd);
  }

  // BankAccounts range actions

  @observable
  int mainAccountQueryLimit = 5; // For judo link setter dialog

  // MainAccount range actions

  @observable
  ObservableFuture companyInfoMainAccountStoreRangeFuture;

  @observable
  int mainAccountSortColumnIndexRange;

  @observable
  String mainAccountSortColumnNameRange;

  @observable
  bool mainAccountSortAscRange;

  @observable
  List<BankAccountInfoStore> mainAccountStoreRangeList = ObservableList<BankAccountInfoStore>();

  @computed
  int get mainAccountTableForRangeItemsRangeStart => nextPageCounterForMainAccountRange * mainAccountQueryLimit + 1;

  @computed
  int get mainAccountTableForRangeItemsRangeEnd => mainAccountTableForRangeItemsRangeStart - 1 + mainAccountStoreRangeList.length;

  @computed
  bool get nextButtonEnableForMainAccountRange => mainAccountStoreRangeList.length == mainAccountQueryLimit && !nextPageIsEmptyForMainAccountRange;

  @observable
  int nextPageCounterForMainAccountRange = 0;

  @computed
  bool get previousButtonEnableForMainAccountRange => nextPageCounterForMainAccountRange > 0;

  @observable
  bool nextPageIsEmptyForMainAccountRange = false;

  @action
  void mainAccountSetSortRange(CompanyInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (mainAccountSortColumnIndexRange != sortColumnIndex) {
      mainAccountSortAscRange = true;
    } else {
      mainAccountSortAscRange = !mainAccountSortAscRange;
    }

    mainAccountSortColumnIndexRange = sortColumnIndex;
    mainAccountSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOptionalTypeActorCompaniesEditMainAccountRange',
      sortColumnIndex: mainAccountSortColumnIndexRange,
      sortColumnName: mainAccountSortColumnNameRange,
      sortAsc: mainAccountSortAscRange,
    );

    getRangeForMainAccount(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<BankAccountInfoStore>> getRangeForMainAccount(CompanyInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForMainAccountRange = 0;
      }

      companyInfoMainAccountStoreRangeFuture = ObservableFuture(_actorRepository.testOptionalTypeCompanyInfoRangeOfMainAccountToUpdate(
        ownerStore,
        sortColumn: mainAccountSortColumnNameRange,
        sortAscending: mainAccountSortAscRange,
        queryLimit: queryLimit ?? mainAccountQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? mainAccountStoreRangeList.last : mainAccountStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankAccountInfoStore> nextItemsList = await companyInfoMainAccountStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForMainAccountRange = true;
        return mainAccountStoreRangeList;
      }

      nextPageIsEmptyForMainAccountRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForMainAccountRange++;
        } else {
          nextPageCounterForMainAccountRange--;
        }
      }

      mainAccountStoreRangeList.clear();
      mainAccountStoreRangeList.addAll(nextItemsList);
      return mainAccountStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of mainAccount";
      throw error;
    }
  }

  // BankAccounts embedded table order

  @observable
  int bankAccountsSortColumnIndex;

  @observable
  String bankAccountsSortColumnName;

  @observable
  bool bankAccountsSortAsc;

  @observable
  Comparator bankAccountsSortCompare;

  @action
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, CompanyInfoStore store) {
    if (bankAccountsSortColumnIndex != sortColumnIndex) {
      bankAccountsSortAsc = true;
    } else {
      bankAccountsSortAsc = !bankAccountsSortAsc;
    }
    bankAccountsSortColumnIndex = sortColumnIndex;
    bankAccountsSortColumnName = sortColumnName;
    bankAccountsSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOptionalTypeActorCompaniesEditBankAccounts',
      sortColumnIndex: bankAccountsSortColumnIndex,
      sortColumnName: bankAccountsSortColumnName,
      sortAsc: bankAccountsSortAsc,
    );

    store.bankAccounts.sort(sortCompare);
  }

  // BankAccounts aggregation actions

  @observable
  ObservableFuture companyInfoBankAccountsStoreFuture;

  // MainAccount embedded table order

  // MainAccount aggregation actions

  @observable
  ObservableFuture companyInfoMainAccountStoreFuture;

  @action
  Future<void> setMainAccount(CompanyInfoStore ownerStore, BankAccountInfoStore selectedStore) async {
    try {
      ownerStore.mainAccount = selectedStore;
    } on ApiException catch (error) {
      errorMessage = "Could not set mainAccount";
      throw error;
    }
  }

  @action
  Future<void> unsetMainAccount(CompanyInfoStore ownerStore) async {
    try {
      ownerStore.mainAccount = null;
    } on ApiException catch (error) {
      errorMessage = "Could not unset mainAccount";
      throw error;
    }
  }
}

class ActorCompaniesUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final CompanyInfoStore targetStore;

  const ActorCompaniesUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorCompaniesUpdatePageState(targetStore: targetStore);
}

class _ActorCompaniesUpdatePageState extends State<ActorCompaniesUpdatePage> {
  final CompanyInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorCompaniesUpdatePageStore pageStore = ActorCompaniesUpdatePageStore();
  final ActorCompaniesUpdateConfig pageConfig = ActorCompaniesUpdateConfig();
  ActorCompaniesUpdatePageActions pageActions;

  _ActorCompaniesUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    SortSettings mainAccountLinkRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorCompaniesEditMainAccountRange',
      sortColumnIndex: pageConfig.mainAccountTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.mainAccountTableConfig.sortColumnName,
      sortAsc: pageConfig.mainAccountTableConfig.sortAsc,
    );

    pageStore.mainAccountSortColumnIndexRange = mainAccountLinkRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.mainAccountSortColumnNameRange = mainAccountLinkRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.mainAccountSortAscRange = mainAccountLinkRangeSortSettings.sortAsc;

    /// Aggregate table sorting variables init with default values
    SortSettings bankAccountsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorCompaniesEditBankAccounts',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndex = bankAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnName = bankAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAsc = bankAccountsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorCompaniesUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorCompaniesUpdatePage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'address': GlobalKey(),
    'name': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorCompaniesUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorCompaniesUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorCompaniesUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorCompaniesUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
