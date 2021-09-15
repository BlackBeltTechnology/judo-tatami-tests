//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.view;

class TestTestActorTestsViewPageStore extends _TestTestActorTestsViewPageStore with _$TestTestActorTestsViewPageStore {}

abstract class _TestTestActorTestsViewPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestActorTestsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  TestTestFormTOStore targetStore;

  @action
  Future<void> refreshTestFormTO(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.formsTestTestTestFormTOGetByIdentifier(
        targetStore,
        // mask: '{booleanAttribute,dateAttribute,timeStampEnabler,integerAttribute,stringAttribute,testAttribute,textAttribute,timestampAttribute,integerEnabler}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::TestFormTO";
      throw error;
    }
  }

  @action
  Future<TestTestFormTOStore> updateTestFormTO(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestFormTOUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::TestFormTO";
      throw error;
    }
  }

  @action
  Future<void> deleteTestFormTO(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTODelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete tests";
      throw error;
    }
  }

//OPERATIONS
}

class TestTestActorTestsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const TestTestActorTestsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestActorTestsViewPageState(idParam: idParam);
}

class _TestTestActorTestsViewPageState extends State<TestTestActorTestsViewPage> {
  final String idParam;
  TestTestFormTOStore targetStore;

  final TestTestActorTestsViewPageStore pageStore = TestTestActorTestsViewPageStore();
  final TestTestActorTestsViewConfig pageConfig = TestTestActorTestsViewConfig();
  TestTestActorTestsViewPageActions pageActions;

  _TestTestActorTestsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = TestTestFormTOStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = TestTestActorTestsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshTestFormTO(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorTestsViewPage.title) + ' - ${targetStore.stringAttribute}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorTestsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorTestsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorTestsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getTestTestActorTestsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
