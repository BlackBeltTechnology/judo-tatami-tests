//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.query_result.query_containers.view;

class QueryResultQueryContainersViewPageStore extends _QueryResultQueryContainersViewPageStore with _$QueryResultQueryContainersViewPageStore {}

abstract class _QueryResultQueryContainersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _QueryResultQueryContainersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists(BuildContext context, QueryResultQueryContainersViewConfig pageConfig) {}

  @observable
  QueryContainerStore targetStore;

  @action
  Future<void> refreshQueryContainer(QueryContainerStore targetStore) async {
    targetStore.updateWith(await _actorRepository.parameterizedQueryTestQueryContainerGetByIdentifier(
      targetStore,
      mask: '{attribute}',
    ));
  }

  @action
  Future<void> downloadFile(String downloadToken) async {
    final file = await _actorRepository.downloadFile(downloadToken);
    await Downloader().downloadFile(file);
  }

  //OPERATIONS

}

class QueryResultQueryContainersViewPage extends StatefulWidget {
  static const String title = 'Entity View';

  final QueryContainerStore targetStore;
  final QueryResultStore ownerStore;

  const QueryResultQueryContainersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QueryResultQueryContainersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _QueryResultQueryContainersViewPageState extends State<QueryResultQueryContainersViewPage> {
  QueryContainerStore targetStore;
  final QueryResultStore ownerStore;

  final tableService = locator<TableService>();
  final QueryResultQueryContainersViewPageStore pageStore = QueryResultQueryContainersViewPageStore();
  final QueryResultQueryContainersViewConfig pageConfig = QueryResultQueryContainersViewConfig();
  QueryResultQueryContainersViewPageActions pageActions;

  _QueryResultQueryContainersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();
    final messageHandler = locator<MessageHandler>();

    pageStore.targetStore = targetStore;
    pageActions = QueryResultQueryContainersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshQueryContainer(targetStore).then((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore, targetStore)
          : AppLocalizations.of(context).lookUpValue(context, QueryResultQueryContainersViewPage.title));
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists(context, pageConfig);
    }).catchError((error) => messageHandler.handleApiException(context, error, 'Refresh'));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getQueryResultQueryContainersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getQueryResultQueryContainersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getQueryResultQueryContainersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getQueryResultQueryContainersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
