//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.farmer.shops.create;

class FarmerShopsCreatePageStore extends _FarmerShopsCreatePageStore with _$FarmerShopsCreatePageStore {}

abstract class _FarmerShopsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _FarmerShopsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
  }.asObservable();

  @action
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> getDefaults() async {
    try {
      return await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> validate(
      FarmerStore ownerStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTemplateRefactorFarmerShopsValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate shops";
      throw error;
    }
  }
}

class FarmerShopsCreatePage extends StatefulWidget {
  static const String title = 'Form - Organic Market';

  final FarmerStore ownerStore;

  const FarmerShopsCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _FarmerShopsCreatePageState createState() => _FarmerShopsCreatePageState(ownerStore: ownerStore);
}

class _FarmerShopsCreatePageState extends State<FarmerShopsCreatePage> {
  final StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore =
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore();
  final FarmerStore ownerStore;

  final tableService = locator<TableService>();
  final FarmerShopsCreatePageStore pageStore = FarmerShopsCreatePageStore();
  final FarmerShopsCreateConfig pageConfig = FarmerShopsCreateConfig();
  FarmerShopsCreatePageActions pageActions;

  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _FarmerShopsCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = FarmerShopsCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, FarmerShopsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getFarmerShopsCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getFarmerShopsCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getFarmerShopsCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getFarmerShopsCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>(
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
