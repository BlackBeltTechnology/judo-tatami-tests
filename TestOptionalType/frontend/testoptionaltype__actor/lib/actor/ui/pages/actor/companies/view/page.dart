//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.companies.view;

class ActorCompaniesViewPageStore extends _ActorCompaniesViewPageStore with _$ActorCompaniesViewPageStore {}

abstract class _ActorCompaniesViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorCompaniesViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.bankAccounts != null)
      targetStore.bankAccounts.sort(ActorCompaniesViewPageStoreSortComparator.getBankAccountsSortComparator(bankAccountsSortColumnIndex, bankAccountsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  CompanyInfoStore targetStore;

  @action
  Future<void> refreshCompanyInfo(CompanyInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeCompanyInfoGetByIdentifier(
        targetStore,
        mask:
            '{address,name,nameAndAddress,nameAndRegNumber,bankAccounts{credit,number,withdrawal,deposit,balance,bankName},mainAccount{credit,number,withdrawal,deposit,balance,bankName}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::CompanyInfo";
      throw error;
    }
  }

  @action
  Future<void> updateCompanyInfo(CompanyInfoStore newTargetStore, CompanyInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyInfoUpdate(newTargetStore);
      await refreshCompanyInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::CompanyInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteCompanyInfo(CompanyInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete companies";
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
      'TestOptionalTypeActorCompaniesViewBankAccounts',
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

//OPERATIONS
  @action
  Future<void> testOptionalTypeCompanyInfoInit() async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyInfoInit();
    } on ApiException catch (error) {
      errorMessage = "Could not call operation init";
      throw error;
    }
  }
}

class ActorCompaniesViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorCompaniesViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorCompaniesViewPageState(idParam: idParam);
}

class _ActorCompaniesViewPageState extends State<ActorCompaniesViewPage> {
  final String idParam;
  CompanyInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorCompaniesViewPageStore pageStore = ActorCompaniesViewPageStore();
  final ActorCompaniesViewConfig pageConfig = ActorCompaniesViewConfig();
  ActorCompaniesViewPageActions pageActions;

  _ActorCompaniesViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings bankAccountsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorCompaniesViewBankAccounts',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndex = bankAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnName = bankAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAsc = bankAccountsSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = CompanyInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorCompaniesViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshCompanyInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorCompaniesViewPage.title) + ' - ${targetStore.address}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorCompaniesViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorCompaniesViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorCompaniesViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorCompaniesViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
