//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_plan.flowers.view;

class GardenPlanFlowersViewPageStore extends _GardenPlanFlowersViewPageStore with _$GardenPlanFlowersViewPageStore {}

abstract class _GardenPlanFlowersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenPlanFlowersViewPageStore() {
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

class GardenPlanFlowersViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerInfoStore targetStore;
  final GardenPlanStore ownerStore;

  const GardenPlanFlowersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenPlanFlowersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenPlanFlowersViewPageState extends State<GardenPlanFlowersViewPage> {
  FlowerInfoStore targetStore;
  final GardenPlanStore ownerStore;

  final tableService = locator<TableService>();
  final GardenPlanFlowersViewPageStore pageStore = GardenPlanFlowersViewPageStore();
  final GardenPlanFlowersViewConfig pageConfig = GardenPlanFlowersViewConfig();
  GardenPlanFlowersViewPageActions pageActions;

  _GardenPlanFlowersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenPlanFlowersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlowerInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenPlanFlowersViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenPlanFlowersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenPlanFlowersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenPlanFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenPlanFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
