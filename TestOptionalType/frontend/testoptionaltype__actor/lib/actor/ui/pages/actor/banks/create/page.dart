//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.banks.create;

class ActorBanksCreatePageStore extends _ActorBanksCreatePageStore with _$ActorBanksCreatePageStore {}

abstract class _ActorBanksCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorBanksCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'name': ErrorMessage(),
    'bankAccounts': ErrorMessage(),
  }.asObservable();

  @action
  Future<BankInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testOptionalTypeBankInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<BankInfoStore> validate(BankInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeActorBanksValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate banks";
      throw error;
    }
  }
}

class ActorBanksCreatePage extends StatefulWidget {
  static const String title = 'Form - Bank Info';

  const ActorBanksCreatePage({Key key}) : super(key: key);

  @override
  _ActorBanksCreatePageState createState() => _ActorBanksCreatePageState();
}

class _ActorBanksCreatePageState extends State<ActorBanksCreatePage> {
  final BankInfoStore targetStore = BankInfoStore();

  final tableService = locator<TableService>();
  final ActorBanksCreatePageStore pageStore = ActorBanksCreatePageStore();
  final ActorBanksCreateConfig pageConfig = ActorBanksCreateConfig();
  ActorBanksCreatePageActions pageActions;

  Future<BankInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorBanksCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorBanksCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorBanksCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
    'address': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorBanksCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorBanksCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorBanksCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorBanksCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<BankInfoStore>(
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
