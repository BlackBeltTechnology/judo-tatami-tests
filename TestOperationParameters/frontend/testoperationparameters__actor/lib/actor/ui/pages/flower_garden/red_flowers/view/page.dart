//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.flower_garden.red_flowers.view;

class FlowerGardenRedFlowersViewPageStore extends _FlowerGardenRedFlowersViewPageStore with _$FlowerGardenRedFlowersViewPageStore {}

abstract class _FlowerGardenRedFlowersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _FlowerGardenRedFlowersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  FlowerInfoStore targetStore;

  @action
  Future<void> refreshFlowerInfo(FlowerInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersFlowerInfoGetByIdentifier(
        targetStore,
        mask: '{type,colour}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::FlowerInfo";
      throw error;
    }
  }

//OPERATIONS
}

class FlowerGardenRedFlowersViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerInfoStore targetStore;
  final FlowerGardenStore ownerStore;

  const FlowerGardenRedFlowersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FlowerGardenRedFlowersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _FlowerGardenRedFlowersViewPageState extends State<FlowerGardenRedFlowersViewPage> {
  FlowerInfoStore targetStore;
  final FlowerGardenStore ownerStore;

  final tableService = locator<TableService>();
  final FlowerGardenRedFlowersViewPageStore pageStore = FlowerGardenRedFlowersViewPageStore();
  final FlowerGardenRedFlowersViewConfig pageConfig = FlowerGardenRedFlowersViewConfig();
  FlowerGardenRedFlowersViewPageActions pageActions;

  _FlowerGardenRedFlowersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = FlowerGardenRedFlowersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlowerInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, FlowerGardenRedFlowersViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFlowerGardenRedFlowersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFlowerGardenRedFlowersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFlowerGardenRedFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getFlowerGardenRedFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
