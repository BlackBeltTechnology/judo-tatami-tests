//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_companies.view;

class ActorECompaniesViewPageStore extends _ActorECompaniesViewPageStore with _$ActorECompaniesViewPageStore {}

abstract class _ActorECompaniesViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorECompaniesViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.bankAccounts != null)
      targetStore.bankAccounts.sort(ActorECompaniesViewPageStoreSortComparator.getBankAccountsSortComparator(bankAccountsSortColumnIndex, bankAccountsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  CompanyStore targetStore;

  @action
  Future<void> refreshCompany(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeCompanyGetByIdentifier(
        targetStore,
        mask: '{name,address,nameAndAddress,regNumber,bankAccounts{number,deposit,withdrawal,credit,bankName}}',
      ));

      targetStore.mainBankAccount = await _actorRepository.testOptionalTypeCompanyMainBankAccountGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::Company";
      throw error;
    }
  }

  @action
  Future<void> updateCompany(CompanyStore newTargetStore, CompanyStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyUpdate(newTargetStore);
      await refreshCompany(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::Company";
      throw error;
    }
  }

  @action
  Future<void> deleteCompany(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeCompanyDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete eCompanies";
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
  List<BankAccountStore> get bankAccountsTablePagingList {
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
  void bankAccountsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, CompanyStore store) {
    if (bankAccountsSortColumnIndex != sortColumnIndex) {
      bankAccountsSortAsc = true;
    } else {
      bankAccountsSortAsc = !bankAccountsSortAsc;
    }
    bankAccountsSortColumnIndex = sortColumnIndex;
    bankAccountsSortColumnName = sortColumnName;
    bankAccountsSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOptionalTypeActorECompaniesViewBankAccounts',
      sortColumnIndex: bankAccountsSortColumnIndex,
      sortColumnName: bankAccountsSortColumnName,
      sortAsc: bankAccountsSortAsc,
    );

    store.bankAccounts.sort(sortCompare);
  }

  // BankAccounts aggregation actions

  @observable
  ObservableFuture companyBankAccountsStoreFuture;

//OPERATIONS
}

class ActorECompaniesViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorECompaniesViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorECompaniesViewPageState(idParam: idParam);
}

class _ActorECompaniesViewPageState extends State<ActorECompaniesViewPage> {
  final String idParam;
  CompanyStore targetStore;

  final tableService = locator<TableService>();
  final ActorECompaniesViewPageStore pageStore = ActorECompaniesViewPageStore();
  final ActorECompaniesViewConfig pageConfig = ActorECompaniesViewConfig();
  ActorECompaniesViewPageActions pageActions;

  _ActorECompaniesViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings bankAccountsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorECompaniesViewBankAccounts',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndex = bankAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnName = bankAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAsc = bankAccountsSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = CompanyStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorECompaniesViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshCompany(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorECompaniesViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorECompaniesViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorECompaniesViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorECompaniesViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorECompaniesViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
