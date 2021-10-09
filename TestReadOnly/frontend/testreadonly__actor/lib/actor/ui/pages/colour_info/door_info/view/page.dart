//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.colour_info.door_info.view;

class ColourInfoDoorInfoViewPageStore extends _ColourInfoDoorInfoViewPageStore with _$ColourInfoDoorInfoViewPageStore {}

abstract class _ColourInfoDoorInfoViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _ColourInfoDoorInfoViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  DoorInfoStore targetStore;

  @action
  Future<void> refreshDoorInfo(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyDoorInfoGetByIdentifier(
        targetStore,
        mask: '{material,selectMaterial,sign}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::DoorInfo";
      throw error;
    }
  }

//OPERATIONS
}

class ColourInfoDoorInfoViewPage extends StatefulWidget {
  static const String title = 'View';

  final DoorInfoStore targetStore;
  final ColourInfoStore ownerStore;

  const ColourInfoDoorInfoViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ColourInfoDoorInfoViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ColourInfoDoorInfoViewPageState extends State<ColourInfoDoorInfoViewPage> {
  DoorInfoStore targetStore;
  final ColourInfoStore ownerStore;

  final tableService = locator<TableService>();
  final ColourInfoDoorInfoViewPageStore pageStore = ColourInfoDoorInfoViewPageStore();
  final ColourInfoDoorInfoViewConfig pageConfig = ColourInfoDoorInfoViewConfig();
  ColourInfoDoorInfoViewPageActions pageActions;

  _ColourInfoDoorInfoViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = ColourInfoDoorInfoViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshDoorInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ColourInfoDoorInfoViewPage.title) + ' - ${targetStore.sign}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getColourInfoDoorInfoViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getColourInfoDoorInfoViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getColourInfoDoorInfoViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getColourInfoDoorInfoViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
