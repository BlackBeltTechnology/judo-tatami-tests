//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.working_equipment.view;

class GardenInfoWorkingEquipmentViewPageStore extends _GardenInfoWorkingEquipmentViewPageStore with _$GardenInfoWorkingEquipmentViewPageStore {}

abstract class _GardenInfoWorkingEquipmentViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoWorkingEquipmentViewPageStore() {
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

class GardenInfoWorkingEquipmentViewPage extends StatefulWidget {
  static const String title = 'View';

  final EquipmentStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoWorkingEquipmentViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoWorkingEquipmentViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoWorkingEquipmentViewPageState extends State<GardenInfoWorkingEquipmentViewPage> {
  EquipmentStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoWorkingEquipmentViewPageStore pageStore = GardenInfoWorkingEquipmentViewPageStore();
  final GardenInfoWorkingEquipmentViewConfig pageConfig = GardenInfoWorkingEquipmentViewConfig();
  GardenInfoWorkingEquipmentViewPageActions pageActions;

  _GardenInfoWorkingEquipmentViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoWorkingEquipmentViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshEquipment(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoWorkingEquipmentViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoWorkingEquipmentViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoWorkingEquipmentViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoWorkingEquipmentViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoWorkingEquipmentViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
