//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.actor.owners.table;

class ActorOwnersTablePageStore extends _ActorOwnersTablePageStore with _$ActorOwnersTablePageStore {}

abstract class _ActorOwnersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorOwnersTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  OwnerInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
  ];

  final String mask = '{name}';

  bool filtersHorizontalOrientation = true;

  void setFiltersHorizontalOrientation(bool horizontal) {
    filtersHorizontalOrientation = horizontal;
  }

  @observable
  int pageMaxCol = 12;

  @action
  void setPageMaxCol(int maxCol) {
    pageMaxCol = maxCol;
  }

  @computed
  int get getPlusRowSize {
    if (availableFilterList.isEmpty) {
      return 0;
    }

    if (!filtersHorizontalOrientation) {
      return availableFilterList.length;
    }

    if (availableFilterList.length % (pageMaxCol / 4) == 0) {
      return (availableFilterList.length / (pageMaxCol / 4)).round();
    } else {
      return (availableFilterList.length / (pageMaxCol / 4)).truncate() + 1;
    }
  }

  @observable
  ObservableList<FilterStore> availableFilterList = <FilterStore>[].asObservable();

  @action
  void addNewFilter(FilterStore newFilterStore) => availableFilterList.add(FilterStore.clone(newFilterStore));

  @observable
  int ownersQueryLimit = (12.0 - 2).round();

  @action
  void setOwnersQueryLimit(double queryLimit) {
    ownersQueryLimit = queryLimit.round();
  }

  @observable
  List<OwnerInfoStore> ownersStoreList = ObservableList<OwnerInfoStore>();

  @computed
  bool get nextButtonEnable => ownersStoreList.length == ownersQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * ownersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int ownersSortColumnIndex;

  @observable
  String ownersSortColumnName;

  @observable
  bool ownersSortAsc;

  @action
  void ownersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (ownersSortColumnIndex != sortColumnIndex) {
      ownersSortAsc = true;
    } else {
      ownersSortAsc = !ownersSortAsc;
    }

    ownersSortColumnIndex = sortColumnIndex;
    ownersSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestTemplateRefactorActorOwnersTableOwners',
      sortColumnIndex: ownersSortColumnIndex,
      sortColumnName: ownersSortColumnName,
      sortAsc: ownersSortAsc,
    );
    getOwners().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorOwnersStoreFuture;

  @action
  Future<OwnerInfoStore> createOwners(OwnerInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testTemplateRefactorActorOwnersCreate(targetStore);
      getOwners();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create owners";
      throw error;
    }
  }

  @action
  Future<List<OwnerInfoStore>> getOwners({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorOwnersStoreFuture = ObservableFuture(_actorRepository.testTemplateRefactorActorOwnersList(
        sortColumn: ownersSortColumnName,
        sortAscending: ownersSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? ownersQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownersStoreList.last : ownersStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<OwnerInfoStore> nextItemsList = await actorOwnersStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return ownersStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownersStoreList.clear();
      ownersStoreList.addAll(nextItemsList);

      return ownersStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load owners";
      throw error;
    }
  }

  // Owners range actions

  @action
  Future<void> deleteOwnerInfo(OwnerInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorOwnerInfoDelete(targetStore);
      getOwners();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestTemplateRefactor::OwnerInfo";
      throw error;
    }
  }

  @action
  Future<void> updateOwnerInfo(OwnerInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTemplateRefactorOwnerInfoUpdate(newTargetStore);
      await getOwners();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTemplateRefactor::OwnerInfo";
      throw error;
    }
  }
}

class ActorOwnersTablePage extends StatefulWidget {
  static const String title = 'Table - Owners';

  @override
  State<StatefulWidget> createState() => _ActorOwnersTablePageState();
}

class _ActorOwnersTablePageState extends State<ActorOwnersTablePage> {
  final tableService = locator<TableService>();
  final ActorOwnersTablePageStore pageStore = ActorOwnersTablePageStore();
  final ActorOwnersTableConfig pageConfig = ActorOwnersTableConfig();
  ActorOwnersTablePageActions pageActions;

  _ActorOwnersTablePageState() {
    if (pageConfig.ownersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.ownersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.ownersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.ownersTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.ownersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings ownersSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestTemplateRefactorActorOwnersTableOwners',
      sortColumnIndex: pageConfig.ownersTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.ownersTableConfig.sortColumnName,
      sortAsc: pageConfig.ownersTableConfig.sortAsc,
    );

    pageStore.ownersSortColumnIndex = ownersSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.ownersSortColumnName = ownersSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.ownersSortAsc = ownersSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorOwnersTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorOwnersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getOwners().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorOwnersTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorOwnersTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorOwnersTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorOwnersTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
