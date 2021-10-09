//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.red_flowers.update;

class GardenRedFlowersUpdatePageStore extends _GardenRedFlowersUpdatePageStore with _$GardenRedFlowersUpdatePageStore {}

abstract class _GardenRedFlowersUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _GardenRedFlowersUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  FlowerStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'colour': ErrorMessage(),
    'type': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshFlower(FlowerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersFlowerGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Flower";
      throw error;
    }
  }

  @action
  Future<FlowerStore> validate(FlowerStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersFlowerValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOperationParameters::Flower";
      throw error;
    }
  }
}

class GardenRedFlowersUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final FlowerStore targetStore;

  const GardenRedFlowersUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenRedFlowersUpdatePageState(targetStore: targetStore);
}

class _GardenRedFlowersUpdatePageState extends State<GardenRedFlowersUpdatePage> {
  final FlowerStore targetStore;

  final tableService = locator<TableService>();
  final GardenRedFlowersUpdatePageStore pageStore = GardenRedFlowersUpdatePageStore();
  final GardenRedFlowersUpdateConfig pageConfig = GardenRedFlowersUpdateConfig();
  GardenRedFlowersUpdatePageActions pageActions;

  _GardenRedFlowersUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = GardenRedFlowersUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenRedFlowersUpdatePage.title) + ' - ${targetStore.colour}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'colour': GlobalKey(),
    'type': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenRedFlowersUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenRedFlowersUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenRedFlowersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getGardenRedFlowersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
