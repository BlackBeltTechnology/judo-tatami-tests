//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.equipment.table;

class GardenInfoEquipmentTablePageStore extends _GardenInfoEquipmentTablePageStore with _$GardenInfoEquipmentTablePageStore {}

abstract class _GardenInfoEquipmentTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState setActionLoadingState;
  LoadingState addActionLoadingState;

  _GardenInfoEquipmentTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    setActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    addActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  EquipmentStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'name', filterType: FilterType.string),
    FilterStore(attributeName: 'idNumber', attributeLabel: 'idNumber', filterType: FilterType.numeric),
    FilterStore(attributeName: 'damaged', attributeLabel: 'damaged', filterType: FilterType.boolean),
  ];

  final String mask = '{name,idNumber,damaged}';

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
  int equipmentQueryLimit = (12.0 - 2).round();

  @action
  void setEquipmentQueryLimit(double queryLimit) {
    equipmentQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * equipmentQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int equipmentSortColumnIndex;

  @observable
  String equipmentSortColumnName;

  @observable
  bool equipmentSortAsc;

  @action
  void equipmentSetSort(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (equipmentSortColumnIndex != sortColumnIndex) {
      equipmentSortAsc = true;
    } else {
      equipmentSortAsc = !equipmentSortAsc;
    }

    equipmentSortColumnIndex = sortColumnIndex;
    equipmentSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersGardenInfoEquipmentTableEquipment',
      sortColumnIndex: equipmentSortColumnIndex,
      sortColumnName: equipmentSortColumnName,
      sortAsc: equipmentSortAsc,
    );
    getEquipment(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture gardenInfoEquipmentStoreFuture;

  @action
  Future<List<EquipmentStore>> addEquipment(GardenInfoStore ownerStore, List<EquipmentStore> selectedStore) async {
    try {
      await _actorRepository.testOperationParametersGardenInfoAddEquipment(ownerStore, selectedStore);
      ownerStore.equipment.addAll(selectedStore);
      return ownerStore.equipment;
    } on ApiException catch (error) {
      errorMessage = "Could not add equipment";
      throw error;
    }
  }

  @action
  Future<void> removeEquipment(GardenInfoStore ownerStore, EquipmentStore selectedStore) async {
    try {
      errorMessage = null;
      gardenInfoEquipmentStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRemoveEquipment(ownerStore, [selectedStore]));
      await gardenInfoEquipmentStoreFuture;
      ownerStore.equipment.remove(selectedStore); // TODO: fix with remove more than 1 element
    } on ApiException catch (error) {
      errorMessage = "Could not remove equipment";
      throw error;
    }
  }

  @action
  Future<List<EquipmentStore>> getEquipment(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      gardenInfoEquipmentStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoEquipmentList(
        ownerStore,
        sortColumn: equipmentSortColumnName,
        sortAscending: equipmentSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? equipmentQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.equipment.last : ownerStore.equipment.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<EquipmentStore> nextItemsList = await gardenInfoEquipmentStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.equipment;
      }

      nextButtonEnable = true && nextItemsList.length >= equipmentQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.equipment.clear();
      ownerStore.equipment.addAll(nextItemsList);

      return ownerStore.equipment;
    } on ApiException catch (error) {
      errorMessage = "Could not load equipment";
      throw error;
    }
  }

  // Equipment range actions

  @observable
  ObservableFuture gardenInfoEquipmentStoreRangeFuture;

  @observable
  int equipmentSortColumnIndexRange;

  @observable
  String equipmentSortColumnNameRange;

  @observable
  bool equipmentSortAscRange;

  @observable
  List<EquipmentStore> equipmentStoreRangeList = ObservableList<EquipmentStore>();

  @computed
  int get equipmentTableForRangeItemsRangeStart => nextPageCounterForEquipmentRange * equipmentQueryLimit + 1;

  @computed
  int get equipmentTableForRangeItemsRangeEnd => equipmentTableForRangeItemsRangeStart - 1 + equipmentStoreRangeList.length;

  @computed
  bool get nextButtonEnableForEquipmentRange => equipmentStoreRangeList.length == equipmentQueryLimit && !nextPageIsEmptyForEquipmentRange;

  @observable
  int nextPageCounterForEquipmentRange = 0;

  @computed
  bool get previousButtonEnableForEquipmentRange => nextPageCounterForEquipmentRange > 0;

  @observable
  bool nextPageIsEmptyForEquipmentRange = false;

  @action
  void equipmentSetSortRange(GardenInfoStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (equipmentSortColumnIndexRange != sortColumnIndex) {
      equipmentSortAscRange = true;
    } else {
      equipmentSortAscRange = !equipmentSortAscRange;
    }

    equipmentSortColumnIndexRange = sortColumnIndex;
    equipmentSortColumnNameRange = sortColumnName;

    tableService.storeSorting(
      'TestOperationParametersGardenInfoEquipmentTableEquipmentRange',
      sortColumnIndex: equipmentSortColumnIndexRange,
      sortColumnName: equipmentSortColumnNameRange,
      sortAsc: equipmentSortAscRange,
    );

    getRangeForEquipment(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<EquipmentStore>> getRangeForEquipment(GardenInfoStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForEquipmentRange = 0;
      }

      gardenInfoEquipmentStoreRangeFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoRangeOfEquipmentToUpdate(
        ownerStore,
        sortColumn: equipmentSortColumnNameRange,
        sortAscending: equipmentSortAscRange,
        queryLimit: queryLimit ?? equipmentQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? equipmentStoreRangeList.last : equipmentStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<EquipmentStore> nextItemsList = await gardenInfoEquipmentStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForEquipmentRange = true;
        return equipmentStoreRangeList;
      }

      nextPageIsEmptyForEquipmentRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForEquipmentRange++;
        } else {
          nextPageCounterForEquipmentRange--;
        }
      }

      equipmentStoreRangeList.clear();
      equipmentStoreRangeList.addAll(nextItemsList);
      return equipmentStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of equipment";
      throw error;
    }
  }

  @action
  Future<void> setEquipment(GardenInfoStore ownerStore, List<EquipmentStore> selectedStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOperationParametersGardenInfoSetEquipment(ownerStore, selectedStore);
      getEquipment(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not set equipment";
      throw error;
    }
  }
}

