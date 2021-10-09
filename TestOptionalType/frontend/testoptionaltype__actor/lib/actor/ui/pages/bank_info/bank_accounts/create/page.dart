//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank_info.bank_accounts.create;

class BankInfoBankAccountsCreatePageStore extends _BankInfoBankAccountsCreatePageStore with _$BankInfoBankAccountsCreatePageStore {}

abstract class _BankInfoBankAccountsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _BankInfoBankAccountsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankAccountInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'balance': ErrorMessage(),
    'bankName': ErrorMessage(),
    'credit': ErrorMessage(),
    'deposit': ErrorMessage(),
    'number': ErrorMessage(),
    'withdrawal': ErrorMessage(),
    'bank': ErrorMessage(),
  }.asObservable();

  @action
  Future<BankAccountInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testOptionalTypeBankAccountInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<BankAccountInfoStore> validate(BankInfoStore ownerStore, BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeBankInfoBankAccountsValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate bankAccounts";
      throw error;
    }
  }
}

class BankInfoBankAccountsCreatePage extends StatefulWidget {
  static const String title = 'Form - Bank Account Info';

  final BankInfoStore ownerStore;

  const BankInfoBankAccountsCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _BankInfoBankAccountsCreatePageState createState() => _BankInfoBankAccountsCreatePageState(ownerStore: ownerStore);
}

class _BankInfoBankAccountsCreatePageState extends State<BankInfoBankAccountsCreatePage> {
  final BankAccountInfoStore targetStore = BankAccountInfoStore();
  final BankInfoStore ownerStore;

  final tableService = locator<TableService>();
  final BankInfoBankAccountsCreatePageStore pageStore = BankInfoBankAccountsCreatePageStore();
  final BankInfoBankAccountsCreateConfig pageConfig = BankInfoBankAccountsCreateConfig();
  BankInfoBankAccountsCreatePageActions pageActions;

  Future<BankAccountInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _BankInfoBankAccountsCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = BankInfoBankAccountsCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankInfoBankAccountsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'credit': GlobalKey(),
    'number': GlobalKey(),
    'withdrawal': GlobalKey(),
    'deposit': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBankInfoBankAccountsCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBankInfoBankAccountsCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBankInfoBankAccountsCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getBankInfoBankAccountsCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<BankAccountInfoStore>(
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
