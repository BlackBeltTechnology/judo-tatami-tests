//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.banks.table;

class ActorBanksTablePageStore extends _ActorBanksTablePageStore with _$ActorBanksTablePageStore {}

abstract class _ActorBanksTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorBanksTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  BankInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'address', attributeLabel: 'address', filterType: FilterType.string),
  ];

  final String mask = '{name,address}';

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
  int banksQueryLimit = (12.0 - 2).round();

  @action
  void setBanksQueryLimit(double queryLimit) {
    banksQueryLimit = queryLimit.round();
  }

  @observable
  List<BankInfoStore> banksStoreList = ObservableList<BankInfoStore>();

  @computed
  bool get nextButtonEnable => banksStoreList.length == banksQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * banksQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int banksSortColumnIndex;

  @observable
  String banksSortColumnName;

  @observable
  bool banksSortAsc;

  @action
  void banksSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (banksSortColumnIndex != sortColumnIndex) {
      banksSortAsc = true;
    } else {
      banksSortAsc = !banksSortAsc;
    }

    banksSortColumnIndex = sortColumnIndex;
    banksSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOptionalTypeActorBanksTableBanks',
      sortColumnIndex: banksSortColumnIndex,
      sortColumnName: banksSortColumnName,
      sortAsc: banksSortAsc,
    );
    getBanks().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorBanksStoreFuture;

  @action
  Future<BankInfoStore> createBanks(BankInfoStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testOptionalTypeActorBanksCreate(targetStore);
      getBanks();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create banks";
      throw error;
    }
  }

  @action
  Future<List<BankInfoStore>> getBanks({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorBanksStoreFuture = ObservableFuture(_actorRepository.testOptionalTypeActorBanksList(
        sortColumn: banksSortColumnName,
        sortAscending: banksSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? banksQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? banksStoreList.last : banksStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<BankInfoStore> nextItemsList = await actorBanksStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return banksStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      banksStoreList.clear();
      banksStoreList.addAll(nextItemsList);

      return banksStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load banks";
      throw error;
    }
  }

  // Banks range actions

  @action
  Future<void> deleteBankInfo(BankInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankInfoDelete(targetStore);
      getBanks();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestOptionalType::BankInfo";
      throw error;
    }
  }

  @action
  Future<void> updateBankInfo(BankInfoStore newTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankInfoUpdate(newTargetStore);
      await getBanks();
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::BankInfo";
      throw error;
    }
  }
}

class ActorBanksTablePage extends StatefulWidget {
  static const String title = 'Table - Banks';

  @override
  State<StatefulWidget> createState() => _ActorBanksTablePageState();
}

class _ActorBanksTablePageState extends State<ActorBanksTablePage> {
  final tableService = locator<TableService>();
  final ActorBanksTablePageStore pageStore = ActorBanksTablePageStore();
  final ActorBanksTableConfig pageConfig = ActorBanksTableConfig();
  ActorBanksTablePageActions pageActions;

  _ActorBanksTablePageState() {
    if (pageConfig.banksTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.banksTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.banksTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.banksTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.banksTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings banksSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOptionalTypeActorBanksTableBanks',
      sortColumnIndex: pageConfig.banksTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.banksTableConfig.sortColumnName,
      sortAsc: pageConfig.banksTableConfig.sortAsc,
    );

    pageStore.banksSortColumnIndex = banksSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.banksSortColumnName = banksSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.banksSortAsc = banksSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorBanksTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorBanksTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getBanks().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorBanksTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorBanksTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorBanksTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorBanksTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
