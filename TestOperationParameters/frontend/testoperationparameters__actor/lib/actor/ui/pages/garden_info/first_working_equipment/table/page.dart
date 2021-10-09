//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.first_working_equipment.table;

class GardenInfoFirstWorkingEquipmentTablePageStore extends _GardenInfoFirstWorkingEquipmentTablePageStore
    with _$GardenInfoFirstWorkingEquipmentTablePageStore {}

abstract class _GardenInfoFirstWorkingEquipmentTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _GardenInfoFirstWorkingEquipmentTablePageStore() {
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
  int firstWorkingEquipmentQueryLimit = (2.0 - 2).round();

  @action
  void setFirstWorkingEquipmentQueryLimit(double queryLimit) {
    firstWorkingEquipmentQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture gardenInfoFirstWorkingEquipmentStoreFuture;

  @action
  Future<EquipmentStore> getFirstWorkingEquipment(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      gardenInfoFirstWorkingEquipmentStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoFirstWorkingEquipmentGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.firstWorkingEquipment = await gardenInfoFirstWorkingEquipmentStoreFuture;
      return ownerStore.firstWorkingEquipment;
    } on ApiException catch (error) {
      errorMessage = "Could not load firstWorkingEquipment";
      throw error;
    }
  }

  // FirstWorkingEquipment range actions

}

class GardenInfoFirstWorkingEquipmentTablePage extends StatefulWidget {
  static const String title = 'Table - First Working Equipment';

  final GardenInfoStore ownerStore;

  const GardenInfoFirstWorkingEquipmentTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoFirstWorkingEquipmentTablePageState(ownerStore: ownerStore);
}

class _GardenInfoFirstWorkingEquipmentTablePageState extends State<GardenInfoFirstWorkingEquipmentTablePage> {
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoFirstWorkingEquipmentTablePageStore pageStore = GardenInfoFirstWorkingEquipmentTablePageStore();
  final GardenInfoFirstWorkingEquipmentTableConfig pageConfig = GardenInfoFirstWorkingEquipmentTableConfig();
  GardenInfoFirstWorkingEquipmentTablePageActions pageActions;

  _GardenInfoFirstWorkingEquipmentTablePageState({@required this.ownerStore}) {
    if (pageConfig.firstWorkingEquipmentTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.firstWorkingEquipmentTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.firstWorkingEquipmentTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.firstWorkingEquipmentTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.firstWorkingEquipmentTableConfig.filtersHorizontalOrientation);

    final navigation = locator<NavigationState>();
    pageActions = GardenInfoFirstWorkingEquipmentTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoFirstWorkingEquipmentTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getFirstWorkingEquipment(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenInfoFirstWorkingEquipmentTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenInfoFirstWorkingEquipmentTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenInfoFirstWorkingEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenInfoFirstWorkingEquipmentTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
