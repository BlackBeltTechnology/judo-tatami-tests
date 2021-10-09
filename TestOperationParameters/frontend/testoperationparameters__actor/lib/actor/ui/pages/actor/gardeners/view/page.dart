//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.gardeners.view;

class ActorGardenersViewPageStore extends _ActorGardenersViewPageStore with _$ActorGardenersViewPageStore {}

abstract class _ActorGardenersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState mownTheLawnLoadingState;
  LoadingState growFlowersLoadingState;
  LoadingState createGardenLoadingState;
  LoadingState pickFlowersLoadingState;

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorGardenersViewPageStore() {
    mownTheLawnLoadingState = LoadingState(pageState.setDisabledByLoading);
    growFlowersLoadingState = LoadingState(pageState.setDisabledByLoading);
    createGardenLoadingState = LoadingState(pageState.setDisabledByLoading);
    pickFlowersLoadingState = LoadingState(pageState.setDisabledByLoading);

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
  GardenerInfoStore targetStore;

  @action
  Future<void> refreshGardenerInfo(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGardenerInfoGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::GardenerInfo";
      throw error;
    }
  }

  @action
  Future<void> updateGardenerInfo(GardenerInfoStore newTargetStore, GardenerInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoUpdate(newTargetStore);
      await refreshGardenerInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::GardenerInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteGardenerInfo(GardenerInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete gardeners";
      throw error;
    }
  }

//OPERATIONS
  @action
  Future<void> testOperationParametersGardenerInfoCreateGarden(GardenPlanStore targetStore, GardenerInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoCreateGarden(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation createGarden";
      throw error;
    }
  }

  @action
  Future<void> testOperationParametersGardenerInfoGrowFlowers(GardenInfoStore targetStore, GardenerInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoGrowFlowers(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation growFlowers";
      throw error;
    }
  }

  @action
  Future<void> testOperationParametersGardenerInfoMownTheLawn(LawnStore targetStore, GardenerInfoStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenerInfoMownTheLawn(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation mownTheLawn";
      throw error;
    }
  }

  @action
  Future<BouquetStore> testOperationParametersGardenerInfoPickFlowers(GardenInfoStore targetStore, GardenerInfoStore ownerStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersGardenerInfoPickFlowers(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation pickFlowers";
      throw error;
    }
  }
}

class ActorGardenersViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorGardenersViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorGardenersViewPageState(idParam: idParam);
}

class _ActorGardenersViewPageState extends State<ActorGardenersViewPage> {
  final String idParam;
  GardenerInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorGardenersViewPageStore pageStore = ActorGardenersViewPageStore();
  final ActorGardenersViewConfig pageConfig = ActorGardenersViewConfig();
  ActorGardenersViewPageActions pageActions;

  _ActorGardenersViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = GardenerInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorGardenersViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshGardenerInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorGardenersViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorGardenersViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorGardenersViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorGardenersViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorGardenersViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
