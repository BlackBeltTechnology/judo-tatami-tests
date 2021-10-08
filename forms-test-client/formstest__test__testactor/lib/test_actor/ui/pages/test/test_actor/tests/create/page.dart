//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.tests.create;

class TestTestActorTestsCreatePageStore extends _TestTestActorTestsCreatePageStore with _$TestTestActorTestsCreatePageStore {}

abstract class _TestTestActorTestsCreatePageStore with Store {
  TestTestActorRepository _actorRepository = locator<TestTestActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _TestTestActorTestsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  Future<TestTestFormTOStore> getDefaults() async {
    try {
      return await _actorRepository.formsTestTestTestFormTODefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<TestTestFormTOStore> validate(TestTestFormTOStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.formsTestTestTestActorTestsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate tests";
      throw error;
    }
  }

  @observable
  int multipleOthersQueryLimit = (3.0 - 2).round();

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
      'FormsTestTestTestActorTestsCreateMultipleOthers',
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

class TestTestActorTestsCreatePage extends StatefulWidget {
  static const String title = 'Form - Test Form TO';

  const TestTestActorTestsCreatePage({Key key}) : super(key: key);

  @override
  _TestTestActorTestsCreatePageState createState() => _TestTestActorTestsCreatePageState();
}

class _TestTestActorTestsCreatePageState extends State<TestTestActorTestsCreatePage> {
  final TestTestFormTOStore targetStore = TestTestFormTOStore();

  final tableService = locator<TableService>();
  final TestTestActorTestsCreatePageStore pageStore = TestTestActorTestsCreatePageStore();
  final TestTestActorTestsCreateConfig pageConfig = TestTestActorTestsCreateConfig();
  TestTestActorTestsCreatePageActions pageActions;

  Future<TestTestFormTOStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _TestTestActorTestsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = TestTestActorTestsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, TestTestActorTestsCreatePage.title));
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
        return getTestTestActorTestsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorTestsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorTestsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getTestTestActorTestsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<TestTestFormTOStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.initWithDefaults(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
