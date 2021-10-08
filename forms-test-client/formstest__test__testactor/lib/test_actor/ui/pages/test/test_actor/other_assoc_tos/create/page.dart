//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_assoc_tos.create;

class TestTestActorOtherAssocTOsCreatePageStore extends _TestTestActorOtherAssocTOsCreatePageStore with _$TestTestActorOtherAssocTOsCreatePageStore {}

abstract class _TestTestActorOtherAssocTOsCreatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _TestTestActorOtherAssocTOsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  TestOtherAssocTOStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'attributeeeeee': ErrorMessage(),
    'integeeeeer': ErrorMessage(),
  }.asObservable();

  @action
  Future<TestOtherAssocTOStore> getDefaults() async {
    try {
      return await _actorRepository.formsTestTestOtherAssocTODefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<TestOtherAssocTOStore> validate(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestActorOtherAssocTOsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate otherAssocTOs";
      throw error;
    }
  }
}

class TestTestActorOtherAssocTOsCreatePage extends StatefulWidget {
  static const String title = 'Form - Other Assoc TO';

  const TestTestActorOtherAssocTOsCreatePage({Key key}) : super(key: key);

  @override
  _TestTestActorOtherAssocTOsCreatePageState createState() => _TestTestActorOtherAssocTOsCreatePageState();
}

class _TestTestActorOtherAssocTOsCreatePageState extends State<TestTestActorOtherAssocTOsCreatePage> {
  final TestOtherAssocTOStore targetStore = TestOtherAssocTOStore();

  final tableService = locator<TableService>();
  final TestTestActorOtherAssocTOsCreatePageStore pageStore = TestTestActorOtherAssocTOsCreatePageStore();
  final TestTestActorOtherAssocTOsCreateConfig pageConfig = TestTestActorOtherAssocTOsCreateConfig();
  TestTestActorOtherAssocTOsCreatePageActions pageActions;

  Future<TestOtherAssocTOStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestActorOtherAssocTOsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorOtherAssocTOsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherAssocTOsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'attributeeeeee': GlobalKey(),
    'integeeeeer': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorOtherAssocTOsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorOtherAssocTOsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorOtherAssocTOsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorOtherAssocTOsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<TestOtherAssocTOStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.initWithDefaults(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
