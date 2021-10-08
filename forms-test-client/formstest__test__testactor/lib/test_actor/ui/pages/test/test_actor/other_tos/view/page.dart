//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_tos.view;

class TestTestActorOtherTOsViewPageStore extends _TestTestActorOtherTOsViewPageStore with _$TestTestActorOtherTOsViewPageStore {}

abstract class _TestTestActorOtherTOsViewPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestActorOtherTOsViewPageStore() {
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
      errorMessage = "Could not delete otherTOs";
      throw error;
    }
  }

//OPERATIONS
}

class TestTestActorOtherTOsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const TestTestActorOtherTOsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestActorOtherTOsViewPageState(idParam: idParam);
}

class _TestTestActorOtherTOsViewPageState extends State<TestTestActorOtherTOsViewPage> {
  final String idParam;
  TestOtherTOStore targetStore;

  final tableService = locator<TableService>();
  final TestTestActorOtherTOsViewPageStore pageStore = TestTestActorOtherTOsViewPageStore();
  final TestTestActorOtherTOsViewConfig pageConfig = TestTestActorOtherTOsViewConfig();
  TestTestActorOtherTOsViewPageActions pageActions;

  _TestTestActorOtherTOsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = TestOtherTOStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = TestTestActorOtherTOsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshOtherTO(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherTOsViewPage.title) + ' - ${targetStore.attr1}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorOtherTOsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorOtherTOsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorOtherTOsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getTestTestActorOtherTOsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
