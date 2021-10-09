//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.lawn.table;

class GardenLawnTablePageStore extends _GardenLawnTablePageStore with _$GardenLawnTablePageStore {}

abstract class _GardenLawnTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _GardenLawnTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  LawnStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'address', attributeLabel: 'string', filterType: FilterType.string),
    FilterStore(attributeName: 'id', attributeLabel: 'integer', filterType: FilterType.numeric),
    FilterStore(attributeName: 'lastMowingDate', attributeLabel: 'date', filterType: FilterType.date),
    FilterStore(attributeName: 'purpose', attributeLabel: 'purpose', filterType: FilterType.enumeration, enumValues: TypesPurpose.values),
  ];

  final String mask = '{address,id,lastMowingDate,purpose}';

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
  int lawnQueryLimit = (2.0 - 2).round();

  @action
  void setLawnQueryLimit(double queryLimit) {
    lawnQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture gardenLawnStoreFuture;

  @action
  Future<LawnStore> getLawn(GardenStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      gardenLawnStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenLawnGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.lawn = await gardenLawnStoreFuture;
      return ownerStore.lawn;
    } on ApiException catch (error) {
      errorMessage = "Could not load lawn";
      throw error;
    }
  }

  // Lawn range actions

}

class GardenLawnTablePage extends StatefulWidget {
  static const String title = 'Table - Lawn';

  final GardenStore ownerStore;

  const GardenLawnTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenLawnTablePageState(ownerStore: ownerStore);
}

class _GardenLawnTablePageState extends State<GardenLawnTablePage> {
  final GardenStore ownerStore;

  final tableService = locator<TableService>();
  final GardenLawnTablePageStore pageStore = GardenLawnTablePageStore();
  final GardenLawnTableConfig pageConfig = GardenLawnTableConfig();
  GardenLawnTablePageActions pageActions;

  _GardenLawnTablePageState({@required this.ownerStore}) {
    if (pageConfig.lawnTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.lawnTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.lawnTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.lawnTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.lawnTableConfig.filtersHorizontalOrientation);

    final navigation = locator<NavigationState>();
    pageActions = GardenLawnTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenLawnTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getLawn(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenLawnTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenLawnTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenLawnTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenLawnTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
