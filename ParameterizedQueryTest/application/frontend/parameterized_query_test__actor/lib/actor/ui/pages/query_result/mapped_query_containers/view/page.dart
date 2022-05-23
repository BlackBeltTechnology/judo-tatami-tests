//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: default

part of actor.ui.pages.query_result.mapped_query_containers.view;

class QueryResultMappedQueryContainersViewPageStore extends _QueryResultMappedQueryContainersViewPageStore
    with _$QueryResultMappedQueryContainersViewPageStore {}

abstract class _QueryResultMappedQueryContainersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _QueryResultMappedQueryContainersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists(BuildContext context, QueryResultMappedQueryContainersViewConfig pageConfig) {}

  @observable
  MappedQueryContainerStore targetStore;

  @action
  Future<void> refreshMappedQueryContainer(MappedQueryContainerStore targetStore) async {
    targetStore.updateWith(await _actorRepository.parameterizedQueryTestMappedQueryContainerGetByIdentifier(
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

class QueryResultMappedQueryContainersViewPage extends StatefulWidget {
  static const String title = 'TransferObject View';

  final MappedQueryContainerStore targetStore;
  final QueryResultStore ownerStore;

  const QueryResultMappedQueryContainersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QueryResultMappedQueryContainersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _QueryResultMappedQueryContainersViewPageState extends State<QueryResultMappedQueryContainersViewPage> {
  MappedQueryContainerStore targetStore;
  final QueryResultStore ownerStore;

  final tableService = locator<TableService>();
  final QueryResultMappedQueryContainersViewPageStore pageStore = QueryResultMappedQueryContainersViewPageStore();
  final QueryResultMappedQueryContainersViewConfig pageConfig = QueryResultMappedQueryContainersViewConfig();
  QueryResultMappedQueryContainersViewPageActions pageActions;

  _QueryResultMappedQueryContainersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();
    final messageHandler = locator<MessageHandler>();

    pageStore.targetStore = targetStore;
    pageActions = QueryResultMappedQueryContainersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshMappedQueryContainer(targetStore).then((_) {
      navigation.setCurrentTitle(pageConfig.titleGenerator != null
          ? pageConfig.titleGenerator(context, pageStore, targetStore)
          : AppLocalizations.of(context).lookUpValue(context, QueryResultMappedQueryContainersViewPage.title));
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists(context, pageConfig);
    }).catchError((error) => messageHandler.handleApiException(context, error, 'Refresh'));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getQueryResultMappedQueryContainersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getQueryResultMappedQueryContainersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getQueryResultMappedQueryContainersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getQueryResultMappedQueryContainersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
