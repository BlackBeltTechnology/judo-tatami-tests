//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.dentists.view;

class ActorDentistsViewPageStore extends _ActorDentistsViewPageStore with _$ActorDentistsViewPageStore {}

abstract class _ActorDentistsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorDentistsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.shops != null) targetStore.shops.sort(ActorDentistsViewPageStoreSortComparator.getShopsSortComparator(shopsSortColumnIndex, shopsSortAsc));
    if (targetStore.shopsStrangeNameRelation != null)
      targetStore.shopsStrangeNameRelation.sort(ActorDentistsViewPageStoreSortComparator.getShopsStrangeNameRelationSortComparator(
          shopsStrangeNameRelationSortColumnIndex, shopsStrangeNameRelationSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  DentistStore targetStore;

  @action
  Future<void> refreshDentist(DentistStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorDentistGetByIdentifier(
        targetStore,
        mask: '{name,shops{name},shops_strange_NameRelation{name}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::Dentist";
      throw error;
    }
  }

  @action
  Future<void> updateDentist(DentistStore newTargetStore, DentistStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorDentistUpdate(newTargetStore);
      await refreshDentist(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::Dentist";
      throw error;
    }
  }

  @action
  Future<void> deleteDentist(DentistStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorDentistDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete dentists";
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
  List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> get shopsTablePagingList {
    int subListStart = shopsTablePageNumber * shopsQueryLimit;
    int subListEnd;
    if (shopsTableNextEnable) {
      subListEnd = subListStart + shopsQueryLimit;
    } else {
      subListEnd = targetStore.shops.length;
    }
    return targetStore.shops.sublist(subListStart, subListEnd);
  }

  @observable
  int shopsStrangeNameRelationQueryLimit = (3.0 - 2).round();

  // ShopsStrangeNameRelation embedded table paging

  @computed
  int get shopsStrangeNameRelationTableItemsRangeStart => shopsStrangeNameRelationTablePageNumber * shopsStrangeNameRelationQueryLimit + 1;

  @computed
  int get shopsStrangeNameRelationTableItemsRangeEnd => shopsStrangeNameRelationTableItemsRangeStart - 1 + shopsStrangeNameRelationTablePagingList.length;

  @observable
  int shopsStrangeNameRelationTablePageNumber = 0;

  @computed
  bool get shopsStrangeNameRelationTablePreviousEnable => shopsStrangeNameRelationTablePageNumber > 0;

  @computed
  bool get shopsStrangeNameRelationTableNextEnable =>
      (shopsStrangeNameRelationTablePageNumber * shopsStrangeNameRelationQueryLimit + shopsStrangeNameRelationQueryLimit) <
      targetStore.shopsStrangeNameRelation.length;

  @action
  void shopsStrangeNameRelationTableNextPage() {
    if (shopsStrangeNameRelationTableNextEnable) {
      shopsStrangeNameRelationTablePageNumber++;
    }
  }

  @action
  void shopsStrangeNameRelationTablePreviousPage() {
    if (shopsStrangeNameRelationTablePreviousEnable) {
      shopsStrangeNameRelationTablePageNumber--;
    }
  }

  @computed
  List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> get shopsStrangeNameRelationTablePagingList {
    int subListStart = shopsStrangeNameRelationTablePageNumber * shopsStrangeNameRelationQueryLimit;
    int subListEnd;
    if (shopsStrangeNameRelationTableNextEnable) {
      subListEnd = subListStart + shopsStrangeNameRelationQueryLimit;
    } else {
      subListEnd = targetStore.shopsStrangeNameRelation.length;
    }
    return targetStore.shopsStrangeNameRelation.sublist(subListStart, subListEnd);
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
  void shopsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, DentistStore store) {
    if (shopsSortColumnIndex != sortColumnIndex) {
      shopsSortAsc = true;
    } else {
      shopsSortAsc = !shopsSortAsc;
    }
    shopsSortColumnIndex = sortColumnIndex;
    shopsSortColumnName = sortColumnName;
    shopsSortCompare = sortCompare;

    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsViewShops',
      sortColumnIndex: shopsSortColumnIndex,
      sortColumnName: shopsSortColumnName,
      sortAsc: shopsSortAsc,
    );

    store.shops.sort(sortCompare);
  }

  // Shops aggregation actions

  @observable
  ObservableFuture dentistShopsStoreFuture;

  // ShopsStrangeNameRelation embedded table order

  @observable
  int shopsStrangeNameRelationSortColumnIndex;

  @observable
  String shopsStrangeNameRelationSortColumnName;

  @observable
  bool shopsStrangeNameRelationSortAsc;

  @observable
  Comparator shopsStrangeNameRelationSortCompare;

  @action
  void shopsStrangeNameRelationSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, DentistStore store) {
    if (shopsStrangeNameRelationSortColumnIndex != sortColumnIndex) {
      shopsStrangeNameRelationSortAsc = true;
    } else {
      shopsStrangeNameRelationSortAsc = !shopsStrangeNameRelationSortAsc;
    }
    shopsStrangeNameRelationSortColumnIndex = sortColumnIndex;
    shopsStrangeNameRelationSortColumnName = sortColumnName;
    shopsStrangeNameRelationSortCompare = sortCompare;

    tableService.storeSorting(
      'TestTemplateRefactorActorDentistsViewShopsStrangeNameRelation',
      sortColumnIndex: shopsStrangeNameRelationSortColumnIndex,
      sortColumnName: shopsStrangeNameRelationSortColumnName,
      sortAsc: shopsStrangeNameRelationSortAsc,
    );

    store.shopsStrangeNameRelation.sort(sortCompare);
  }

  // ShopsStrangeNameRelation aggregation actions

  @observable
  ObservableFuture dentistShopsStrangeNameRelationStoreFuture;

//OPERATIONS
}

class ActorDentistsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorDentistsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorDentistsViewPageState(idParam: idParam);
}

class _ActorDentistsViewPageState extends State<ActorDentistsViewPage> {
  final String idParam;
  DentistStore targetStore;

  final tableService = locator<TableService>();
  final ActorDentistsViewPageStore pageStore = ActorDentistsViewPageStore();
  final ActorDentistsViewConfig pageConfig = ActorDentistsViewConfig();
  ActorDentistsViewPageActions pageActions;

  _ActorDentistsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    SortSettings shopsSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsViewShops',
      sortColumnIndex: pageConfig.shopsTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsTableConfig.sortAsc,
    );

    pageStore.shopsSortColumnIndex = shopsSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsSortColumnName = shopsSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsSortAsc = shopsSortSettings.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    SortSettings shopsStrangeNameRelationSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorDentistsViewShopsStrangeNameRelation',
      sortColumnIndex: pageConfig.shopsStrangeNameRelationTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.shopsStrangeNameRelationTableConfig.sortColumnName,
      sortAsc: pageConfig.shopsStrangeNameRelationTableConfig.sortAsc,
    );

    pageStore.shopsStrangeNameRelationSortColumnIndex = shopsStrangeNameRelationSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.shopsStrangeNameRelationSortColumnName = shopsStrangeNameRelationSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.shopsStrangeNameRelationSortAsc = shopsStrangeNameRelationSortSettings.sortAsc; // TODO: JNG-2716

    targetStore = DentistStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorDentistsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshDentist(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorDentistsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorDentistsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorDentistsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorDentistsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorDentistsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
