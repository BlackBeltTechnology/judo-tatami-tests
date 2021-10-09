//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.bouquet.red_flowers.view;

class BouquetRedFlowersViewPageStore extends _BouquetRedFlowersViewPageStore with _$BouquetRedFlowersViewPageStore {}

abstract class _BouquetRedFlowersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _BouquetRedFlowersViewPageStore() {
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

class BouquetRedFlowersViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerStore targetStore;
  final BouquetStore ownerStore;

  const BouquetRedFlowersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BouquetRedFlowersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BouquetRedFlowersViewPageState extends State<BouquetRedFlowersViewPage> {
  FlowerStore targetStore;
  final BouquetStore ownerStore;

  final tableService = locator<TableService>();
  final BouquetRedFlowersViewPageStore pageStore = BouquetRedFlowersViewPageStore();
  final BouquetRedFlowersViewConfig pageConfig = BouquetRedFlowersViewConfig();
  BouquetRedFlowersViewPageActions pageActions;

  _BouquetRedFlowersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = BouquetRedFlowersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlower(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BouquetRedFlowersViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBouquetRedFlowersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBouquetRedFlowersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBouquetRedFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBouquetRedFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
