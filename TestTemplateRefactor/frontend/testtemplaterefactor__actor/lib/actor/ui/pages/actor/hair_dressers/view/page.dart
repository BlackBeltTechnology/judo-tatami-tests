//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.hair_dressers.view;

class ActorHairDressersViewPageStore extends _ActorHairDressersViewPageStore with _$ActorHairDressersViewPageStore {}

abstract class _ActorHairDressersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorHairDressersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.shops != null)
      targetStore.shops.sort(ActorHairDressersViewPageStoreSortComparator.getShopsSortComparator(shopsSortColumnIndex, shopsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  HairDresserStore targetStore;

  @action
  Future<void> refreshHairDresser(HairDresserStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorHairDresserGetByIdentifier(
        targetStore,
        mask: '{name,shops{name}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::HairDresser";
      throw error;
    }
  }

  @action
  Future<void> updateHairDresser(HairDresserStore newTargetStore, HairDresserStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorHairDresserUpdate(newTargetStore);
      await refreshHairDresser(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::HairDresser";
      throw error;
    }
  }

  @action
  Future<void> deleteHairDresser(HairDresserStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorHairDresserDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete hairDressers";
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
      'TestTemplateRefactorActorHairDressersViewShops',
      sortColumnIndex: shopsSortColumnIndex,
      sortColumnName: shopsSortColumnName,
      sortAsc: shopsSortAsc,
    );

    store.shops.sort(sortCompare);
  }

  // Shops aggregation actions

  @observable
  ObservableFuture hairDresserShopsStoreFuture;

//OPERATIONS
}

class ActorHairDressersViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorHairDressersViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorHairDressersViewPageState(idParam: idParam);
}

class _ActorHairDressersViewPageState extends State<ActorHairDressersViewPage> {
  final String idParam;
  HairDresserStore targetStore;

  final tableService = locator<TableService>();
  final ActorHairDressersViewPageStore pageStore = ActorHairDressersViewPageStore();
  final ActorHairDressersViewConfig pageConfig = ActorHairDressersViewConfig();
  ActorHairDressersViewPageActions pageActions;

  _ActorHairDressersViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings shopsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorHairDressersViewShops',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndex = shopsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnName = shopsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAsc = shopsSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = HairDresserStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorHairDressersViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshHairDresser(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorHairDressersViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorHairDressersViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorHairDressersViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorHairDressersViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorHairDressersViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
