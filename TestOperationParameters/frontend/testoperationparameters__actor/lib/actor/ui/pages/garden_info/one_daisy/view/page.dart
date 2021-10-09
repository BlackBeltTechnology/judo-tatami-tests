//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.one_daisy.view;

class GardenInfoOneDaisyViewPageStore extends _GardenInfoOneDaisyViewPageStore with _$GardenInfoOneDaisyViewPageStore {}

abstract class _GardenInfoOneDaisyViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoOneDaisyViewPageStore() {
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

class GardenInfoOneDaisyViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoOneDaisyViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoOneDaisyViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoOneDaisyViewPageState extends State<GardenInfoOneDaisyViewPage> {
  FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoOneDaisyViewPageStore pageStore = GardenInfoOneDaisyViewPageStore();
  final GardenInfoOneDaisyViewConfig pageConfig = GardenInfoOneDaisyViewConfig();
  GardenInfoOneDaisyViewPageActions pageActions;

  _GardenInfoOneDaisyViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoOneDaisyViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlowerInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoOneDaisyViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoOneDaisyViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoOneDaisyViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoOneDaisyViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoOneDaisyViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
