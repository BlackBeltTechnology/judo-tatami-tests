//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.one_daisy.table;

class GardenInfoOneDaisyTablePageStore extends _GardenInfoOneDaisyTablePageStore with _$GardenInfoOneDaisyTablePageStore {}

abstract class _GardenInfoOneDaisyTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _GardenInfoOneDaisyTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  FlowerInfoStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'type', attributeLabel: 'type', filterType: FilterType.enumeration, enumValues: TypesFlowerType.values),
    FilterStore(attributeName: 'colour', attributeLabel: 'colour', filterType: FilterType.string),
  ];

  final String mask = '{type,colour}';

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
  int oneDaisyQueryLimit = (2.0 - 2).round();

  @action
  void setOneDaisyQueryLimit(double queryLimit) {
    oneDaisyQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture gardenInfoOneDaisyStoreFuture;

  @action
  Future<FlowerInfoStore> getOneDaisy(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      gardenInfoOneDaisyStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenInfoOneDaisyGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.oneDaisy = await gardenInfoOneDaisyStoreFuture;
      return ownerStore.oneDaisy;
    } on ApiException catch (error) {
      errorMessage = "Could not load oneDaisy";
      throw error;
    }
  }

  // OneDaisy range actions

}

class GardenInfoOneDaisyTablePage extends StatefulWidget {
  static const String title = 'Table - One Daisy';

  final GardenInfoStore ownerStore;

  const GardenInfoOneDaisyTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenInfoOneDaisyTablePageState(ownerStore: ownerStore);
}

class _GardenInfoOneDaisyTablePageState extends State<GardenInfoOneDaisyTablePage> {
  final GardenInfoStore ownerStore;

  final tableService = locator<TableService>();
  final GardenInfoOneDaisyTablePageStore pageStore = GardenInfoOneDaisyTablePageStore();
  final GardenInfoOneDaisyTableConfig pageConfig = GardenInfoOneDaisyTableConfig();
  GardenInfoOneDaisyTablePageActions pageActions;

  _GardenInfoOneDaisyTablePageState({@required this.ownerStore}) {
    if (pageConfig.oneDaisyTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.oneDaisyTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.oneDaisyTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.oneDaisyTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.oneDaisyTableConfig.filtersHorizontalOrientation);

    final navigation = locator<NavigationState>();
    pageActions = GardenInfoOneDaisyTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenInfoOneDaisyTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getOneDaisy(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenInfoOneDaisyTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenInfoOneDaisyTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenInfoOneDaisyTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenInfoOneDaisyTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
