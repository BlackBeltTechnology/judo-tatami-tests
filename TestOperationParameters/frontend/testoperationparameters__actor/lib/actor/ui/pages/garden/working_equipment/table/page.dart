//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.working_equipment.table;

class GardenWorkingEquipmentTablePageStore extends _GardenWorkingEquipmentTablePageStore with _$GardenWorkingEquipmentTablePageStore {}

abstract class _GardenWorkingEquipmentTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _GardenWorkingEquipmentTablePageStore() {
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
  int workingEquipmentQueryLimit = (12.0 - 2).round();

  @action
  void setWorkingEquipmentQueryLimit(double queryLimit) {
    workingEquipmentQueryLimit = queryLimit.round();
  }

  @observable
  bool nextButtonEnable = true;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * workingEquipmentQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int workingEquipmentSortColumnIndex;

  @observable
  String workingEquipmentSortColumnName;

  @observable
  bool workingEquipmentSortAsc;

  @action
  void workingEquipmentSetSort(GardenStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (workingEquipmentSortColumnIndex != sortColumnIndex) {
      workingEquipmentSortAsc = true;
    } else {
      workingEquipmentSortAsc = !workingEquipmentSortAsc;
    }

    workingEquipmentSortColumnIndex = sortColumnIndex;
    workingEquipmentSortColumnName = sortColumnName;
    tableService.storeSorting(
      'TestOperationParametersGardenWorkingEquipmentTableWorkingEquipment',
      sortColumnIndex: workingEquipmentSortColumnIndex,
      sortColumnName: workingEquipmentSortColumnName,
      sortAsc: workingEquipmentSortAsc,
    );
    getWorkingEquipment(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture gardenWorkingEquipmentStoreFuture;

  @action
  Future<List<EquipmentStore>> getWorkingEquipment(GardenStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      gardenWorkingEquipmentStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenWorkingEquipmentList(
        ownerStore,
        sortColumn: workingEquipmentSortColumnName,
        sortAscending: workingEquipmentSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? workingEquipmentQueryLimit,
        mask: mask,
        lastItem: isNext != null ? (isNext ? ownerStore.workingEquipment.last : ownerStore.workingEquipment.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<EquipmentStore> nextItemsList = await gardenWorkingEquipmentStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextButtonEnable = false;
        return ownerStore.workingEquipment;
      }

      nextButtonEnable = true && nextItemsList.length >= workingEquipmentQueryLimit;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      ownerStore.workingEquipment.clear();
      ownerStore.workingEquipment.addAll(nextItemsList);

      return ownerStore.workingEquipment;
    } on ApiException catch (error) {
      errorMessage = "Could not load workingEquipment";
      throw error;
    }
  }

  // WorkingEquipment range actions

}

class GardenWorkingEquipmentTablePage extends StatefulWidget {
  static const String title = 'Table - Working Equipment';

  final GardenStore ownerStore;

  const GardenWorkingEquipmentTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenWorkingEquipmentTablePageState(ownerStore: ownerStore);
}

class _GardenWorkingEquipmentTablePageState extends State<GardenWorkingEquipmentTablePage> {
  final GardenStore ownerStore;

  final tableService = locator<TableService>();
  final GardenWorkingEquipmentTablePageStore pageStore = GardenWorkingEquipmentTablePageStore();
  final GardenWorkingEquipmentTableConfig pageConfig = GardenWorkingEquipmentTableConfig();
  GardenWorkingEquipmentTablePageActions pageActions;

  _GardenWorkingEquipmentTablePageState({@required this.ownerStore}) {
    if (pageConfig.workingEquipmentTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.workingEquipmentTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.workingEquipmentTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.workingEquipmentTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.workingEquipmentTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    SortSettings workingEquipmentSortSettings = pageStore.tableService.loadSortingUsingFallback(
      'TestOperationParametersGardenWorkingEquipmentTableWorkingEquipment',
      sortColumnIndex: pageConfig.workingEquipmentTableConfig.sortColumnIndex,
      sortColumnName: pageConfig.workingEquipmentTableConfig.sortColumnName,
      sortAsc: pageConfig.workingEquipmentTableConfig.sortAsc,
    );

    pageStore.workingEquipmentSortColumnIndex = workingEquipmentSortSettings.sortColumnIndex; // TODO: JNG-2716
    pageStore.workingEquipmentSortColumnName = workingEquipmentSortSettings.sortColumnName; // TODO: JNG-2716
    pageStore.workingEquipmentSortAsc = workingEquipmentSortSettings.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = GardenWorkingEquipmentTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenWorkingEquipmentTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getWorkingEquipment(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenWorkingEquipmentTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenWorkingEquipmentTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenWorkingEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenWorkingEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
