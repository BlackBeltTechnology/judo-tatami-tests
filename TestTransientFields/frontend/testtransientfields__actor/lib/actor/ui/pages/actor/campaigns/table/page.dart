//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.campaigns.table;

class ActorCampaignsTablePageStore extends _ActorCampaignsTablePageStore with _$ActorCampaignsTablePageStore {}

abstract class _ActorCampaignsTablePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState refreshActionLoadingState;
  LoadingState filterActionLoadingState;
  LoadingState createActionLoadingState;

  _ActorCampaignsTablePageStore() {
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  CampaignStore targetStore;

  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'startDate', attributeLabel: 'Start Date', filterType: FilterType.date),
    FilterStore(attributeName: 'finishDate', attributeLabel: 'Finish Date', filterType: FilterType.date),
    FilterStore(attributeName: 'title', attributeLabel: 'Title', filterType: FilterType.string),
  ];

  // final String mask = '{startDate,finishDate,title}';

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
  int campaignsQueryLimit = (12.0 - 2).round();

  @action
  void setCampaignsQueryLimit(double queryLimit) {
    campaignsQueryLimit = queryLimit.round();
  }

  @observable
  List<CampaignStore> campaignsStoreList = ObservableList<CampaignStore>();

  @computed
  bool get nextButtonEnable => campaignsStoreList.length == campaignsQueryLimit && !nextPageIsEmpty;

  @computed
  int get pageTableItemsRangeStart => nextPageCounter * campaignsQueryLimit + 1;

  @observable
  int nextPageCounter = 0;

  @computed
  bool get previousButtonEnable => nextPageCounter > 0;

  @observable
  bool nextPageIsEmpty = false;

  @observable
  int campaignsSortColumnIndex;

  @observable
  String campaignsSortColumnName;

  @observable
  bool campaignsSortAsc;

  @action
  void campaignsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    if (campaignsSortColumnIndex != sortColumnIndex) {
      campaignsSortAsc = true;
    } else {
      campaignsSortAsc = !campaignsSortAsc;
    }

    campaignsSortColumnIndex = sortColumnIndex;
    campaignsSortColumnName = sortColumnName;
    getCampaigns().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @observable
  ObservableFuture actorCampaignsStoreFuture;

  @action
  Future<CampaignStore> createCampaigns(CampaignStore targetStore) async {
    try {
      errorMessage = null;
      var created = await _actorRepository.testTransientFieldsActorCampaignsCreate(targetStore);
      getCampaigns();
      return created;
    } on ApiException catch (error) {
      errorMessage = "Could not create campaigns";
      throw error;
    }
  }

  @action
  Future<List<CampaignStore>> getCampaigns({int queryLimit, bool isNext}) async {
    try {
      errorMessage = null;
      if (isNext == null) {
        nextPageCounter = 0;
      }

      actorCampaignsStoreFuture = ObservableFuture(_actorRepository.testTransientFieldsActorCampaignsList(
        sortColumn: campaignsSortColumnName,
        sortAscending: campaignsSortAsc,
        filterStoreList: availableFilterList,
        queryLimit: queryLimit ?? campaignsQueryLimit,
        // mask: mask,
        lastItem: isNext != null ? (isNext ? campaignsStoreList.last : campaignsStoreList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<CampaignStore> nextItemsList = await actorCampaignsStoreFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmpty = true;
        return campaignsStoreList;
      }

      nextPageIsEmpty = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounter++;
        } else {
          nextPageCounter--;
        }
      }

      campaignsStoreList.clear();
      campaignsStoreList.addAll(nextItemsList);

      return campaignsStoreList;
    } on ApiException catch (error) {
      errorMessage = "Could not load campaigns";
      throw error;
    }
  }

  // Campaigns range actions

  @action
  Future<void> deleteCampaign(CampaignStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTransientFieldsCampaignDelete(targetStore);
      getCampaigns();
    } on ApiException catch (error) {
      errorMessage = "Could not delete TestTransientFields::Campaign";
      throw error;
    }
  }

  @action
  Future<CampaignStore> updateCampaign(CampaignStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsCampaignUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTransientFields::Campaign";
      throw error;
    }
  }
}

class ActorCampaignsTablePage extends StatefulWidget {
  static const String title = 'Table - Campaigns';

  @override
  State<StatefulWidget> createState() => _ActorCampaignsTablePageState();
}

class _ActorCampaignsTablePageState extends State<ActorCampaignsTablePage> {
  final ActorCampaignsTablePageStore pageStore = ActorCampaignsTablePageStore();
  final ActorCampaignsTableConfig pageConfig = ActorCampaignsTableConfig();
  ActorCampaignsTablePageActions pageActions;

  _ActorCampaignsTablePageState() {
    if (pageConfig.campaignsTableConfig.defaultOpenedFilters.isNotEmpty) {
      pageStore.availableFilterList.addAll(pageConfig.campaignsTableConfig.defaultOpenedFilters);
    }
    if (pageConfig.campaignsTableConfig.selectableFilters.isNotEmpty) {
      pageStore.selectableFilters.clear();
      pageStore.selectableFilters.addAll(pageConfig.campaignsTableConfig.selectableFilters);
    }
    pageStore.setFiltersHorizontalOrientation(pageConfig.campaignsTableConfig.filtersHorizontalOrientation);

    // Table sorting variables init with default values
    pageStore.campaignsSortColumnIndex = pageConfig.campaignsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.campaignsSortColumnName = pageConfig.campaignsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.campaignsSortAsc = pageConfig.campaignsTableConfig.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = ActorCampaignsTablePageActions(navigation, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorCampaignsTablePage.title));
      navigation.setCurrentPageActions(pageActions);
      setFiltersLocalizedLabel(context, pageStore.availableFilterList);
    });

    pageStore.getCampaigns().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        pageStore.setPageMaxCol(4);
        return getActorCampaignsTableMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        pageStore.setPageMaxCol(8);
        return getActorCampaignsTableTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        pageStore.setPageMaxCol(12);
        return getActorCampaignsTableDesktopPage(context, pageStore, pageConfig);
      }
      pageStore.setPageMaxCol(12);
      return getActorCampaignsTableDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
