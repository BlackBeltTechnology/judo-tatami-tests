//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.one_other_assoc_to.view;

class TestTestFormTOOneOtherAssocTOViewPageStore extends _TestTestFormTOOneOtherAssocTOViewPageStore with _$TestTestFormTOOneOtherAssocTOViewPageStore {}

abstract class _TestTestFormTOOneOtherAssocTOViewPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestFormTOOneOtherAssocTOViewPageStore() {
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
  TestOtherAssocTOStore targetStore;

  @action
  Future<void> refreshOtherAssocTO(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.formsTestTestOtherAssocTOGetByIdentifier(
        targetStore,
        mask: '{attributeeeeee,integeeeeer}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::OtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> updateOtherAssocTO(TestOtherAssocTOStore newTargetStore, TestOtherAssocTOStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTOUpdate(newTargetStore);
      await refreshOtherAssocTO(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update FormsTest::test::OtherAssocTO";
      throw error;
    }
  }

  @action
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherAssocTODelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete oneOtherAssocTO";
      throw error;
    }
  }

//OPERATIONS
}

class TestTestFormTOOneOtherAssocTOViewPage extends StatefulWidget {
  static const String title = 'View';

  final TestOtherAssocTOStore targetStore;
  final TestTestFormTOStore ownerStore;

  const TestTestFormTOOneOtherAssocTOViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestFormTOOneOtherAssocTOViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _TestTestFormTOOneOtherAssocTOViewPageState extends State<TestTestFormTOOneOtherAssocTOViewPage> {
  TestOtherAssocTOStore targetStore;
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOOneOtherAssocTOViewPageStore pageStore = TestTestFormTOOneOtherAssocTOViewPageStore();
  final TestTestFormTOOneOtherAssocTOViewConfig pageConfig = TestTestFormTOOneOtherAssocTOViewConfig();
  TestTestFormTOOneOtherAssocTOViewPageActions pageActions;

  _TestTestFormTOOneOtherAssocTOViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = TestTestFormTOOneOtherAssocTOViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshOtherAssocTO(targetStore).then((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOOneOtherAssocTOViewPage.title) + ' - ${targetStore.attributeeeeee}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestFormTOOneOtherAssocTOViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestFormTOOneOtherAssocTOViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestFormTOOneOtherAssocTOViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getTestTestFormTOOneOtherAssocTOViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
