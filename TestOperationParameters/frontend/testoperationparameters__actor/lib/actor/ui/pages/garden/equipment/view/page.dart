//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.equipment.view;

class GardenEquipmentViewPageStore extends _GardenEquipmentViewPageStore with _$GardenEquipmentViewPageStore {}

abstract class _GardenEquipmentViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenEquipmentViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  EquipmentStore targetStore;

  @action
  Future<void> refreshEquipment(EquipmentStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersEquipmentGetByIdentifier(
        targetStore,
        mask: '{name,idNumber,damaged}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Equipment";
      throw error;
    }
  }

//OPERATIONS
}

class GardenEquipmentViewPage extends StatefulWidget {
  static const String title = 'View';

  final EquipmentStore targetStore;
  final GardenStore ownerStore;

  const GardenEquipmentViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenEquipmentViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenEquipmentViewPageState extends State<GardenEquipmentViewPage> {
  EquipmentStore targetStore;
  final GardenStore ownerStore;

  final tableService = locator<TableService>();
  final GardenEquipmentViewPageStore pageStore = GardenEquipmentViewPageStore();
  final GardenEquipmentViewConfig pageConfig = GardenEquipmentViewConfig();
  GardenEquipmentViewPageActions pageActions;

  _GardenEquipmentViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenEquipmentViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshEquipment(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenEquipmentViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenEquipmentViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenEquipmentViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenEquipmentViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenEquipmentViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
