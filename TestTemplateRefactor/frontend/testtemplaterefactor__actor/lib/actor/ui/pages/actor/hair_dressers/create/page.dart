//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.hair_dressers.create;

class ActorHairDressersCreatePageStore extends _ActorHairDressersCreatePageStore with _$ActorHairDressersCreatePageStore {}

abstract class _ActorHairDressersCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorHairDressersCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  HairDresserStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
    'shops': ErrorMessage(),
  }.asObservable();

  @action
  Future<HairDresserStore> getDefaults() async {
    try {
      return await _actorRepository.testTemplateRefactorHairDresserDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<HairDresserStore> validate(HairDresserStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTemplateRefactorActorHairDressersValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate hairDressers";
      throw error;
    }
  }

  @observable
  int shopsQueryLimit = (3.0 - 2).round();

  // Shops embedded table paging

  @computed
  int get shopsTableItemsRangeStart => shopsTablePageNumber * shopsQueryLimit + 1;

  @computed
  int get shopsTableItemsRangeEnd => shopsTableItemsRangeStart - 1 + shopsTablePagingList.length;

  @observable
  int shopsTablePageNumber = 0;

  @computed
  bool get shopsTablePreviousEnable => shopsTablePageNumber > 0;

  @computed
  bool get shopsTableNextEnable => (shopsTablePageNumber * shopsQueryLimit + shopsQueryLimit) < targetStore.shops.length;

  @action
  void shopsTableNextPage() {
    if (shopsTableNextEnable) {
      shopsTablePageNumber++;
    }
  }

  @action
  void shopsTablePreviousPage() {
    if (shopsTablePreviousEnable) {
      shopsTablePageNumber--;
    }
  }

  @computed
  List<StrangePackageNameShopsServicesHairSalonStore> get shopsTablePagingList {
    int subListStart = shopsTablePageNumber * shopsQueryLimit;
    int subListEnd;
    if (shopsTableNextEnable) {
      subListEnd = subListStart + shopsQueryLimit;
    } else {
      subListEnd = targetStore.shops.length;
    }
    return targetStore.shops.sublist(subListStart, subListEnd);
  }

  // Shops range actions

  @observable
  ObservableFuture hairDresserShopsStoreRangeFuture;

  @observable
  int shopsSortColumnIndexRange;

  @observable
  String shopsSortColumnNameRange;

  @observable
  bool shopsSortAscRange;

  @observable
  List<StrangePackageNameShopsServicesHairSalonStore> shopsStoreRangeList = ObservableList<StrangePackageNameShopsServicesHairSalonStore>();

  @computed
  int get shopsTableForRangeItemsRangeStart => nextPageCounterForShopsRange * shopsQueryLimit + 1;

  @computed
  int get shopsTableForRangeItemsRangeEnd => shopsTableForRangeItemsRangeStart - 1 + shopsStoreRangeList.length;

  @computed
  bool get nextButtonEnableForShopsRange => shopsStoreRangeList.length == shopsQueryLimit && !nextPageIsEmptyForShopsRange;

  @observable
  int nextPageCounterForShopsRange = 0;

  @computed
  bool get previousButtonEnableForShopsRange => nextPageCounterForShopsRange > 0;

  @observable
  bool nextPageIsEmptyForShopsRange = false;

  @action
  void shopsSetSortRange(HairDresserStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (shopsSortColumnIndexRange != sortColumnIndex) {
      shopsSortAscRange = true;
    } else {
      shopsSortAscRange = !shopsSortAscRange;
    }

    shopsSortColumnIndexRange = sortColumnIndex;
    shopsSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestTemplateRefactorActorHairDressersCreateShopsRange',
      sortColumnIndex: shopsSortColumnIndexRange,
      sortColumnName: shopsSortColumnNameRange,
      sortAsc: shopsSortAscRange,
    );

    getRangeForShops(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> getRangeForShops(HairDresserStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForShopsRange = 0;
      }

      hairDresserShopsStoreRangeFuture = ObservableFuture(_actorRepository.testTemplateRefactorHairDresserRangeOfShopsToCreate(
        ownerStore,
        sortColumn: shopsSortColumnNameRange,
        sortAscending: shopsSortAscRange,
        queryLimit: queryLimit ?? shopsQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? shopsStoreRangeList.last : shopsStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<StrangePackageNameShopsServicesHairSalonStore> nextItemsList = await hairDresserShopsStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForShopsRange = true;
        return shopsStoreRangeList;
      }

      nextPageIsEmptyForShopsRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForShopsRange++;
        } else {
          nextPageCounterForShopsRange--;
        }
      }

      shopsStoreRangeList.clear();
      shopsStoreRangeList.addAll(nextItemsList);
      return shopsStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of shops";
      throw error;
    }
  }

  // Shops embedded table order

  @observable
  int shopsSortColumnIndex;

  @observable
  String shopsSortColumnName;

  @observable
  bool shopsSortAsc;

  @observable
  Comparator shopsSortCompare;

  @action
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, HairDresserStore store) {
    if (shopsSortColumnIndex != sortColumnIndex) {
      shopsSortAsc = true;
    } else {
      shopsSortAsc = !shopsSortAsc;
    }
    shopsSortColumnIndex = sortColumnIndex;
    shopsSortColumnName = sortColumnName;
    shopsSortCompare = sortCompare;

    tableService.storeSorting(
      'TestTemplateRefactorActorHairDressersCreateShops',
      sortColumnIndex: shopsSortColumnIndex,
      sortColumnName: shopsSortColumnName,
      sortAsc: shopsSortAsc,
    );

    store.shops.sort(sortCompare);
  }

  // Shops aggregation actions

  @observable
  ObservableFuture hairDresserShopsStoreFuture;

  @action
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> addShops(
      HairDresserStore ownerStore, List<StrangePackageNameShopsServicesHairSalonStore> selectedStore) async {
    try {
      ownerStore.shops.addAll(selectedStore);
      return ownerStore.shops;
    } on ApiException catch (error) {
      errorMessage = "Could not add shops";
      throw error;
    }
  }

  @action
  Future<void> removeShops(HairDresserStore ownerStore, StrangePackageNameShopsServicesHairSalonStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.shops.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove shops";
      throw error;
    }
  }

  @action
  Future<void> setShops(HairDresserStore ownerStore, List<StrangePackageNameShopsServicesHairSalonStore> selectedStore) async {
    try {
      ownerStore.shops = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set shops";
      throw error;
    }
  }
}

