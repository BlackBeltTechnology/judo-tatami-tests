//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.flower_garden.gnome.view;

class FlowerGardenGnomeViewPageStore extends _FlowerGardenGnomeViewPageStore with _$FlowerGardenGnomeViewPageStore {}

abstract class _FlowerGardenGnomeViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _FlowerGardenGnomeViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  GnomeStore targetStore;

  @action
  Future<void> refreshGnome(GnomeStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersGnomeGetByIdentifier(
        targetStore,
        mask: '{hatColour}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Gnome";
      throw error;
    }
  }

//OPERATIONS
}

class FlowerGardenGnomeViewPage extends StatefulWidget {
  static const String title = 'View';

  final GnomeStore targetStore;
  final FlowerGardenStore ownerStore;

  const FlowerGardenGnomeViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FlowerGardenGnomeViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _FlowerGardenGnomeViewPageState extends State<FlowerGardenGnomeViewPage> {
  GnomeStore targetStore;
  final FlowerGardenStore ownerStore;

  final tableService = locator<TableService>();
  final FlowerGardenGnomeViewPageStore pageStore = FlowerGardenGnomeViewPageStore();
  final FlowerGardenGnomeViewConfig pageConfig = FlowerGardenGnomeViewConfig();
  FlowerGardenGnomeViewPageActions pageActions;

  _FlowerGardenGnomeViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = FlowerGardenGnomeViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGnome(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, FlowerGardenGnomeViewPage.title) + ' - ${targetStore.hatColour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFlowerGardenGnomeViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFlowerGardenGnomeViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFlowerGardenGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getFlowerGardenGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
