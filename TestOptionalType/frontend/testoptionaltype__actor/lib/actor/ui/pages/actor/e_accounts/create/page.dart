//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_accounts.create;

class ActorEAccountsCreatePageStore extends _ActorEAccountsCreatePageStore with _$ActorEAccountsCreatePageStore {}

abstract class _ActorEAccountsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorEAccountsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankAccountStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'bankName': ErrorMessage(),
    'credit': ErrorMessage(),
    'deposit': ErrorMessage(),
    'number': ErrorMessage(),
    'withdrawal': ErrorMessage(),
    'bank': ErrorMessage(),
  }.asObservable();

  @action
  Future<BankAccountStore> getDefaults() async {
    try {
      return await _actorRepository.testOptionalTypeBankAccountDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<BankAccountStore> validate(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeActorEAccountsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate eAccounts";
      throw error;
    }
  }
}

class ActorEAccountsCreatePage extends StatefulWidget {
  static const String title = 'Form - Bank Account';

  const ActorEAccountsCreatePage({Key key}) : super(key: key);

  @override
  _ActorEAccountsCreatePageState createState() => _ActorEAccountsCreatePageState();
}

class _ActorEAccountsCreatePageState extends State<ActorEAccountsCreatePage> {
  final BankAccountStore targetStore = BankAccountStore();

  final tableService = locator<TableService>();
  final ActorEAccountsCreatePageStore pageStore = ActorEAccountsCreatePageStore();
  final ActorEAccountsCreateConfig pageConfig = ActorEAccountsCreateConfig();
  ActorEAccountsCreatePageActions pageActions;

  Future<BankAccountStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorEAccountsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorEAccountsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEAccountsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'number': GlobalKey(),
    'deposit': GlobalKey(),
    'withdrawal': GlobalKey(),
    'credit': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorEAccountsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorEAccountsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorEAccountsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorEAccountsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<BankAccountStore>(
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
