//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.gardener_info.mown_the_lawn.operation_input;

class GardenerInfoMownTheLawnOperationInputPageStore extends _GardenerInfoMownTheLawnOperationInputPageStore
    with _$GardenerInfoMownTheLawnOperationInputPageStore {}

abstract class _GardenerInfoMownTheLawnOperationInputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();
  LoadingState submitLoadingState;

  _GardenerInfoMownTheLawnOperationInputPageStore() {
    submitLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  Function operationCall;

  @observable
  String errorMessage;

  @observable
  LawnStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'id': ErrorMessage(),
    'lastMowingDate': ErrorMessage(),
    'purpose': ErrorMessage(),
    'extraGnome': ErrorMessage(),
    'flowers': ErrorMessage(),
    'gnome': ErrorMessage(),
    'neighbours': ErrorMessage(),
    'redFlowers': ErrorMessage(),
  }.asObservable();

  @action
  Future<LawnStore> getDefaults() async {
    try {
      return await _actorRepository.testOperationParametersLawnDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @observable
  int flowersQueryLimit = (3.0 - 2).round();

  // Flowers embedded table paging

  @computed
  int get flowersTableItemsRangeStart => flowersTablePageNumber * flowersQueryLimit + 1;

  @computed
  int get flowersTableItemsRangeEnd => flowersTableItemsRangeStart - 1 + flowersTablePagingList.length;

  @observable
  int flowersTablePageNumber = 0;

  @computed
  bool get flowersTablePreviousEnable => flowersTablePageNumber > 0;

  @computed
  bool get flowersTableNextEnable => (flowersTablePageNumber * flowersQueryLimit + flowersQueryLimit) < targetStore.flowers.length;

  @action
  void flowersTableNextPage() {
    if (flowersTableNextEnable) {
      flowersTablePageNumber++;
    }
  }

  @action
  void flowersTablePreviousPage() {
    if (flowersTablePreviousEnable) {
      flowersTablePageNumber--;
    }
  }

  @computed
  List<FlowerStore> get flowersTablePagingList {
    int subListStart = flowersTablePageNumber * flowersQueryLimit;
    int subListEnd;
    if (flowersTableNextEnable) {
      subListEnd = subListStart + flowersQueryLimit;
    } else {
      subListEnd = targetStore.flowers.length;
    }
    return targetStore.flowers.sublist(subListStart, subListEnd);
  }

  // Flowers range actions

  @observable
  int gnomeQueryLimit = 5; // For judo link setter dialog

  // Gnome range actions

  // Flowers embedded table order

  @observable
  int flowersSortColumnIndex;

  @observable
  String flowersSortColumnName;

  @observable
  bool flowersSortAsc;

  @observable
  Comparator flowersSortCompare;

  @action
  void flowersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, LawnStore store) {
    if (flowersSortColumnIndex != sortColumnIndex) {
      flowersSortAsc = true;
    } else {
      flowersSortAsc = !flowersSortAsc;
    }
    flowersSortColumnIndex = sortColumnIndex;
    flowersSortColumnName = sortColumnName;
    flowersSortCompare = sortCompare;

    tableService.storeSorting(
      'TestOperationParametersGardenerInfoMownTheLawnInputFlowers',
      sortColumnIndex: flowersSortColumnIndex,
      sortColumnName: flowersSortColumnName,
      sortAsc: flowersSortAsc,
    );

    store.flowers.sort(sortCompare);
  }

  // Flowers aggregation actions

  @observable
  ObservableFuture lawnFlowersStoreFuture;

  // Gnome embedded table order

  // Gnome aggregation actions

  @observable
  ObservableFuture lawnGnomeStoreFuture;
}

class GardenerInfoMownTheLawnOperationInputPage extends StatefulWidget {
  static const String title = 'Form - Mown The Lawn';

  final Function operationCall;

  const GardenerInfoMownTheLawnOperationInputPage({Key key, @required this.operationCall}) : super(key: key);

  @override
  _GardenerInfoMownTheLawnOperationInputPageState createState() => _GardenerInfoMownTheLawnOperationInputPageState(operationCall: operationCall);
}

class _GardenerInfoMownTheLawnOperationInputPageState extends State<GardenerInfoMownTheLawnOperationInputPage> {
  final LawnStore targetStore = LawnStore();

  final tableService = locator<TableService>();
  final GardenerInfoMownTheLawnOperationInputPageStore pageStore = GardenerInfoMownTheLawnOperationInputPageStore();
  final GardenerInfoMownTheLawnOperationInputConfig pageConfig = GardenerInfoMownTheLawnOperationInputConfig();
  GardenerInfoMownTheLawnOperationInputPageActions pageActions;

  final Function operationCall;

  Future<LawnStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _GardenerInfoMownTheLawnOperationInputPageState({@required this.operationCall}) {
    pageStore.targetStore = targetStore;
    pageStore.operationCall = operationCall;

    final navigation = locator<NavigationState>();
    pageActions = GardenerInfoMownTheLawnOperationInputPageActions(navigation, targetStore, pageStore, pageConfig);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenerInfoMownTheLawnOperationInputPage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'lastMowingDate': GlobalKey(),
    'id': GlobalKey(),
    'address': GlobalKey(),
    'purpose': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getGardenerInfoMownTheLawnOperationInputMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getGardenerInfoMownTheLawnOperationInputTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getGardenerInfoMownTheLawnOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getGardenerInfoMownTheLawnOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<LawnStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.updateWith(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
