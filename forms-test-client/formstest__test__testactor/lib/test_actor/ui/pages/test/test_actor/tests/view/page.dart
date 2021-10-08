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
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState actionLoadingState;

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _TestTestActorTestsViewPageStore() {
    actionLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.multipleOthers != null)
      targetStore.multipleOthers
          .sort(TestTestActorTestsViewPageStoreSortComparator.getMultipleOthersSortComparator(multipleOthersSortColumnIndex, multipleOthersSortAsc));
  }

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
        mask:
            '{booleanAttribute,dateAttribute,timeStampEnabler,integerAttribute,stringAttribute,testAttribute,textAttribute,timestampAttribute,integerEnabler,multipleOthers{attr1,attr2},oneOther{attr1,attr2}}',
      ));

      targetStore.oneOtherAssocTO = await _actorRepository.formsTestTestTestFormTOOneOtherAssocTOGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh FormsTest::test::TestFormTO";
      throw error;
    }
  }

  @action
  Future<void> updateTestFormTO(TestTestFormTOStore newTargetStore, TestTestFormTOStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOUpdate(newTargetStore);
      await refreshTestFormTO(oldTargetStore);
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

  @observable
  int multipleOthersQueryLimit = (7.0 - 2).round();

  // MultipleOthers embedded table paging

  @computed
  int get multipleOthersTableItemsRangeStart => multipleOthersTablePageNumber * multipleOthersQueryLimit + 1;

  @computed
  int get multipleOthersTableItemsRangeEnd => multipleOthersTableItemsRangeStart - 1 + multipleOthersTablePagingList.length;

  @observable
  int multipleOthersTablePageNumber = 0;

  @computed
  bool get multipleOthersTablePreviousEnable => multipleOthersTablePageNumber > 0;

  @computed
  bool get multipleOthersTableNextEnable =>
      (multipleOthersTablePageNumber * multipleOthersQueryLimit + multipleOthersQueryLimit) < targetStore.multipleOthers.length;

  @action
  void multipleOthersTableNextPage() {
    if (multipleOthersTableNextEnable) {
      multipleOthersTablePageNumber++;
    }
  }

  @action
  void multipleOthersTablePreviousPage() {
    if (multipleOthersTablePreviousEnable) {
      multipleOthersTablePageNumber--;
    }
  }

  @computed
  List<TestOtherTOStore> get multipleOthersTablePagingList {
    int subListStart = multipleOthersTablePageNumber * multipleOthersQueryLimit;
    int subListEnd;
    if (multipleOthersTableNextEnable) {
      subListEnd = subListStart + multipleOthersQueryLimit;
    } else {
      subListEnd = targetStore.multipleOthers.length;
    }
    return targetStore.multipleOthers.sublist(subListStart, subListEnd);
  }

  // MultipleOthers embedded table order

  @observable
  int multipleOthersSortColumnIndex;

  @observable
  String multipleOthersSortColumnName;

  @observable
  bool multipleOthersSortAsc;

  @observable
  Comparator multipleOthersSortCompare;

  @action
  void multipleOthersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, TestTestFormTOStore store) {
    if (multipleOthersSortColumnIndex != sortColumnIndex) {
      multipleOthersSortAsc = true;
    } else {
      multipleOthersSortAsc = !multipleOthersSortAsc;
    }
    multipleOthersSortColumnIndex = sortColumnIndex;
    multipleOthersSortColumnName = sortColumnName;
    multipleOthersSortCompare = sortCompare;

    tableService.storeSorting(
      'FormsTestTestTestActorTestsViewMultipleOthers',
      sortColumnIndex: multipleOthersSortColumnIndex,
      sortColumnName: multipleOthersSortColumnName,
      sortAsc: multipleOthersSortAsc,
    );

    store.multipleOthers.sort(sortCompare);
  }

  // MultipleOthers aggregation actions

  @observable
  ObservableFuture testFormTOMultipleOthersStoreFuture;

  @action
  Future<void> createMultipleOthers(TestTestFormTOStore ownerStore, TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOMultipleOthersCreate(ownerStore, targetStore);
      refreshTestFormTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create multipleOthers";
      throw error;
    }
  }

  @action
  Future<void> deleteMultipleOthersOtherTO(TestOtherTOStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      await _actorRepository.formsTestTestOtherTODelete(targetStore);
      refreshTestFormTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete otherTO";
      throw error;
    }
  }

  @action
  Future<void> updateMultipleOthersOtherTO(TestOtherTOStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherTOUpdate(targetStore);
      await refreshTestFormTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update otherTO";
      throw error;
    }
  }

  // OneOther embedded table order

  // OneOther aggregation actions

  @observable
  ObservableFuture testFormTOOneOtherStoreFuture;

  @action
  Future<void> createOneOther(TestTestFormTOStore ownerStore, TestOtherTOStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOOneOtherCreate(ownerStore, targetStore);
      refreshTestFormTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create oneOther";
      throw error;
    }
  }

  @action
  Future<void> deleteOneOtherOtherTO(TestOtherTOStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      await _actorRepository.formsTestTestOtherTODelete(targetStore);
      refreshTestFormTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete otherTO";
      throw error;
    }
  }

  @action
  Future<void> updateOneOtherOtherTO(TestOtherTOStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestOtherTOUpdate(targetStore);
      await refreshTestFormTO(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update otherTO";
      throw error;
    }
  }

//OPERATIONS
  @action
  Future<void> formsTestTestTestFormTOAction(TestActionInputStore targetStore, TestTestFormTOStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.formsTestTestTestFormTOAction(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation action";
      throw error;
    }
  }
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

  final tableService = locator<TableService>();
  final TestTestActorTestsViewPageStore pageStore = TestTestActorTestsViewPageStore();
  final TestTestActorTestsViewConfig pageConfig = TestTestActorTestsViewConfig();
  TestTestActorTestsViewPageActions pageActions;

  _TestTestActorTestsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings multipleOthersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestActorTestsViewMultipleOthers',
      sortColumnIndex: pageConfig.multipleOthersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.multipleOthersTableConfig.sortColumnName,
      sortAsc: pageConfig.multipleOthersTableConfig.sortAsc,
    );

    pageStore.multipleOthersSortColumnIndex = multipleOthersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.multipleOthersSortColumnName = multipleOthersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.multipleOthersSortAsc = multipleOthersSortSettings.sortAsc; // TODO: JNG-2716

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
