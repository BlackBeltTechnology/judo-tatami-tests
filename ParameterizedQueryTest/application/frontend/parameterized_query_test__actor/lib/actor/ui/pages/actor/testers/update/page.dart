//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.actor.testers.update;

class ActorTestersUpdatePageStore extends _ActorTestersUpdatePageStore with _$ActorTestersUpdatePageStore {}

abstract class _ActorTestersUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState testOpButtonLoadingState;

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorTestersUpdatePageStore() {
    testOpButtonLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists(BuildContext context, ActorTestersUpdateConfig pageConfig) {}

  @observable
  TesterStore targetStore;

  final Map<String, ValidationError> validationAttributeErrorMessageMap = {
    'attribute': ValidationError(),
  };

  @action
  Future<void> refreshTester(TesterStore targetStore) async {
    targetStore.updateWith(await _actorRepository.parameterizedQueryTestTesterGetByIdentifier(targetStore));
  }

  @action
  Future<TesterStore> validate(TesterStore targetStore) async {
    return await _actorRepository.parameterizedQueryTestTesterValidateForUpdate(targetStore);
  }

  @action
  Future<String> uploadFile(String attributePath, PlatformFile file) async {
    return await _actorRepository.uploadFile(attributePath, file);
  }

  @action
  Future<void> downloadFile(String downloadToken) async {
    final file = await _actorRepository.downloadFile(downloadToken);
    await Downloader().downloadFile(file);
  }
}

class ActorTestersUpdatePage extends StatefulWidget {
  static const String title = 'Entity View';

  final TesterStore targetStore;

  const ActorTestersUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorTestersUpdatePageState(targetStore: targetStore);
}

class _ActorTestersUpdatePageState extends State<ActorTestersUpdatePage> {
  final TesterStore targetStore;

  final tableService = locator<TableService>();
  final ActorTestersUpdatePageStore pageStore = ActorTestersUpdatePageStore();
  final ActorTestersUpdateConfig pageConfig = ActorTestersUpdateConfig();
  ActorTestersUpdatePageActions pageActions;

  _ActorTestersUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    final messageHandler = locator<MessageHandler>();

    pageActions = ActorTestersUpdatePageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshTester(targetStore).then((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore, targetStore)
          : AppLocalizations.of(context).lookUpValue(context, ActorTestersUpdatePage.title));
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists(context, pageConfig);
    }).catchError((error) => messageHandler.handleApiException(context, error, 'Refresh'));
  }

  var inputWidgetKeyMap = {
    'attribute': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorTestersUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorTestersUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorTestersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorTestersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
