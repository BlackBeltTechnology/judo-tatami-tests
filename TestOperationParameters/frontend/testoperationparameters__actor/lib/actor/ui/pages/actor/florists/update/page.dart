//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.florists.update;

class ActorFloristsUpdatePageStore extends _ActorFloristsUpdatePageStore with _$ActorFloristsUpdatePageStore {}

abstract class _ActorFloristsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState createBouquetPlanLoadingState;
  LoadingState createBouquetLoadingState;
  LoadingState decorateGardenLoadingState;

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorFloristsUpdatePageStore() {
    createBouquetPlanLoadingState = LoadingState(pageState.setDisabledByLoading);
    createBouquetLoadingState = LoadingState(pageState.setDisabledByLoading);
    decorateGardenLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  FloristInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshFloristInfo(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersFloristInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::FloristInfo";
      throw error;
    }
  }

  @action
  Future<FloristInfoStore> validate(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersFloristInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOperationParameters::FloristInfo";
      throw error;
    }
  }
}

class ActorFloristsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final FloristInfoStore targetStore;

  const ActorFloristsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorFloristsUpdatePageState(targetStore: targetStore);
}

class _ActorFloristsUpdatePageState extends State<ActorFloristsUpdatePage> {
  final FloristInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorFloristsUpdatePageStore pageStore = ActorFloristsUpdatePageStore();
  final ActorFloristsUpdateConfig pageConfig = ActorFloristsUpdateConfig();
  ActorFloristsUpdatePageActions pageActions;

  _ActorFloristsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorFloristsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFloristsUpdatePage.title) + ' - ${targetStore.name}');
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
        return getActorFloristsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorFloristsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorFloristsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorFloristsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
