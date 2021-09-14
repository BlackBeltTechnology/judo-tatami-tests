//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.create;

class TestTestActorTestsCreatePageStore extends _TestTestActorTestsCreatePageStore with _$TestTestActorTestsCreatePageStore {}

abstract class _TestTestActorTestsCreatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _TestTestActorTestsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  TestTestFormTOStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'booleanAttribute': ErrorMessage(),
    'dateAttribute': ErrorMessage(),
    'integerAttribute': ErrorMessage(),
    'integerEnabler': ErrorMessage(),
    'stringAttribute': ErrorMessage(),
    'testAttribute': ErrorMessage(),
    'textAttribute': ErrorMessage(),
    'timeStampEnabler': ErrorMessage(),
    'timestampAttribute': ErrorMessage(),
  }.asObservable();

  @action
  Future<TestTestFormTOStore> getDefaults() async {
    try {
      return await _actorRepository.formsTestTestTestFormTODefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<TestTestFormTOStore> validate(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestActorTestsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate tests";
      throw error;
    }
  }
}

class TestTestActorTestsCreatePage extends StatefulWidget {
  static const String title = 'Form - Test Form TO';

  const TestTestActorTestsCreatePage({Key key}) : super(key: key);

  @override
  _TestTestActorTestsCreatePageState createState() => _TestTestActorTestsCreatePageState();
}

class _TestTestActorTestsCreatePageState extends State<TestTestActorTestsCreatePage> {
  final TestTestFormTOStore targetStore = TestTestFormTOStore();

  final TestTestActorTestsCreatePageStore pageStore = TestTestActorTestsCreatePageStore();
  final TestTestActorTestsCreateConfig pageConfig = TestTestActorTestsCreateConfig();
  TestTestActorTestsCreatePageActions pageActions;

  Future<TestTestFormTOStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestActorTestsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorTestsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorTestsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'booleanAttribute': GlobalKey(),
    'dateAttribute': GlobalKey(),
    'timeStampEnabler': GlobalKey(),
    'integerAttribute': GlobalKey(),
    'stringAttribute': GlobalKey(),
    'testAttribute': GlobalKey(),
    'textAttribute': GlobalKey(),
    'timestampAttribute': GlobalKey(),
    'integerEnabler': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorTestsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorTestsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorTestsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorTestsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<TestTestFormTOStore>(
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