class GardenInfoEquipmentTablePage extends StatefulWidget {
  static const String title = 'Table - Equipment';

  final GardenInfoStore ownerStore;

  const GardenInfoEquipmentTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoEquipmentTablePageState(ownerStore: ownerStore);
}

class _GardenInfoEquipmentTablePageState extends State<GardenInfoEquipmentTablePage> {
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoEquipmentTablePageStore pageStore = GardenInfoEquipmentTablePageStore();
  final GardenInfoEquipmentTableConfig pageConfig = GardenInfoEquipmentTableConfig();
  GardenInfoEquipmentTablePageActions pageActions;

  _GardenInfoEquipmentTablePageState({@required this.ownerStore}) {
    if (pageConfig.equipmentTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.equipmentTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.equipmentTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.equipmentTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.equipmentTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings equipmentSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenInfoEquipmentTableEquipment',
      sortColumnIndex: pageConfig.equipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.equipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.equipmentTableConfig.sortAsc,
    );

    pageStore.equipmentSortColumnIndex = equipmentSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.equipmentSortColumnName = equipmentSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.equipmentSortAsc = equipmentSortSettings.sortAsc; // TODO: JNG-2716

    // Rangeable sorting variables init with default values
    SortSettings equipmentSortRangeSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenInfoEquipmentTableEquipmentRange',
      sortColumnIndex: pageConfig.equipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.equipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.equipmentTableConfig.sortAsc,
    );

    pageStore.equipmentSortColumnIndexRange = equipmentSortRangeSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.equipmentSortColumnNameRange = equipmentSortRangeSettings.sortColumnName; // TODO: JNG-2716
    pageStore.equipmentSortAscRange = equipmentSortRangeSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = GardenInfoEquipmentTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoEquipmentTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getEquipment(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenInfoEquipmentTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenInfoEquipmentTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenInfoEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenInfoEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
