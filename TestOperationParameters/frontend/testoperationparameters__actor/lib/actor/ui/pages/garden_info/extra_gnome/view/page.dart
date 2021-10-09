//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.extra_gnome.view;

class GardenInfoExtraGnomeViewPageStore extends _GardenInfoExtraGnomeViewPageStore with _$GardenInfoExtraGnomeViewPageStore {}

abstract class _GardenInfoExtraGnomeViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoExtraGnomeViewPageStore() {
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

class GardenInfoExtraGnomeViewPage extends StatefulWidget {
  static const String title = 'View';

  final GnomeInfoStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoExtraGnomeViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoExtraGnomeViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoExtraGnomeViewPageState extends State<GardenInfoExtraGnomeViewPage> {
  GnomeInfoStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoExtraGnomeViewPageStore pageStore = GardenInfoExtraGnomeViewPageStore();
  final GardenInfoExtraGnomeViewConfig pageConfig = GardenInfoExtraGnomeViewConfig();
  GardenInfoExtraGnomeViewPageActions pageActions;

  _GardenInfoExtraGnomeViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoExtraGnomeViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGnomeInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoExtraGnomeViewPage.title) + ' - ${targetStore.hatColour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoExtraGnomeViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoExtraGnomeViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoExtraGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoExtraGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
