//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.gnome.view;

class GardenInfoGnomeViewPageStore extends _GardenInfoGnomeViewPageStore with _$GardenInfoGnomeViewPageStore {}

abstract class _GardenInfoGnomeViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoGnomeViewPageStore() {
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

class GardenInfoGnomeViewPage extends StatefulWidget {
  static const String title = 'View';

  final GnomeInfoStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoGnomeViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoGnomeViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoGnomeViewPageState extends State<GardenInfoGnomeViewPage> {
  GnomeInfoStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoGnomeViewPageStore pageStore = GardenInfoGnomeViewPageStore();
  final GardenInfoGnomeViewConfig pageConfig = GardenInfoGnomeViewConfig();
  GardenInfoGnomeViewPageActions pageActions;

  _GardenInfoGnomeViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoGnomeViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGnomeInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoGnomeViewPage.title) + ' - ${targetStore.hatColour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoGnomeViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoGnomeViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
