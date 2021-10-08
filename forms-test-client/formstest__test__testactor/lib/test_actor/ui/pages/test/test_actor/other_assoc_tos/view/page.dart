//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.other_assoc_tos.view;

class TestTestActorOtherAssocTOsViewPageStore extends _TestTestActorOtherAssocTOsViewPageStore with _$TestTestActorOtherAssocTOsViewPageStore {}

abstract class _TestTestActorOtherAssocTOsViewPageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestActorOtherAssocTOsViewPageStore() {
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
      errorMessage = "Could not delete otherAssocTOs";
      throw error;
    }
  }

//OPERATIONS
}

class TestTestActorOtherAssocTOsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const TestTestActorOtherAssocTOsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _TestTestActorOtherAssocTOsViewPageState(idParam: idParam);
}

class _TestTestActorOtherAssocTOsViewPageState extends State<TestTestActorOtherAssocTOsViewPage> {
  final String idParam;
  TestOtherAssocTOStore targetStore;

  final tableService = locator<TableService>();
  final TestTestActorOtherAssocTOsViewPageStore pageStore = TestTestActorOtherAssocTOsViewPageStore();
  final TestTestActorOtherAssocTOsViewConfig pageConfig = TestTestActorOtherAssocTOsViewConfig();
  TestTestActorOtherAssocTOsViewPageActions pageActions;

  _TestTestActorOtherAssocTOsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = TestOtherAssocTOStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = TestTestActorOtherAssocTOsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshOtherAssocTO(targetStore).then((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorOtherAssocTOsViewPage.title) + ' - ${targetStore.attributeeeeee}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorOtherAssocTOsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorOtherAssocTOsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorOtherAssocTOsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getTestTestActorOtherAssocTOsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
