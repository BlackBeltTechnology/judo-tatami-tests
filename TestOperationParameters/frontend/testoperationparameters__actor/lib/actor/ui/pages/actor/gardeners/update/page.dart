//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardeners.update;

class ActorGardenersUpdatePageStore extends _ActorGardenersUpdatePageStore with _$ActorGardenersUpdatePageStore {}

abstract class _ActorGardenersUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState mownTheLawnLoadingState;
  LoadingState growFlowersLoadingState;
  LoadingState createGardenLoadingState;
  LoadingState pickFlowersLoadingState;

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorGardenersUpdatePageStore() {
    mownTheLawnLoadingState = LoadingState(pageState.setDisabledByLoading);
    growFlowersLoadingState = LoadingState(pageState.setDisabledByLoading);
    createGardenLoadingState = LoadingState(pageState.setDisabledByLoading);
    pickFlowersLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshGardenerInfo(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGardenerInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::GardenerInfo";
      throw error;
    }
  }

  @action
  Future<GardenerInfoStore> validate(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersGardenerInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOperationParameters::GardenerInfo";
      throw error;
    }
  }
}

class ActorGardenersUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final GardenerInfoStore targetStore;

  const ActorGardenersUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorGardenersUpdatePageState(targetStore: targetStore);
}

class _ActorGardenersUpdatePageState extends State<ActorGardenersUpdatePage> {
  final GardenerInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorGardenersUpdatePageStore pageStore = ActorGardenersUpdatePageStore();
  final ActorGardenersUpdateConfig pageConfig = ActorGardenersUpdateConfig();
  ActorGardenersUpdatePageActions pageActions;

  _ActorGardenersUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorGardenersUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardenersUpdatePage.title) + ' - ${targetStore.name}');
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
        return getActorGardenersUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorGardenersUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorGardenersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorGardenersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
