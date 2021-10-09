//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.equipment.table;

class GardenEquipmentTablePageStore extends _GardenEquipmentTablePageStore with _$GardenEquipmentTablePageStore {}

abstract class _GardenEquipmentTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _GardenEquipmentTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  void equipmentSetSort(GardenStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (equipmentSortColumnIndex != sortColumnIndex) {
      equipmentSortAsc = true;
    } else {
      equipmentSortAsc = !equipmentSortAsc;
    }

    equipmentSortColumnIndex = sortColumnIndex;
    equipmentSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersGardenEquipmentTableEquipment',
      sortColumnIndex: equipmentSortColumnIndex,
      sortColumnName: equipmentSortColumnName,
      sortAsc: equipmentSortAsc,
    );
    getEquipment(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture gardenEquipmentStoreFuture;

  @action
  Future<List<EquipmentStore>> getEquipment(GardenStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      gardenEquipmentStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenEquipmentList(
        ownerStore,
        sortColumn: equipmentSortColumnName,
        sortAscending: equipmentSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? equipmentQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.equipment.last : ownerStore.equipment.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<EquipmentStore> nextItemsList = await gardenEquipmentStoreFuture;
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

}

class GardenEquipmentTablePage extends StatefulWidget {
  static const String title = 'Table - Equipment';

  final GardenStore ownerStore;

  const GardenEquipmentTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenEquipmentTablePageState(ownerStore: ownerStore);
}

class _GardenEquipmentTablePageState extends State<GardenEquipmentTablePage> {
  final GardenStore ownerStore;

  final tableService = locator<TableService>();
  final GardenEquipmentTablePageStore pageStore = GardenEquipmentTablePageStore();
  final GardenEquipmentTableConfig pageConfig = GardenEquipmentTableConfig();
  GardenEquipmentTablePageActions pageActions;

  _GardenEquipmentTablePageState({@required this.ownerStore}) {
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
      'TestOperationParametersGardenEquipmentTableEquipment',
      sortColumnIndex: pageConfig.equipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.equipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.equipmentTableConfig.sortAsc,
    );

    pageStore.equipmentSortColumnIndex = equipmentSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.equipmentSortColumnName = equipmentSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.equipmentSortAsc = equipmentSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = GardenEquipmentTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenEquipmentTablePage.title));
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
        return getGardenEquipmentTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenEquipmentTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
