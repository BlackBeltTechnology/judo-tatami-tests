//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.bouquet.flowers.create;

class BouquetFlowersCreatePageStore extends _BouquetFlowersCreatePageStore with _$BouquetFlowersCreatePageStore {}

abstract class _BouquetFlowersCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _BouquetFlowersCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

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
  Future<FlowerStore> getDefaults() async {
    try {
      return await _actorRepository.testOperationParametersFlowerDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<FlowerStore> validate(BouquetStore ownerStore, FlowerStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOperationParametersBouquetFlowersValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate flowers";
      throw error;
    }
  }
}

class BouquetFlowersCreatePage extends StatefulWidget {
  static const String title = 'Form - Flower';

  final BouquetStore ownerStore;

  const BouquetFlowersCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _BouquetFlowersCreatePageState createState() => _BouquetFlowersCreatePageState(ownerStore: ownerStore);
}

class _BouquetFlowersCreatePageState extends State<BouquetFlowersCreatePage> {
  final FlowerStore targetStore = FlowerStore();
  final BouquetStore ownerStore;

  final tableService = locator<TableService>();
  final BouquetFlowersCreatePageStore pageStore = BouquetFlowersCreatePageStore();
  final BouquetFlowersCreateConfig pageConfig = BouquetFlowersCreateConfig();
  BouquetFlowersCreatePageActions pageActions;

  Future<FlowerStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _BouquetFlowersCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = BouquetFlowersCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BouquetFlowersCreatePage.title));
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
        return getBouquetFlowersCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBouquetFlowersCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBouquetFlowersCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getBouquetFlowersCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<FlowerStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.updateWith(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
