//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_companies.update;

class ActorECompaniesUpdatePageStore extends _ActorECompaniesUpdatePageStore with _$ActorECompaniesUpdatePageStore {}

abstract class _ActorECompaniesUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorECompaniesUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.bankAccounts != null)
      targetStore.bankAccounts
          .sort(ActorECompaniesUpdatePageStoreSortComparator.getBankAccountsSortComparator(bankAccountsSortColumnIndex, bankAccountsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  CompanyStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'name': ErrorMessage(),
    'nameAndAddress': ErrorMessage(),
    'regNumber': ErrorMessage(),
    'bankAccounts': ErrorMessage(),
    'mainBankAccount': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshCompany(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeCompanyGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::Company";
      throw error;
    }
  }

  @action
  Future<CompanyStore> validate(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeCompanyValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOptionalType::Company";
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

  // BankAccounts range actions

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
      'TestOptionalTypeActorECompaniesEditBankAccounts',
      sortColumnIndex: bankAccountsSortColumnIndex,
      sortColumnName: bankAccountsSortColumnName,
      sortAsc: bankAccountsSortAsc,
    );

    store.bankAccounts.sort(sortCompare);
  }

  // BankAccounts aggregation actions

  @observable
  ObservableFuture companyBankAccountsStoreFuture;
}

class ActorECompaniesUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final CompanyStore targetStore;

  const ActorECompaniesUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorECompaniesUpdatePageState(targetStore: targetStore);
}

class _ActorECompaniesUpdatePageState extends State<ActorECompaniesUpdatePage> {
  final CompanyStore targetStore;

  final tableService = locator<TableService>();
  final ActorECompaniesUpdatePageStore pageStore = ActorECompaniesUpdatePageStore();
  final ActorECompaniesUpdateConfig pageConfig = ActorECompaniesUpdateConfig();
  ActorECompaniesUpdatePageActions pageActions;

  _ActorECompaniesUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Aggregate table sorting variables init with default values
    SortSettings bankAccountsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorECompaniesEditBankAccounts',
      sortColumnIndex: pageConfig.bankAccountsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.bankAccountsTableConfig.sortColumnName,
      sortAsc: pageConfig.bankAccountsTableConfig.sortAsc,
    );

    pageStore.bankAccountsSortColumnIndex = bankAccountsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.bankAccountsSortColumnName = bankAccountsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.bankAccountsSortAsc = bankAccountsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorECompaniesUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorECompaniesUpdatePage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
    'address': GlobalKey(),
    'regNumber': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorECompaniesUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorECompaniesUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorECompaniesUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorECompaniesUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