class ActorHairDressersCreatePage extends StatefulWidget {
  static const String title = 'Form - Hair Dresser';

  const ActorHairDressersCreatePage({Key key}) : super(key: key);

  @override
  _ActorHairDressersCreatePageState createState() => _ActorHairDressersCreatePageState();
}

class _ActorHairDressersCreatePageState extends State<ActorHairDressersCreatePage> {
  final HairDresserStore targetStore = HairDresserStore();

  final tableService = locator<TableService>();
  final ActorHairDressersCreatePageStore pageStore = ActorHairDressersCreatePageStore();
  final ActorHairDressersCreateConfig pageConfig = ActorHairDressersCreateConfig();
  ActorHairDressersCreatePageActions pageActions;

  Future<HairDresserStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorHairDressersCreatePageState() {
    pageStore.targetStore = targetStore;

    /// Rangeable (table) sorting variables init with default values
    SortSettings shopsTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorHairDressersCreateShopsRange',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndexRange = shopsTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnNameRange = shopsTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAscRange = shopsTableRangeSortSettings.sortAsc;

    final navigation = locator<NavigationState>();
    pageActions = ActorHairDressersCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorHairDressersCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorHairDressersCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorHairDressersCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorHairDressersCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorHairDressersCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<HairDresserStore>(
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
