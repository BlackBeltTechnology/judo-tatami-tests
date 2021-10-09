//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.farmer.shops.update;

class FarmerShopsUpdatePageStore extends _FarmerShopsUpdatePageStore with _$FarmerShopsUpdatePageStore {}

abstract class _FarmerShopsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _FarmerShopsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(
          await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket";
      throw error;
    }
  }

  @action
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> validate(
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket";
      throw error;
    }
  }
}

class FarmerShopsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;

  const FarmerShopsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FarmerShopsUpdatePageState(targetStore: targetStore);
}

class _FarmerShopsUpdatePageState extends State<FarmerShopsUpdatePage> {
  final StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;

  final tableService = locator<TableService>();
  final FarmerShopsUpdatePageStore pageStore = FarmerShopsUpdatePageStore();
  final FarmerShopsUpdateConfig pageConfig = FarmerShopsUpdateConfig();
  FarmerShopsUpdatePageActions pageActions;

  _FarmerShopsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = FarmerShopsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, FarmerShopsUpdatePage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFarmerShopsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFarmerShopsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFarmerShopsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getFarmerShopsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
