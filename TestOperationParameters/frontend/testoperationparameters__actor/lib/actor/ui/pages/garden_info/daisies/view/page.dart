//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.daisies.view;

class GardenInfoDaisiesViewPageStore extends _GardenInfoDaisiesViewPageStore with _$GardenInfoDaisiesViewPageStore {}

abstract class _GardenInfoDaisiesViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoDaisiesViewPageStore() {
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

class GardenInfoDaisiesViewPage extends StatefulWidget {
  static const String title = 'View';

  final FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoDaisiesViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoDaisiesViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoDaisiesViewPageState extends State<GardenInfoDaisiesViewPage> {
  FlowerInfoStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoDaisiesViewPageStore pageStore = GardenInfoDaisiesViewPageStore();
  final GardenInfoDaisiesViewConfig pageConfig = GardenInfoDaisiesViewConfig();
  GardenInfoDaisiesViewPageActions pageActions;

  _GardenInfoDaisiesViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoDaisiesViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFlowerInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoDaisiesViewPage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoDaisiesViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoDaisiesViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoDaisiesViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoDaisiesViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
