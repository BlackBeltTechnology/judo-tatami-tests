//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_tos.update;

class TestTestActorOtherTOsUpdatePageStore extends _TestTestActorOtherTOsUpdatePageStore with _$TestTestActorOtherTOsUpdatePageStore {}

abstract class _TestTestActorOtherTOsUpdatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _TestTestActorOtherTOsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshOtherTO(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.formsTestTestOtherTOGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::OtherTO";
      throw error;
    }
  }

  @action
  Future<TestOtherTOStore> validate(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestOtherTOValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate FormsTest::test::OtherTO";
      throw error;
    }
  }
}

class TestTestActorOtherTOsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final TestOtherTOStore targetStore;

  const TestTestActorOtherTOsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestActorOtherTOsUpdatePageState(targetStore: targetStore);
}

class _TestTestActorOtherTOsUpdatePageState extends State<TestTestActorOtherTOsUpdatePage> {
  final TestOtherTOStore targetStore;

  final tableService = locator<TableService>();
  final TestTestActorOtherTOsUpdatePageStore pageStore = TestTestActorOtherTOsUpdatePageStore();
  final TestTestActorOtherTOsUpdateConfig pageConfig = TestTestActorOtherTOsUpdateConfig();
  TestTestActorOtherTOsUpdatePageActions pageActions;

  _TestTestActorOtherTOsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorOtherTOsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherTOsUpdatePage.title) + ' - ${targetStore.attr1}');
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
        return getTestTestActorOtherTOsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorOtherTOsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorOtherTOsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorOtherTOsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
