//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardeners.create;

class ActorGardenersCreatePageStore extends _ActorGardenersCreatePageStore with _$ActorGardenersCreatePageStore {}

abstract class _ActorGardenersCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorGardenersCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GardenerInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
    'nameStartsWithJ': ErrorMessage(),
  }.asObservable();

  @action
  Future<GardenerInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testOperationParametersGardenerInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<GardenerInfoStore> validate(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersActorGardenersValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate gardeners";
      throw error;
    }
  }
}

class ActorGardenersCreatePage extends StatefulWidget {
  static const String title = 'Form - Gardener Info';

  const ActorGardenersCreatePage({Key key}) : super(key: key);

  @override
  _ActorGardenersCreatePageState createState() => _ActorGardenersCreatePageState();
}

class _ActorGardenersCreatePageState extends State<ActorGardenersCreatePage> {
  final GardenerInfoStore targetStore = GardenerInfoStore();

  final tableService = locator<TableService>();
  final ActorGardenersCreatePageStore pageStore = ActorGardenersCreatePageStore();
  final ActorGardenersCreateConfig pageConfig = ActorGardenersCreateConfig();
  ActorGardenersCreatePageActions pageActions;

  Future<GardenerInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorGardenersCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorGardenersCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardenersCreatePage.title));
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
        return getActorGardenersCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorGardenersCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorGardenersCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorGardenersCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<GardenerInfoStore>(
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
