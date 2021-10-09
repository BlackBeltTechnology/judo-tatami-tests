//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.delicate_flowers.view;

class GardenInfoDelicateFlowersViewPageStore extends _GardenInfoDelicateFlowersViewPageStore with _$GardenInfoDelicateFlowersViewPageStore {}

abstract class _GardenInfoDelicateFlowersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoDelicateFlowersViewPageStore() {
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

class GardenInfoDelicateFlowersViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoDelicateFlowersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoDelicateFlowersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoDelicateFlowersViewPageState extends State<GardenInfoDelicateFlowersViewPage> {
  FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoDelicateFlowersViewPageStore pageStore = GardenInfoDelicateFlowersViewPageStore();
  final GardenInfoDelicateFlowersViewConfig pageConfig = GardenInfoDelicateFlowersViewConfig();
  GardenInfoDelicateFlowersViewPageActions pageActions;

  _GardenInfoDelicateFlowersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoDelicateFlowersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlowerInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoDelicateFlowersViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoDelicateFlowersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoDelicateFlowersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoDelicateFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoDelicateFlowersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
