//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_form_to.multiple_others.view;

class TestTestFormTOMultipleOthersViewPageStore extends _TestTestFormTOMultipleOthersViewPageStore with _$TestTestFormTOMultipleOthersViewPageStore {}

abstract class _TestTestFormTOMultipleOthersViewPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestFormTOMultipleOthersViewPageStore() {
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
      errorMessage = "Could not delete multipleOthers";
      throw error;
    }
  }

//OPERATIONS
}

class TestTestFormTOMultipleOthersViewPage extends StatefulWidget {
  static const String title = 'View';

  final TestOtherTOStore targetStore;
  final TestTestFormTOStore ownerStore;

  const TestTestFormTOMultipleOthersViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestFormTOMultipleOthersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _TestTestFormTOMultipleOthersViewPageState extends State<TestTestFormTOMultipleOthersViewPage> {
  TestOtherTOStore targetStore;
  final TestTestFormTOStore ownerStore;

  final tableService = locator<TableService>();
  final TestTestFormTOMultipleOthersViewPageStore pageStore = TestTestFormTOMultipleOthersViewPageStore();
  final TestTestFormTOMultipleOthersViewConfig pageConfig = TestTestFormTOMultipleOthersViewConfig();
  TestTestFormTOMultipleOthersViewPageActions pageActions;

  _TestTestFormTOMultipleOthersViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = TestTestFormTOMultipleOthersViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshOtherTO(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestFormTOMultipleOthersViewPage.title) + ' - ${targetStore.attr1}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestFormTOMultipleOthersViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestFormTOMultipleOthersViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestFormTOMultipleOthersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getTestTestFormTOMultipleOthersViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
