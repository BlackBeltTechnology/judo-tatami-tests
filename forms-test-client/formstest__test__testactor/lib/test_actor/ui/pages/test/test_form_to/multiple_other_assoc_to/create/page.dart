//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.create;

class TestTestFormTOMultipleOtherAssocTOCreatePageStore extends _TestTestFormTOMultipleOtherAssocTOCreatePageStore
    with _$TestTestFormTOMultipleOtherAssocTOCreatePageStore {}

abstract class _TestTestFormTOMultipleOtherAssocTOCreatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _TestTestFormTOMultipleOtherAssocTOCreatePageStore() {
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
  Future<TestOtherAssocTOStore> validate(TestTestFormTOStore ownerStore, TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestFormTOMultipleOtherAssocTOValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate multipleOtherAssocTO";
      throw error;
    }
  }
}

class TestTestFormTOMultipleOtherAssocTOCreatePage extends StatefulWidget {
  static const String title = 'Form - Other Assoc TO';

  final TestTestFormTOStore ownerStore;

  const TestTestFormTOMultipleOtherAssocTOCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _TestTestFormTOMultipleOtherAssocTOCreatePageState createState() => _TestTestFormTOMultipleOtherAssocTOCreatePageState(ownerStore: ownerStore);
}

class _TestTestFormTOMultipleOtherAssocTOCreatePageState extends State<TestTestFormTOMultipleOtherAssocTOCreatePage> {
  final TestOtherAssocTOStore targetStore = TestOtherAssocTOStore();
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOMultipleOtherAssocTOCreatePageStore pageStore = TestTestFormTOMultipleOtherAssocTOCreatePageStore();
  final TestTestFormTOMultipleOtherAssocTOCreateConfig pageConfig = TestTestFormTOMultipleOtherAssocTOCreateConfig();
  TestTestFormTOMultipleOtherAssocTOCreatePageActions pageActions;

  Future<TestOtherAssocTOStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestFormTOMultipleOtherAssocTOCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestFormTOMultipleOtherAssocTOCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOMultipleOtherAssocTOCreatePage.title));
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
        return getTestTestFormTOMultipleOtherAssocTOCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestFormTOMultipleOtherAssocTOCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestFormTOMultipleOtherAssocTOCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestFormTOMultipleOtherAssocTOCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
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
