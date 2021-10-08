//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.multiple_others.create;

class TestTestFormTOMultipleOthersCreatePageStore extends _TestTestFormTOMultipleOthersCreatePageStore with _$TestTestFormTOMultipleOthersCreatePageStore {}

abstract class _TestTestFormTOMultipleOthersCreatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _TestTestFormTOMultipleOthersCreatePageStore() {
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
  Future<TestOtherTOStore> validate(TestTestFormTOStore ownerStore, TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestFormTOMultipleOthersValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate multipleOthers";
      throw error;
    }
  }
}

class TestTestFormTOMultipleOthersCreatePage extends StatefulWidget {
  static const String title = 'Form - Other TO';

  final TestTestFormTOStore ownerStore;

  const TestTestFormTOMultipleOthersCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _TestTestFormTOMultipleOthersCreatePageState createState() => _TestTestFormTOMultipleOthersCreatePageState(ownerStore: ownerStore);
}

class _TestTestFormTOMultipleOthersCreatePageState extends State<TestTestFormTOMultipleOthersCreatePage> {
  final TestOtherTOStore targetStore = TestOtherTOStore();
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOMultipleOthersCreatePageStore pageStore = TestTestFormTOMultipleOthersCreatePageStore();
  final TestTestFormTOMultipleOthersCreateConfig pageConfig = TestTestFormTOMultipleOthersCreateConfig();
  TestTestFormTOMultipleOthersCreatePageActions pageActions;

  Future<TestOtherTOStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestFormTOMultipleOthersCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestFormTOMultipleOthersCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOMultipleOthersCreatePage.title));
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
        return getTestTestFormTOMultipleOthersCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestFormTOMultipleOthersCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestFormTOMultipleOthersCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestFormTOMultipleOthersCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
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
