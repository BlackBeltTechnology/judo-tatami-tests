//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_tos.create;

class TestTestActorOtherTOsCreatePageStore extends _TestTestActorOtherTOsCreatePageStore with _$TestTestActorOtherTOsCreatePageStore {}

abstract class _TestTestActorOtherTOsCreatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _TestTestActorOtherTOsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  TestOtherTOStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'attr1': ErrorMessage(),
    'attr2': ErrorMessage(),
  }.asObservable();

  @action
  Future<TestOtherTOStore> getDefaults() async {
    try {
      return await _actorRepository.formsTestTestOtherTODefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<TestOtherTOStore> validate(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestActorOtherTOsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate otherTOs";
      throw error;
    }
  }
}

class TestTestActorOtherTOsCreatePage extends StatefulWidget {
  static const String title = 'Form - Other TO';

  const TestTestActorOtherTOsCreatePage({Key key}) : super(key: key);

  @override
  _TestTestActorOtherTOsCreatePageState createState() => _TestTestActorOtherTOsCreatePageState();
}

class _TestTestActorOtherTOsCreatePageState extends State<TestTestActorOtherTOsCreatePage> {
  final TestOtherTOStore targetStore = TestOtherTOStore();

  final tableService = locator<TableService>();
  final TestTestActorOtherTOsCreatePageStore pageStore = TestTestActorOtherTOsCreatePageStore();
  final TestTestActorOtherTOsCreateConfig pageConfig = TestTestActorOtherTOsCreateConfig();
  TestTestActorOtherTOsCreatePageActions pageActions;

  Future<TestOtherTOStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestActorOtherTOsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorOtherTOsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherTOsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'attr1': GlobalKey(),
    'attr2': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorOtherTOsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorOtherTOsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorOtherTOsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorOtherTOsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<TestOtherTOStore>(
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
