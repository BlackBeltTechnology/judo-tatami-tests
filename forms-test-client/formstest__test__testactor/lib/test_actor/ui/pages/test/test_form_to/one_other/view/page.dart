//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.one_other.view;

class TestTestFormTOOneOtherViewPageStore extends _TestTestFormTOOneOtherViewPageStore with _$TestTestFormTOOneOtherViewPageStore {}

abstract class _TestTestFormTOOneOtherViewPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestFormTOOneOtherViewPageStore() {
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
  TestOtherTOStore targetStore;

  @action
  Future<void> refreshOtherTO(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.formsTestTestOtherTOGetByIdentifier(
        targetStore,
        mask: '{attr1,attr2}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::OtherTO";
      throw error;
    }
  }

  @action
  Future<void> updateOtherTO(TestOtherTOStore newTargetStore, TestOtherTOStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherTOUpdate(newTargetStore);
      await refreshOtherTO(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::OtherTO";
      throw error;
    }
  }

  @action
  Future<void> deleteOtherTO(TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherTODelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete oneOther";
      throw error;
    }
  }

//OPERATIONS
}

class TestTestFormTOOneOtherViewPage extends StatefulWidget {
  static const String title = 'View';

  final TestOtherTOStore targetStore;
  final TestTestFormTOStore ownerStore;

  const TestTestFormTOOneOtherViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestFormTOOneOtherViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _TestTestFormTOOneOtherViewPageState extends State<TestTestFormTOOneOtherViewPage> {
  TestOtherTOStore targetStore;
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOOneOtherViewPageStore pageStore = TestTestFormTOOneOtherViewPageStore();
  final TestTestFormTOOneOtherViewConfig pageConfig = TestTestFormTOOneOtherViewConfig();
  TestTestFormTOOneOtherViewPageActions pageActions;

  _TestTestFormTOOneOtherViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = TestTestFormTOOneOtherViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshOtherTO(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOOneOtherViewPage.title) + ' - ${targetStore.attr1}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestFormTOOneOtherViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestFormTOOneOtherViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestFormTOOneOtherViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getTestTestFormTOOneOtherViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
