//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.florists.create;

class ActorFloristsCreatePageStore extends _ActorFloristsCreatePageStore with _$ActorFloristsCreatePageStore {}

abstract class _ActorFloristsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorFloristsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  FloristInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
  }.asObservable();

  @action
  Future<FloristInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testOperationParametersFloristInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<FloristInfoStore> validate(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersActorFloristsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate florists";
      throw error;
    }
  }
}

class ActorFloristsCreatePage extends StatefulWidget {
  static const String title = 'Form - Florist Info';

  const ActorFloristsCreatePage({Key key}) : super(key: key);

  @override
  _ActorFloristsCreatePageState createState() => _ActorFloristsCreatePageState();
}

class _ActorFloristsCreatePageState extends State<ActorFloristsCreatePage> {
  final FloristInfoStore targetStore = FloristInfoStore();

  final tableService = locator<TableService>();
  final ActorFloristsCreatePageStore pageStore = ActorFloristsCreatePageStore();
  final ActorFloristsCreateConfig pageConfig = ActorFloristsCreateConfig();
  ActorFloristsCreatePageActions pageActions;

  Future<FloristInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorFloristsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorFloristsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFloristsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorFloristsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorFloristsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorFloristsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorFloristsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<FloristInfoStore>(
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
