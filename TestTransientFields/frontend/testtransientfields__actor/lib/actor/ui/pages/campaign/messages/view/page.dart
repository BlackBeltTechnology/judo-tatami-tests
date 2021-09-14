//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.messages.view;

class CampaignMessagesViewPageStore extends _CampaignMessagesViewPageStore with _$CampaignMessagesViewPageStore {}

abstract class _CampaignMessagesViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _CampaignMessagesViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.allManagers != null)
      targetStore.allManagers.sort(CampaignMessagesViewPageStoreSortComparator.getAllManagersSortComparator(allManagersSortColumnIndex, allManagersSortAsc));
    if (targetStore.assistants != null)
      targetStore.assistants.sort(CampaignMessagesViewPageStoreSortComparator.getAssistantsSortComparator(assistantsSortColumnIndex, assistantsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  MessageStore targetStore;

  @observable
  int allManagersQueryLimit = (10.0 - 2).round();

  // AllManagers embedded table paging

  @computed
  int get allManagersTableItemsRangeStart => allManagersTablePageNumber * allManagersQueryLimit + 1;

  @computed
  int get allManagersTableItemsRangeEnd => allManagersTableItemsRangeStart - 1 + allManagersTablePagingList.length;

  @observable
  int allManagersTablePageNumber = 0;

  @computed
  bool get allManagersTablePreviousEnable => allManagersTablePageNumber > 0;

  @computed
  bool get allManagersTableNextEnable => (allManagersTablePageNumber * allManagersQueryLimit + allManagersQueryLimit) < targetStore.allManagers.length;

  @action
  void allManagersTableNextPage() {
    if (allManagersTableNextEnable) {
      allManagersTablePageNumber++;
    }
  }

  @action
  void allManagersTablePreviousPage() {
    if (allManagersTablePreviousEnable) {
      allManagersTablePageNumber--;
    }
  }

  @computed
  List<ManagerStore> get allManagersTablePagingList {
    int subListStart = allManagersTablePageNumber * allManagersQueryLimit;
    int subListEnd;
    if (allManagersTableNextEnable) {
      subListEnd = subListStart + allManagersQueryLimit;
    } else {
      subListEnd = targetStore.allManagers.length;
    }
    return targetStore.allManagers.sublist(subListStart, subListEnd);
  }

  @observable
  int assistantsQueryLimit = (10.0 - 2).round();

  // Assistants embedded table paging

  @computed
  int get assistantsTableItemsRangeStart => assistantsTablePageNumber * assistantsQueryLimit + 1;

  @computed
  int get assistantsTableItemsRangeEnd => assistantsTableItemsRangeStart - 1 + assistantsTablePagingList.length;

  @observable
  int assistantsTablePageNumber = 0;

  @computed
  bool get assistantsTablePreviousEnable => assistantsTablePageNumber > 0;

  @computed
  bool get assistantsTableNextEnable => (assistantsTablePageNumber * assistantsQueryLimit + assistantsQueryLimit) < targetStore.assistants.length;

  @action
  void assistantsTableNextPage() {
    if (assistantsTableNextEnable) {
      assistantsTablePageNumber++;
    }
  }

  @action
  void assistantsTablePreviousPage() {
    if (assistantsTablePreviousEnable) {
      assistantsTablePageNumber--;
    }
  }

  @computed
  List<ManagerStore> get assistantsTablePagingList {
    int subListStart = assistantsTablePageNumber * assistantsQueryLimit;
    int subListEnd;
    if (assistantsTableNextEnable) {
      subListEnd = subListStart + assistantsQueryLimit;
    } else {
      subListEnd = targetStore.assistants.length;
    }
    return targetStore.assistants.sublist(subListStart, subListEnd);
  }

  // AllManagers embedded table order

  @observable
  int allManagersSortColumnIndex;

  @observable
  String allManagersSortColumnName;

  @observable
  bool allManagersSortAsc;

  @observable
  Comparator allManagersSortCompare;

  @action
  void allManagersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, MessageStore store) {
    if (allManagersSortColumnIndex != sortColumnIndex) {
      allManagersSortAsc = true;
    } else {
      allManagersSortAsc = !allManagersSortAsc;
    }
    allManagersSortColumnIndex = sortColumnIndex;
    allManagersSortColumnName = sortColumnName;
    allManagersSortCompare = sortCompare;

    store.allManagers.sort(sortCompare);
  }

  // AllManagers aggregation actions

  @observable
  ObservableFuture messageAllManagersStoreFuture;

  @action
  Future<void> deleteAllManagersManager(ManagerStore targetStore, MessageStore ownerStore) async {
    try {
      await _actorRepository.testTransientFieldsManagerDelete(targetStore);
      refreshMessage(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete manager";
      throw error;
    }
  }

  @action
  Future<ManagerStore> updateAllManagersManager(ManagerStore targetStore, MessageStore ownerStore) async {
    try {
      errorMessage = null;
      var result = await _actorRepository.testTransientFieldsManagerUpdate(targetStore);
      refreshMessage(ownerStore);
      return result;
    } on ApiException catch (error) {
      errorMessage = "Could not update manager";
      throw error;
    }
  }

  // Assistants embedded table order

  @observable
  int assistantsSortColumnIndex;

  @observable
  String assistantsSortColumnName;

  @observable
  bool assistantsSortAsc;

  @observable
  Comparator assistantsSortCompare;

  @action
  void assistantsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, MessageStore store) {
    if (assistantsSortColumnIndex != sortColumnIndex) {
      assistantsSortAsc = true;
    } else {
      assistantsSortAsc = !assistantsSortAsc;
    }
    assistantsSortColumnIndex = sortColumnIndex;
    assistantsSortColumnName = sortColumnName;
    assistantsSortCompare = sortCompare;

    store.assistants.sort(sortCompare);
  }

  // Manager embedded table order

//OPERATIONS
}

class CampaignMessagesViewPage extends StatefulWidget {
  static const String title = 'View';

  final MessageStore targetStore;
  final CampaignStore ownerStore;

  const CampaignMessagesViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CampaignMessagesViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _CampaignMessagesViewPageState extends State<CampaignMessagesViewPage> {
  MessageStore targetStore;
  final CampaignStore ownerStore;

  final CampaignMessagesViewPageStore pageStore = CampaignMessagesViewPageStore();
  final CampaignMessagesViewConfig pageConfig = CampaignMessagesViewConfig();
  CampaignMessagesViewPageActions pageActions;

  _CampaignMessagesViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    pageStore.allManagersSortColumnIndex = pageConfig.allManagersTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.allManagersSortColumnName = pageConfig.allManagersTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.allManagersSortAsc = pageConfig.allManagersTableConfig.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    pageStore.assistantsSortColumnIndex = pageConfig.assistantsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.assistantsSortColumnName = pageConfig.assistantsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.assistantsSortAsc = pageConfig.assistantsTableConfig.sortAsc; // TODO: JNG-2716
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCampaignMessagesViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCampaignMessagesViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCampaignMessagesViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getCampaignMessagesViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
