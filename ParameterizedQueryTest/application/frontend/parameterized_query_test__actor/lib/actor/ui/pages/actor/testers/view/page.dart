//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.actor.testers.view;

class ActorTestersViewPageStore extends _ActorTestersViewPageStore with _$ActorTestersViewPageStore {}

abstract class _ActorTestersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState testOpButtonLoadingState;

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorTestersViewPageStore() {
    testOpButtonLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists(BuildContext context, ActorTestersViewConfig pageConfig) {}

  @observable
  TesterStore targetStore;

  @action
  Future<void> refreshTester(TesterStore targetStore) async {
    targetStore.updateWith(await _actorRepository.parameterizedQueryTestTesterGetByIdentifier(
      targetStore,
      mask: '{attribute}',
    ));
  }

  @action
  Future<void> updateTester(TesterStore newTargetStore, TesterStore oldTargetStore) async {
    await _actorRepository.parameterizedQueryTestTesterUpdate(newTargetStore);
    await refreshTester(oldTargetStore);
  }

  @action
  Future<void> deleteTester(TesterStore targetStore) async {
    await _actorRepository.parameterizedQueryTestTesterDelete(targetStore);
  }

  @action
  Future<void> downloadFile(String downloadToken) async {
    final file = await _actorRepository.downloadFile(downloadToken);
    await Downloader().downloadFile(file);
  }

  //OPERATIONS
  @action
  Future<QueryResultStore> parameterizedQueryTestTesterTestOp(TesterStore ownerStore) async {
    return await _actorRepository.parameterizedQueryTestTesterTestOp(ownerStore);
  }
}

class ActorTestersViewPage extends StatefulWidget {
  static const String title = 'Entity View';

  final String idParam;

  const ActorTestersViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorTestersViewPageState(idParam: idParam);
}

class _ActorTestersViewPageState extends State<ActorTestersViewPage> {
  final String idParam;
  TesterStore targetStore;

  final tableService = locator<TableService>();
  final ActorTestersViewPageStore pageStore = ActorTestersViewPageStore();
  final ActorTestersViewConfig pageConfig = ActorTestersViewConfig();
  ActorTestersViewPageActions pageActions;

  _ActorTestersViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();
    final messageHandler = locator<MessageHandler>();

    targetStore = TesterStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorTestersViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshTester(targetStore).then((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore, targetStore)
          : AppLocalizations.of(context).lookUpValue(context, ActorTestersViewPage.title));
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists(context, pageConfig);
    }).catchError((error) => messageHandler.handleApiException(context, error, 'Refresh'));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorTestersViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorTestersViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorTestersViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorTestersViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
