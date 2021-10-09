//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.farmer.shops.view;

class FarmerShopsViewPageStore extends _FarmerShopsViewPageStore with _$FarmerShopsViewPageStore {}

abstract class _FarmerShopsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _FarmerShopsViewPageStore() {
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
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;

  @action
  Future<void> refreshOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket";
      throw error;
    }
  }

  @action
  Future<void> updateOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore newTargetStore,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketUpdate(newTargetStore);
      await refreshOrganicMarket(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket";
      throw error;
    }
  }

  @action
  Future<void> deleteOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete shops";
      throw error;
    }
  }

//OPERATIONS
}

class FarmerShopsViewPage extends StatefulWidget {
  static const String title = 'View';

  final StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;
  final FarmerStore ownerStore;

  const FarmerShopsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FarmerShopsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _FarmerShopsViewPageState extends State<FarmerShopsViewPage> {
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;
  final FarmerStore ownerStore;

  final tableService = locator<TableService>();
  final FarmerShopsViewPageStore pageStore = FarmerShopsViewPageStore();
  final FarmerShopsViewConfig pageConfig = FarmerShopsViewConfig();
  FarmerShopsViewPageActions pageActions;

  _FarmerShopsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = FarmerShopsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshOrganicMarket(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, FarmerShopsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFarmerShopsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFarmerShopsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFarmerShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getFarmerShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
