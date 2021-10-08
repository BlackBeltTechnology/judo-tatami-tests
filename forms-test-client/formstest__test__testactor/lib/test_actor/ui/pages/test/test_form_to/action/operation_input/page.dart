//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.action.operation_input;

class TestTestFormTOActionOperationInputPageStore extends _TestTestFormTOActionOperationInputPageStore with _$TestTestFormTOActionOperationInputPageStore {}

abstract class _TestTestFormTOActionOperationInputPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState submitLoadingState;

  _TestTestFormTOActionOperationInputPageStore() {
    submitLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  Function operationCall;

  @observable
  String errorMessage;

  @observable
  TestActionInputStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'a1': ErrorMessage(),
    'a2': ErrorMessage(),
  }.asObservable();

  @action
  Future<TestActionInputStore> getDefaults() async {
    try {
      return await _actorRepository.formsTestTestActionInputDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }
}

class TestTestFormTOActionOperationInputPage extends StatefulWidget {
  static const String title = 'Form - Action';

  final Function operationCall;

  const TestTestFormTOActionOperationInputPage({Key key, @required this.operationCall}) : super(key: key);

  @override
  _TestTestFormTOActionOperationInputPageState createState() => _TestTestFormTOActionOperationInputPageState(operationCall: operationCall);
}

class _TestTestFormTOActionOperationInputPageState extends State<TestTestFormTOActionOperationInputPage> {
  final TestActionInputStore targetStore = TestActionInputStore();

  final tableService = locator<TableService>();
  final TestTestFormTOActionOperationInputPageStore pageStore = TestTestFormTOActionOperationInputPageStore();
  final TestTestFormTOActionOperationInputConfig pageConfig = TestTestFormTOActionOperationInputConfig();
  TestTestFormTOActionOperationInputPageActions pageActions;

  final Function operationCall;

  Future<TestActionInputStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestFormTOActionOperationInputPageState({@required this.operationCall}) {
    pageStore.targetStore = targetStore;
    pageStore.operationCall = operationCall;

    final navigation = locator<NavigationState>();
    pageActions = TestTestFormTOActionOperationInputPageActions(navigation, targetStore, pageStore, pageConfig);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOActionOperationInputPage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'a1': GlobalKey(),
    'a2': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestFormTOActionOperationInputMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestFormTOActionOperationInputTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestFormTOActionOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestFormTOActionOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<TestActionInputStore>(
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
