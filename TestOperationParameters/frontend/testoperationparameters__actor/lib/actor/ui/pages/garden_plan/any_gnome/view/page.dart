//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_plan.any_gnome.view;

class GardenPlanAnyGnomeViewPageStore extends _GardenPlanAnyGnomeViewPageStore with _$GardenPlanAnyGnomeViewPageStore {}

abstract class _GardenPlanAnyGnomeViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenPlanAnyGnomeViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  GnomeInfoStore targetStore;

  @action
  Future<void> refreshGnomeInfo(GnomeInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGnomeInfoGetByIdentifier(
        targetStore,
        mask: '{hatColour}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::GnomeInfo";
      throw error;
    }
  }

//OPERATIONS
}

class GardenPlanAnyGnomeViewPage extends StatefulWidget {
  static const String title = 'View';

  final GnomeInfoStore targetStore;
  final GardenPlanStore ownerStore;

  const GardenPlanAnyGnomeViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenPlanAnyGnomeViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenPlanAnyGnomeViewPageState extends State<GardenPlanAnyGnomeViewPage> {
  GnomeInfoStore targetStore;
  final GardenPlanStore ownerStore;

  final tableService = locator<TableService>();
  final GardenPlanAnyGnomeViewPageStore pageStore = GardenPlanAnyGnomeViewPageStore();
  final GardenPlanAnyGnomeViewConfig pageConfig = GardenPlanAnyGnomeViewConfig();
  GardenPlanAnyGnomeViewPageActions pageActions;

  _GardenPlanAnyGnomeViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenPlanAnyGnomeViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGnomeInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenPlanAnyGnomeViewPage.title) + ' - ${targetStore.hatColour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenPlanAnyGnomeViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenPlanAnyGnomeViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenPlanAnyGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenPlanAnyGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
