//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_companies.create;

class ActorECompaniesCreatePageStore extends _ActorECompaniesCreatePageStore with _$ActorECompaniesCreatePageStore {}

abstract class _ActorECompaniesCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorECompaniesCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  Future<CompanyStore> getDefaults() async {
    try {
      return await _actorRepository.testOptionalTypeCompanyDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<CompanyStore> validate(CompanyStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeActorECompaniesValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate eCompanies";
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
      'TestOptionalTypeActorECompaniesCreateBankAccounts',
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

class ActorECompaniesCreatePage extends StatefulWidget {
  static const String title = 'Form - Company';

  const ActorECompaniesCreatePage({Key key}) : super(key: key);

  @override
  _ActorECompaniesCreatePageState createState() => _ActorECompaniesCreatePageState();
}

class _ActorECompaniesCreatePageState extends State<ActorECompaniesCreatePage> {
  final CompanyStore targetStore = CompanyStore();

  final tableService = locator<TableService>();
  final ActorECompaniesCreatePageStore pageStore = ActorECompaniesCreatePageStore();
  final ActorECompaniesCreateConfig pageConfig = ActorECompaniesCreateConfig();
  ActorECompaniesCreatePageActions pageActions;

  Future<CompanyStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorECompaniesCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorECompaniesCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorECompaniesCreatePage.title));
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
        return getActorECompaniesCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorECompaniesCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorECompaniesCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorECompaniesCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<CompanyStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.updateWith(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
