//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.managers.table;

class ActorManagersTablePageStore extends _ActorManagersTablePageStore with _$ActorManagersTablePageStore {}

abstract class _ActorManagersTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _ActorManagersTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  ManagerStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'Name', filterType: FilterType.string),
    FilterStore(attributeName: 'email', attributeLabel: 'Email', filterType: FilterType.string),
  ];

  // final String mask = '{name,email}';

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
  int managersQueryLimit = (12.0 - 2).round();

  @action
  void setManagersQueryLimit(double queryLimit) {
    managersQueryLimit = queryLimit.round();
  }

  @observable
  List<ManagerStore> managersStoreList = ObservableList<ManagerStore>();

  @computed
  bool get nextButtonEnable => managersStoreList.length == managersQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * managersQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int managersSortColumnIndex;

  @observable
  String managersSortColumnName;

  @observable
  bool managersSortAsc;

  @action
  void managersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (managersSortColumnIndex != sortColumnIndex) {
      managersSortAsc = true;
    } else {
      managersSortAsc = !managersSortAsc;
    }

    managersSortColumnIndex = sortColumnIndex;
    managersSortColumnName = sortColumnName;
    getManagers().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorManagersStoreFuture;

  @action
  Future<List<ManagerStore>> getManagers({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorManagersStoreFuture = ObservableFuture(_actorRepository.testTransientFieldsActorManagersList(
        sortColumn: managersSortColumnName,
        sortAscending: managersSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? managersQueryLimit,
        // mask: mask,
        lastItem: isNext != null ? (isNext ? managersStoreList.last : managersStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ManagerStore> nextItemsList = await actorManagersStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return managersStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      managersStoreList.clear();
      managersStoreList.addAll(nextItemsList);

      return managersStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load managers";
      throw error;
    }
  }

  // Managers range actions

  @action
  Future<void> deleteManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTransientFieldsManagerDelete(targetStore);
      getManagers();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestTransientFields::Manager";
      throw error;
    }
  }
}

class ActorManagersTablePage extends StatefulWidget {
  static const String title = 'Table - Managers';

  @override
  State<StatefulWidget> createState() => _ActorManagersTablePageState();
}

class _ActorManagersTablePageState extends State<ActorManagersTablePage> {
  final ActorManagersTablePageStore pageStore = ActorManagersTablePageStore();
  final ActorManagersTableConfig pageConfig = ActorManagersTableConfig();
  ActorManagersTablePageActions pageActions;

  _ActorManagersTablePageState() {
    if (pageConfig.managersTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.managersTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.managersTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.managersTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.managersTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    pageStore.managersSortColumnIndex = pageConfig.managersTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.managersSortColumnName = pageConfig.managersTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.managersSortAsc = pageConfig.managersTableConfig.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorManagersTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorManagersTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getManagers().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorManagersTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorManagersTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorManagersTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorManagersTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
