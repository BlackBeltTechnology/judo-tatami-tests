//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.farmers.update;

class ActorFarmersUpdatePageStore extends _ActorFarmersUpdatePageStore with _$ActorFarmersUpdatePageStore {}

abstract class _ActorFarmersUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorFarmersUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.shops != null) targetStore.shops.sort(ActorFarmersUpdatePageStoreSortComparator.getShopsSortComparator(shopsSortColumnIndex, shopsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  FarmerStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'name': ErrorMessage(),
    'shops': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshFarmer(FarmerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorFarmerGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::Farmer";
      throw error;
    }
  }

  @action
  Future<FarmerStore> validate(FarmerStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTemplateRefactorFarmerValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestTemplateRefactor::Farmer";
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
  List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> get shopsTablePagingList {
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
  ObservableFuture farmerShopsStoreRangeFuture;

  @observable
  int shopsSortColumnIndexRange;

  @observable
  String shopsSortColumnNameRange;

  @observable
  bool shopsSortAscRange;

  @observable
  List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> shopsStoreRangeList =
      ObservableList<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>();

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
  void shopsSetSortRange(FarmerStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (shopsSortColumnIndexRange != sortColumnIndex) {
      shopsSortAscRange = true;
    } else {
      shopsSortAscRange = !shopsSortAscRange;
    }

    shopsSortColumnIndexRange = sortColumnIndex;
    shopsSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestTemplateRefactorActorFarmersEditShopsRange',
      sortColumnIndex: shopsSortColumnIndexRange,
      sortColumnName: shopsSortColumnNameRange,
      sortAsc: shopsSortAscRange,
    );

    getRangeForShops(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> getRangeForShops(FarmerStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForShopsRange = 0;
      }

      farmerShopsStoreRangeFuture = ObservableFuture(_actorRepository.testTemplateRefactorFarmerRangeOfShopsToUpdate(
        ownerStore,
        sortColumn: shopsSortColumnNameRange,
        sortAscending: shopsSortAscRange,
        queryLimit: queryLimit ?? shopsQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? shopsStoreRangeList.last : shopsStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> nextItemsList = await farmerShopsStoreRangeFuture;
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
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, FarmerStore store) {
    if (shopsSortColumnIndex != sortColumnIndex) {
      shopsSortAsc = true;
    } else {
      shopsSortAsc = !shopsSortAsc;
    }
    shopsSortColumnIndex = sortColumnIndex;
    shopsSortColumnName = sortColumnName;
    shopsSortCompare = sortCompare;

    tableService.storeSorting(
      'TestTemplateRefactorActorFarmersEditShops',
      sortColumnIndex: shopsSortColumnIndex,
      sortColumnName: shopsSortColumnName,
      sortAsc: shopsSortAsc,
    );

    store.shops.sort(sortCompare);
  }

  // Shops aggregation actions

  @observable
  ObservableFuture farmerShopsStoreFuture;

  @action
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> addShops(
      FarmerStore ownerStore, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selectedStore) async {
    try {
      ownerStore.shops.addAll(selectedStore);
      return ownerStore.shops;
    } on ApiException catch (error) {
      errorMessage = "Could not add shops";
      throw error;
    }
  }

  @action
  Future<void> removeShops(FarmerStore ownerStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.shops.remove(selectedStore);
    } on ApiException catch (error) {
      errorMessage = "Could not remove shops";
      throw error;
    }
  }

  @action
  Future<void> setShops(FarmerStore ownerStore, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selectedStore) async {
    try {
      ownerStore.shops = selectedStore.asObservable();
    } on ApiException catch (error) {
      errorMessage = "Could not set shops";
      throw error;
    }
  }
}

class ActorFarmersUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final FarmerStore targetStore;

  const ActorFarmersUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorFarmersUpdatePageState(targetStore: targetStore);
}

class _ActorFarmersUpdatePageState extends State<ActorFarmersUpdatePage> {
  final FarmerStore targetStore;

  final tableService = locator<TableService>();
  final ActorFarmersUpdatePageStore pageStore = ActorFarmersUpdatePageStore();
  final ActorFarmersUpdateConfig pageConfig = ActorFarmersUpdateConfig();
  ActorFarmersUpdatePageActions pageActions;

  _ActorFarmersUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (table) sorting variables init with default values
    SortSettings shopsTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorFarmersEditShopsRange',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndexRange = shopsTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnNameRange = shopsTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAscRange = shopsTableRangeSortSettings.sortAsc;

    /// Aggregate table sorting variables init with default values
    SortSettings shopsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorFarmersEditShops',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndex = shopsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnName = shopsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAsc = shopsSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorFarmersUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFarmersUpdatePage.title) + ' - ${targetStore.name}');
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
        return getActorFarmersUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorFarmersUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorFarmersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorFarmersUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
