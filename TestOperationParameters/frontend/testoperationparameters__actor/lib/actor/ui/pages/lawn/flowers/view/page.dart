//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.lawn.flowers.view;

class LawnFlowersViewPageStore extends _LawnFlowersViewPageStore with _$LawnFlowersViewPageStore {}

abstract class _LawnFlowersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _LawnFlowersViewPageStore() {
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
      errorMessage = "Could not delete flowers";
      throw error;
    }
  }

//OPERATIONS
}

class LawnFlowersViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerStore targetStore;
  final LawnStore ownerStore;

  const LawnFlowersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _LawnFlowersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _LawnFlowersViewPageState extends State<LawnFlowersViewPage> {
  FlowerStore targetStore;
  final LawnStore ownerStore;

  final tableService = locator<TableService>();
  final LawnFlowersViewPageStore pageStore = LawnFlowersViewPageStore();
  final LawnFlowersViewConfig pageConfig = LawnFlowersViewConfig();
  LawnFlowersViewPageActions pageActions;

  _LawnFlowersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = LawnFlowersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlower(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, LawnFlowersViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getLawnFlowersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getLawnFlowersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getLawnFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getLawnFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
