//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.query_result.static_query_containers.view;

class QueryResultStaticQueryContainersViewPageStore extends _QueryResultStaticQueryContainersViewPageStore
    with _$QueryResultStaticQueryContainersViewPageStore {}

abstract class _QueryResultStaticQueryContainersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _QueryResultStaticQueryContainersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists(BuildContext context, QueryResultStaticQueryContainersViewConfig pageConfig) {}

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

class QueryResultStaticQueryContainersViewPage extends StatefulWidget {
  static const String title = 'Entity View';

  final QueryContainerStore targetStore;
  final QueryResultStore ownerStore;

  const QueryResultStaticQueryContainersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QueryResultStaticQueryContainersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _QueryResultStaticQueryContainersViewPageState extends State<QueryResultStaticQueryContainersViewPage> {
  QueryContainerStore targetStore;
  final QueryResultStore ownerStore;

  final tableService = locator<TableService>();
  final QueryResultStaticQueryContainersViewPageStore pageStore = QueryResultStaticQueryContainersViewPageStore();
  final QueryResultStaticQueryContainersViewConfig pageConfig = QueryResultStaticQueryContainersViewConfig();
  QueryResultStaticQueryContainersViewPageActions pageActions;

  _QueryResultStaticQueryContainersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();
    final messageHandler = locator<MessageHandler>();

    pageStore.targetStore = targetStore;
    pageActions = QueryResultStaticQueryContainersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshQueryContainer(targetStore).then((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore, targetStore)
          : AppLocalizations.of(context).lookUpValue(context, QueryResultStaticQueryContainersViewPage.title));
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists(context, pageConfig);
    }).catchError((error) => messageHandler.handleApiException(context, error, 'Refresh'));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getQueryResultStaticQueryContainersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getQueryResultStaticQueryContainersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getQueryResultStaticQueryContainersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getQueryResultStaticQueryContainersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
