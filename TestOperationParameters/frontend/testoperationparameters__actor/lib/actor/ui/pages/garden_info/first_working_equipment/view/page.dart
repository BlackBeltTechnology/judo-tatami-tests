//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.first_working_equipment.view;

class GardenInfoFirstWorkingEquipmentViewPageStore extends _GardenInfoFirstWorkingEquipmentViewPageStore with _$GardenInfoFirstWorkingEquipmentViewPageStore {}

abstract class _GardenInfoFirstWorkingEquipmentViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _GardenInfoFirstWorkingEquipmentViewPageStore() {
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

class GardenInfoFirstWorkingEquipmentViewPage extends StatefulWidget {
  static const String title = 'View';

  final EquipmentStore targetStore;
  final GardenInfoStore ownerStore;

  const GardenInfoFirstWorkingEquipmentViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoFirstWorkingEquipmentViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _GardenInfoFirstWorkingEquipmentViewPageState extends State<GardenInfoFirstWorkingEquipmentViewPage> {
  EquipmentStore targetStore;
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoFirstWorkingEquipmentViewPageStore pageStore = GardenInfoFirstWorkingEquipmentViewPageStore();
  final GardenInfoFirstWorkingEquipmentViewConfig pageConfig = GardenInfoFirstWorkingEquipmentViewConfig();
  GardenInfoFirstWorkingEquipmentViewPageActions pageActions;

  _GardenInfoFirstWorkingEquipmentViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = GardenInfoFirstWorkingEquipmentViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshEquipment(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoFirstWorkingEquipmentViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenInfoFirstWorkingEquipmentViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenInfoFirstWorkingEquipmentViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenInfoFirstWorkingEquipmentViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getGardenInfoFirstWorkingEquipmentViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
