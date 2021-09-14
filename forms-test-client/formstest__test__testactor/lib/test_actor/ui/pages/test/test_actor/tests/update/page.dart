//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.update;

class TestTestActorTestsUpdatePageStore extends _TestTestActorTestsUpdatePageStore with _$TestTestActorTestsUpdatePageStore {}

abstract class _TestTestActorTestsUpdatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _TestTestActorTestsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshTestFormTO(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.formsTestTestTestFormTOGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::TestFormTO";
      throw error;
    }
  }

  @action
  Future<TestTestFormTOStore> validate(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestFormTOValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate FormsTest::test::TestFormTO";
      throw error;
    }
  }
}

class TestTestActorTestsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final TestTestFormTOStore targetStore;

  const TestTestActorTestsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestActorTestsUpdatePageState(targetStore: targetStore);
}

class _TestTestActorTestsUpdatePageState extends State<TestTestActorTestsUpdatePage> {
  final TestTestFormTOStore targetStore;

  final TestTestActorTestsUpdatePageStore pageStore = TestTestActorTestsUpdatePageStore();
  final TestTestActorTestsUpdateConfig pageConfig = TestTestActorTestsUpdateConfig();
  TestTestActorTestsUpdatePageActions pageActions;

  _TestTestActorTestsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorTestsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorTestsUpdatePage.title) + ' - ${targetStore.stringAttribute}');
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
        return getTestTestActorTestsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorTestsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorTestsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorTestsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
