//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden.extra_gnome.table;

class GardenExtraGnomeTablePageStore extends _GardenExtraGnomeTablePageStore with _$GardenExtraGnomeTablePageStore {}

abstract class _GardenExtraGnomeTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  TableService tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;

  _GardenExtraGnomeTablePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  GnomeStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'hatColour', attributeLabel: 'hatColour', filterType: FilterType.string),
  ];

  final String mask = '{hatColour}';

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
  int extraGnomeQueryLimit = (2.0 - 2).round();

  @action
  void setExtraGnomeQueryLimit(double queryLimit) {
    extraGnomeQueryLimit = queryLimit.round();
  }

  @observable
  ObservableFuture gardenExtraGnomeStoreFuture;

  @action
  Future<GnomeStore> getExtraGnome(GardenStore ownerStore, {int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      gardenExtraGnomeStoreFuture = ObservableFuture(_actorRepository.testOperationParametersGardenExtraGnomeGet(
        ownerStore,
        mask: mask,
      ));
      ownerStore.extraGnome = await gardenExtraGnomeStoreFuture;
      return ownerStore.extraGnome;
    } on ApiException catch (error) {
      errorMessage = "Could not load extraGnome";
      throw error;
    }
  }

  // ExtraGnome range actions

}

class GardenExtraGnomeTablePage extends StatefulWidget {
  static const String title = 'Table - Extra Gnome';

  final GardenStore ownerStore;

  const GardenExtraGnomeTablePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GardenExtraGnomeTablePageState(ownerStore: ownerStore);
}

class _GardenExtraGnomeTablePageState extends State<GardenExtraGnomeTablePage> {
  final GardenStore ownerStore;

  final tableService = locator<TableService>();
  final GardenExtraGnomeTablePageStore pageStore = GardenExtraGnomeTablePageStore();
  final GardenExtraGnomeTableConfig pageConfig = GardenExtraGnomeTableConfig();
  GardenExtraGnomeTablePageActions pageActions;

  _GardenExtraGnomeTablePageState({@required this.ownerStore}) {
    if (pageConfig.extraGnomeTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.extraGnomeTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.extraGnomeTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.extraGnomeTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.extraGnomeTableConfig.filtersHorizontalOrientation);

    final navigation = locator<NavigationState>();
    pageActions = GardenExtraGnomeTablePageActions(navigation, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, GardenExtraGnomeTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getExtraGnome(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getGardenExtraGnomeTableMobilePage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getGardenExtraGnomeTableTabletPage(context, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getGardenExtraGnomeTableDesktopPage(context, ownerStore, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getGardenExtraGnomeTableDesktopPage(context, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
