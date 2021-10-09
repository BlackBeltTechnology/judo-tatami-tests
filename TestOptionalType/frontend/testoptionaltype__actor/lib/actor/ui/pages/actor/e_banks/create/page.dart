//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_banks.create;

class ActorEBanksCreatePageStore extends _ActorEBanksCreatePageStore with _$ActorEBanksCreatePageStore {}

abstract class _ActorEBanksCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorEBanksCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'name': ErrorMessage(),
    'bankAccounts': ErrorMessage(),
  }.asObservable();

  @action
  Future<BankStore> getDefaults() async {
    try {
      return await _actorRepository.testOptionalTypeBankDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<BankStore> validate(BankStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeActorEBanksValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate eBanks";
      throw error;
    }
  }
}

class ActorEBanksCreatePage extends StatefulWidget {
  static const String title = 'Form - Bank';

  const ActorEBanksCreatePage({Key key}) : super(key: key);

  @override
  _ActorEBanksCreatePageState createState() => _ActorEBanksCreatePageState();
}

class _ActorEBanksCreatePageState extends State<ActorEBanksCreatePage> {
  final BankStore targetStore = BankStore();

  final tableService = locator<TableService>();
  final ActorEBanksCreatePageStore pageStore = ActorEBanksCreatePageStore();
  final ActorEBanksCreateConfig pageConfig = ActorEBanksCreateConfig();
  ActorEBanksCreatePageActions pageActions;

  Future<BankStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorEBanksCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorEBanksCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEBanksCreatePage.title));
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
        return getActorEBanksCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorEBanksCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorEBanksCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorEBanksCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<BankStore>(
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
