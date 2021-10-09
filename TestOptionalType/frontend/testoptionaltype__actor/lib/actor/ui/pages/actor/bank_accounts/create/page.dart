//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.bank_accounts.create;

class ActorBankAccountsCreatePageStore extends _ActorBankAccountsCreatePageStore with _$ActorBankAccountsCreatePageStore {}

abstract class _ActorBankAccountsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorBankAccountsCreatePageStore() {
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
  Future<BankAccountInfoStore> validate(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeActorBankAccountsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate bankAccounts";
      throw error;
    }
  }
}

class ActorBankAccountsCreatePage extends StatefulWidget {
  static const String title = 'Form - Bank Account Info';

  const ActorBankAccountsCreatePage({Key key}) : super(key: key);

  @override
  _ActorBankAccountsCreatePageState createState() => _ActorBankAccountsCreatePageState();
}

class _ActorBankAccountsCreatePageState extends State<ActorBankAccountsCreatePage> {
  final BankAccountInfoStore targetStore = BankAccountInfoStore();

  final tableService = locator<TableService>();
  final ActorBankAccountsCreatePageStore pageStore = ActorBankAccountsCreatePageStore();
  final ActorBankAccountsCreateConfig pageConfig = ActorBankAccountsCreateConfig();
  ActorBankAccountsCreatePageActions pageActions;

  Future<BankAccountInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorBankAccountsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorBankAccountsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorBankAccountsCreatePage.title));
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
        return getActorBankAccountsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorBankAccountsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorBankAccountsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorBankAccountsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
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
