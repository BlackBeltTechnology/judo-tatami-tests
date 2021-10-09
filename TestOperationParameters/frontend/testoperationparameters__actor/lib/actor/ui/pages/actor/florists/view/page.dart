//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.actor.florists.view;

class ActorFloristsViewPageStore extends _ActorFloristsViewPageStore with _$ActorFloristsViewPageStore {}

abstract class _ActorFloristsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState createBouquetPlanLoadingState;
  LoadingState createBouquetLoadingState;
  LoadingState decorateGardenLoadingState;

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorFloristsViewPageStore() {
    createBouquetPlanLoadingState = LoadingState(pageState.setDisabledByLoading);
    createBouquetLoadingState = LoadingState(pageState.setDisabledByLoading);
    decorateGardenLoadingState = LoadingState(pageState.setDisabledByLoading);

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
  FloristInfoStore targetStore;

  @action
  Future<void> refreshFloristInfo(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersFloristInfoGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::FloristInfo";
      throw error;
    }
  }

  @action
  Future<void> updateFloristInfo(FloristInfoStore newTargetStore, FloristInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFloristInfoUpdate(newTargetStore);
      await refreshFloristInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOperationParameters::FloristInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteFloristInfo(FloristInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersFloristInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete florists";
      throw error;
    }
  }

//OPERATIONS
  @action
  Future<BouquetStore> testOperationParametersFloristInfoCreateBouquet(FloristInfoStore ownerStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersFloristInfoCreateBouquet(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation createBouquet";
      throw error;
    }
  }

  @action
  Future<BouquetPlanStore> testOperationParametersFloristInfoCreateBouquetPlan(FloristInfoStore ownerStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersFloristInfoCreateBouquetPlan(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation createBouquetPlan";
      throw error;
    }
  }

  @action
  Future<FlowerGardenStore> testOperationParametersFloristInfoDecorateGarden(FloristInfoStore ownerStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersFloristInfoDecorateGarden(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation decorateGarden";
      throw error;
    }
  }
}

class ActorFloristsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorFloristsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorFloristsViewPageState(idParam: idParam);
}

class _ActorFloristsViewPageState extends State<ActorFloristsViewPage> {
  final String idParam;
  FloristInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorFloristsViewPageStore pageStore = ActorFloristsViewPageStore();
  final ActorFloristsViewConfig pageConfig = ActorFloristsViewConfig();
  ActorFloristsViewPageActions pageActions;

  _ActorFloristsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = FloristInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorFloristsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshFloristInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFloristsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorFloristsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorFloristsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorFloristsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorFloristsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
