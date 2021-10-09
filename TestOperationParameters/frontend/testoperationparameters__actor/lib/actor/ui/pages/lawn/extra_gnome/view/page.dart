//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.lawn.extra_gnome.view;

class LawnExtraGnomeViewPageStore extends _LawnExtraGnomeViewPageStore with _$LawnExtraGnomeViewPageStore {}

abstract class _LawnExtraGnomeViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _LawnExtraGnomeViewPageStore() {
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

class LawnExtraGnomeViewPage extends StatefulWidget {
  static const String title = 'View';

  final GnomeStore targetStore;
  final LawnStore ownerStore;

  const LawnExtraGnomeViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _LawnExtraGnomeViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _LawnExtraGnomeViewPageState extends State<LawnExtraGnomeViewPage> {
  GnomeStore targetStore;
  final LawnStore ownerStore;

  final tableService = locator<TableService>();
  final LawnExtraGnomeViewPageStore pageStore = LawnExtraGnomeViewPageStore();
  final LawnExtraGnomeViewConfig pageConfig = LawnExtraGnomeViewConfig();
  LawnExtraGnomeViewPageActions pageActions;

  _LawnExtraGnomeViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = LawnExtraGnomeViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGnome(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, LawnExtraGnomeViewPage.title) + ' - ${targetStore.hatColour}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getLawnExtraGnomeViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getLawnExtraGnomeViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getLawnExtraGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getLawnExtraGnomeViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
