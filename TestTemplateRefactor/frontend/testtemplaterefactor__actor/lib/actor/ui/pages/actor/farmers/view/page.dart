//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.farmers.view;

class ActorFarmersViewPageStore extends _ActorFarmersViewPageStore with _$ActorFarmersViewPageStore {}

abstract class _ActorFarmersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorFarmersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.shops != null) targetStore.shops.sort(ActorFarmersViewPageStoreSortComparator.getShopsSortComparator(shopsSortColumnIndex, shopsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  FarmerStore targetStore;

  @action
  Future<void> refreshFarmer(FarmerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorFarmerGetByIdentifier(
        targetStore,
        mask: '{name,shops{name}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::Farmer";
      throw error;
    }
  }

  @action
  Future<void> updateFarmer(FarmerStore newTargetStore, FarmerStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorFarmerUpdate(newTargetStore);
      await refreshFarmer(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::Farmer";
      throw error;
    }
  }

  @action
  Future<void> deleteFarmer(FarmerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorFarmerDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete farmers";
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
      'TestTemplateRefactorActorFarmersViewShops',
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
  Future<void> createShops(FarmerStore ownerStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorFarmerShopsCreate(ownerStore, targetStore);
      refreshFarmer(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create shops";
      throw error;
    }
  }

  @action
  Future<void> deleteShopsOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore, FarmerStore ownerStore) async {
    try {
      await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDelete(targetStore);
      refreshFarmer(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete organicMarket";
      throw error;
    }
  }

  @action
  Future<void> updateShopsOrganicMarket(StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore, FarmerStore ownerStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketUpdate(targetStore);
      await refreshFarmer(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update organicMarket";
      throw error;
    }
  }

//OPERATIONS
}

class ActorFarmersViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorFarmersViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorFarmersViewPageState(idParam: idParam);
}

class _ActorFarmersViewPageState extends State<ActorFarmersViewPage> {
  final String idParam;
  FarmerStore targetStore;

  final tableService = locator<TableService>();
  final ActorFarmersViewPageStore pageStore = ActorFarmersViewPageStore();
  final ActorFarmersViewConfig pageConfig = ActorFarmersViewConfig();
  ActorFarmersViewPageActions pageActions;

  _ActorFarmersViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings shopsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorFarmersViewShops',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndex = shopsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnName = shopsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAsc = shopsSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = FarmerStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorFarmersViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshFarmer(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorFarmersViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorFarmersViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorFarmersViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorFarmersViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorFarmersViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
