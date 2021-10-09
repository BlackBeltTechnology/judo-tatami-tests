//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.red_flowers.view;

class GardenRedFlowersViewPageStore extends _GardenRedFlowersViewPageStore with _$GardenRedFlowersViewPageStore {}

abstract class _GardenRedFlowersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _GardenRedFlowersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  FlowerStore targetStore;

  @action
  Future<void> refreshFlower(FlowerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersFlowerGetByIdentifier(
        targetStore,
        mask: '{colour,type}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Flower";
      throw error;
    }
  }

  @action
  Future<void> updateFlower(FlowerStore newTargetStore, FlowerStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFlowerUpdate(newTargetStore);
      await refreshFlower(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::Flower";
      throw error;
    }
  }

  @action
  Future<void> deleteFlower(FlowerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFlowerDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete redFlowers";
      throw error;
    }
  }

//OPERATIONS
}

class GardenRedFlowersViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerStore targetStore;
  final GardenStore ownerStore;

  const GardenRedFlowersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenRedFlowersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenRedFlowersViewPageState extends State<GardenRedFlowersViewPage> {
  FlowerStore targetStore;
  final GardenStore ownerStore;

  final tableService = locator<TableService>();
  final GardenRedFlowersViewPageStore pageStore = GardenRedFlowersViewPageStore();
  final GardenRedFlowersViewConfig pageConfig = GardenRedFlowersViewConfig();
  GardenRedFlowersViewPageActions pageActions;

  _GardenRedFlowersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenRedFlowersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlower(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenRedFlowersViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenRedFlowersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenRedFlowersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenRedFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenRedFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
