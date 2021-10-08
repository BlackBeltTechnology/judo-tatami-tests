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
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState actionLoadingState;

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _TestTestActorTestsUpdatePageStore() {
    actionLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.multipleOthers != null)
      targetStore.multipleOthers
          .sort(TestTestActorTestsUpdatePageStoreSortComparator.getMultipleOthersSortComparator(multipleOthersSortColumnIndex, multipleOthersSortAsc));
  }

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
    'multipleOtherAssocTO': ErrorMessage(),
    'multipleOthers': ErrorMessage(),
    'oneOther': ErrorMessage(),
    'oneOtherAssocTO': ErrorMessage(),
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

  // MultipleOthers range actions

  @observable
  int oneOtherQueryLimit = 5; // For judo link setter dialog

  // OneOther range actions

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
      'FormsTestTestTestActorTestsEditMultipleOthers',
      sortColumnIndex: multipleOthersSortColumnIndex,
      sortColumnName: multipleOthersSortColumnName,
      sortAsc: multipleOthersSortAsc,
    );

    store.multipleOthers.sort(sortCompare);
  }

  // MultipleOthers aggregation actions

  @observable
  ObservableFuture testFormTOMultipleOthersStoreFuture;

  // OneOther embedded table order

  // OneOther aggregation actions

  @observable
  ObservableFuture testFormTOOneOtherStoreFuture;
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

  final tableService = locator<TableService>();
  final TestTestActorTestsUpdatePageStore pageStore = TestTestActorTestsUpdatePageStore();
  final TestTestActorTestsUpdateConfig pageConfig = TestTestActorTestsUpdateConfig();
  TestTestActorTestsUpdatePageActions pageActions;

  _TestTestActorTestsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Aggregate table sorting variables init with default values
    SortSettings multipleOthersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'FormsTestTestTestActorTestsEditMultipleOthers',
      sortColumnIndex: pageConfig.multipleOthersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.multipleOthersTableConfig.sortColumnName,
      sortAsc: pageConfig.multipleOthersTableConfig.sortAsc,
    );

    pageStore.multipleOthersSortColumnIndex = multipleOthersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.multipleOthersSortColumnName = multipleOthersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.multipleOthersSortAsc = multipleOthersSortSettings.sortAsc; // TODO: JNG-2716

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
    'integerAttribute': GlobalKey(),
    'stringAttribute': GlobalKey(),
    'testAttribute': GlobalKey(),
    'textAttribute': GlobalKey(),
    'timestampAttribute': GlobalKey(),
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
