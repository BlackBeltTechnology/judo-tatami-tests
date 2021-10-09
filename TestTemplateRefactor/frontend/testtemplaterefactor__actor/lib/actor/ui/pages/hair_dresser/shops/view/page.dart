//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.hair_dresser.shops.view;

class HairDresserShopsViewPageStore extends _HairDresserShopsViewPageStore with _$HairDresserShopsViewPageStore {}

abstract class _HairDresserShopsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _HairDresserShopsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  StrangePackageNameShopsServicesHairSalonStore targetStore;

  @action
  Future<void> refreshHairSalon(StrangePackageNameShopsServicesHairSalonStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorStrangePackageNameShopsServicesHairSalonGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::strange_packageName_shops::services::HairSalon";
      throw error;
    }
  }

//OPERATIONS
}

class HairDresserShopsViewPage extends StatefulWidget {
  static const String title = 'View';

  final StrangePackageNameShopsServicesHairSalonStore targetStore;
  final HairDresserStore ownerStore;

  const HairDresserShopsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _HairDresserShopsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _HairDresserShopsViewPageState extends State<HairDresserShopsViewPage> {
  StrangePackageNameShopsServicesHairSalonStore targetStore;
  final HairDresserStore ownerStore;

  final tableService = locator<TableService>();
  final HairDresserShopsViewPageStore pageStore = HairDresserShopsViewPageStore();
  final HairDresserShopsViewConfig pageConfig = HairDresserShopsViewConfig();
  HairDresserShopsViewPageActions pageActions;

  _HairDresserShopsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = HairDresserShopsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshHairSalon(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, HairDresserShopsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getHairDresserShopsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getHairDresserShopsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getHairDresserShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getHairDresserShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
