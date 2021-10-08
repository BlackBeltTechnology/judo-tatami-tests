//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_assoc_tos.update;

class TestTestActorOtherAssocTOsUpdatePageStore extends _TestTestActorOtherAssocTOsUpdatePageStore with _$TestTestActorOtherAssocTOsUpdatePageStore {}

abstract class _TestTestActorOtherAssocTOsUpdatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _TestTestActorOtherAssocTOsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshOtherAssocTO(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.formsTestTestOtherAssocTOGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::OtherAssocTO";
      throw error;
    }
  }

  @action
  Future<TestOtherAssocTOStore> validate(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestOtherAssocTOValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate FormsTest::test::OtherAssocTO";
      throw error;
    }
  }
}

class TestTestActorOtherAssocTOsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final TestOtherAssocTOStore targetStore;

  const TestTestActorOtherAssocTOsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestActorOtherAssocTOsUpdatePageState(targetStore: targetStore);
}

class _TestTestActorOtherAssocTOsUpdatePageState extends State<TestTestActorOtherAssocTOsUpdatePage> {
  final TestOtherAssocTOStore targetStore;

  final tableService = locator<TableService>();
  final TestTestActorOtherAssocTOsUpdatePageStore pageStore = TestTestActorOtherAssocTOsUpdatePageStore();
  final TestTestActorOtherAssocTOsUpdateConfig pageConfig = TestTestActorOtherAssocTOsUpdateConfig();
  TestTestActorOtherAssocTOsUpdatePageActions pageActions;

  _TestTestActorOtherAssocTOsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorOtherAssocTOsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherAssocTOsUpdatePage.title) + ' - ${targetStore.attributeeeeee}');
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
        return getTestTestActorOtherAssocTOsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorOtherAssocTOsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorOtherAssocTOsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorOtherAssocTOsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
