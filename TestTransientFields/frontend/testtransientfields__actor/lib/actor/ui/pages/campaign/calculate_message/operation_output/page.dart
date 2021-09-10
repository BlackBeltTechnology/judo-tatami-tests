//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.calculate_message.operation_output;

class CampaignCalculateMessageOperationOutputPageStore extends _CampaignCalculateMessageOperationOutputPageStore
    with _$CampaignCalculateMessageOperationOutputPageStore {}

abstract class _CampaignCalculateMessageOperationOutputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;

  _CampaignCalculateMessageOperationOutputPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.allManagers != null)
      targetStore.allManagers
          .sort(CampaignCalculateMessageOperationOutputPageStoreSortComparator.getAllManagersSortComparator(allManagersSortColumnIndex, allManagersSortAsc));
    if (targetStore.assistants != null)
      targetStore.assistants
          .sort(CampaignCalculateMessageOperationOutputPageStoreSortComparator.getAssistantsSortComparator(assistantsSortColumnIndex, assistantsSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  MessageStore targetStore;

  @observable
  ObservableFuture outputStoreFuture;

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

  // AllManagers range actions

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

  // Assistants range actions

  @observable
  ObservableFuture messageAssistantsStoreRangeFuture;

  @observable
  int assistantsSortColumnIndexRange;

  @observable
  String assistantsSortColumnNameRange;

  @observable
  bool assistantsSortAscRange;

  @observable
  List<ManagerStore> assistantsStoreRangeList = ObservableList<ManagerStore>();

  @computed
  int get assistantsTableForRangeItemsRangeStart => nextPageCounterForAssistantsRange * assistantsQueryLimit + 1;

  @computed
  int get assistantsTableForRangeItemsRangeEnd => assistantsTableForRangeItemsRangeStart - 1 + assistantsStoreRangeList.length;

  @computed
  bool get nextButtonEnableForAssistantsRange => assistantsStoreRangeList.length == assistantsQueryLimit && !nextPageIsEmptyForAssistantsRange;

  @observable
  int nextPageCounterForAssistantsRange = 0;

  @computed
  bool get previousButtonEnableForAssistantsRange => nextPageCounterForAssistantsRange > 0;

  @observable
  bool nextPageIsEmptyForAssistantsRange = false;

  @action
  void assistantsSetSortRange(MessageStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (assistantsSortColumnIndexRange != sortColumnIndex) {
      assistantsSortAscRange = true;
    } else {
      assistantsSortAscRange = !assistantsSortAscRange;
    }

    assistantsSortColumnIndexRange = sortColumnIndex;
    assistantsSortColumnNameRange = sortColumnName;

    getRangeForAssistants(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<ManagerStore>> getRangeForAssistants(MessageStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForAssistantsRange = 0;
      }

      messageAssistantsStoreRangeFuture = ObservableFuture(_actorRepository.testTransientFieldsMessageRangeOfAssistantsToUpdate(
        ownerStore,
        sortColumn: assistantsSortColumnNameRange,
        sortAscending: assistantsSortAscRange,
        queryLimit: queryLimit ?? assistantsQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? assistantsStoreRangeList.last : assistantsStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ManagerStore> nextItemsList = await messageAssistantsStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForAssistantsRange = true;
        return assistantsStoreRangeList;
      }

      nextPageIsEmptyForAssistantsRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForAssistantsRange++;
        } else {
          nextPageCounterForAssistantsRange--;
        }
      }

      assistantsStoreRangeList.clear();
      assistantsStoreRangeList.addAll(nextItemsList);
      return assistantsStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of assistants";
      throw error;
    }
  }

  @observable
  int managerQueryLimit = 5; // For judo link setter dialog

  // Manager range actions

  @observable
  ObservableFuture messageManagerStoreRangeFuture;

  @observable
  int managerSortColumnIndexRange;

  @observable
  String managerSortColumnNameRange;

  @observable
  bool managerSortAscRange;

  @observable
  List<ManagerStore> managerStoreRangeList = ObservableList<ManagerStore>();

  @computed
  int get managerTableForRangeItemsRangeStart => nextPageCounterForManagerRange * managerQueryLimit + 1;

  @computed
  int get managerTableForRangeItemsRangeEnd => managerTableForRangeItemsRangeStart - 1 + managerStoreRangeList.length;

  @computed
  bool get nextButtonEnableForManagerRange => managerStoreRangeList.length == managerQueryLimit && !nextPageIsEmptyForManagerRange;

  @observable
  int nextPageCounterForManagerRange = 0;

  @computed
  bool get previousButtonEnableForManagerRange => nextPageCounterForManagerRange > 0;

  @observable
  bool nextPageIsEmptyForManagerRange = false;

  @action
  void managerSetSortRange(MessageStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (managerSortColumnIndexRange != sortColumnIndex) {
      managerSortAscRange = true;
    } else {
      managerSortAscRange = !managerSortAscRange;
    }

    managerSortColumnIndexRange = sortColumnIndex;
    managerSortColumnNameRange = sortColumnName;

    getRangeForManager(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<ManagerStore>> getRangeForManager(MessageStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForManagerRange = 0;
      }

      messageManagerStoreRangeFuture = ObservableFuture(_actorRepository.testTransientFieldsMessageRangeOfManagerToUpdate(
        ownerStore,
        sortColumn: managerSortColumnNameRange,
        sortAscending: managerSortAscRange,
        queryLimit: queryLimit ?? managerQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? managerStoreRangeList.last : managerStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ManagerStore> nextItemsList = await messageManagerStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForManagerRange = true;
        return managerStoreRangeList;
      }

      nextPageIsEmptyForManagerRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForManagerRange++;
        } else {
          nextPageCounterForManagerRange--;
        }
      }

      managerStoreRangeList.clear();
      managerStoreRangeList.addAll(nextItemsList);
      return managerStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of manager";
      throw error;
    }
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

class CampaignCalculateMessageOperationOutputPage extends StatefulWidget {
  static const String title = 'View - Calculate Message';

  final MessageStore targetStore;

  const CampaignCalculateMessageOperationOutputPage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CampaignCalculateMessageOperationOutputPageState(targetStore: targetStore);
}

class _CampaignCalculateMessageOperationOutputPageState extends State<CampaignCalculateMessageOperationOutputPage> {
  final MessageStore targetStore;

  final CampaignCalculateMessageOperationOutputPageStore pageStore = CampaignCalculateMessageOperationOutputPageStore();
  final CampaignCalculateMessageOperationOutputConfig pageConfig = CampaignCalculateMessageOperationOutputConfig();
  CampaignCalculateMessageOperationOutputPageActions pageActions;

  _CampaignCalculateMessageOperationOutputPageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    pageStore.managerSortColumnIndexRange = pageConfig.managerTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.managerSortColumnNameRange = pageConfig.managerTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.managerSortAscRange = pageConfig.managerTableConfig.sortAsc;

    /// Rangeable (link) sorting variables init with default values
    pageStore.assistantsSortColumnIndexRange = pageConfig.assistantsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.assistantsSortColumnNameRange = pageConfig.assistantsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.assistantsSortAscRange = pageConfig.assistantsTableConfig.sortAsc;

    /// Aggregate table sorting variables init with default values
    pageStore.allManagersSortColumnIndex = pageConfig.allManagersTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.allManagersSortColumnName = pageConfig.allManagersTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.allManagersSortAsc = pageConfig.allManagersTableConfig.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    pageStore.assistantsSortColumnIndex = pageConfig.assistantsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.assistantsSortColumnName = pageConfig.assistantsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.assistantsSortAsc = pageConfig.assistantsTableConfig.sortAsc; // TODO: JNG-2716

    final navigation = locator<NavigationState>();
    pageActions = CampaignCalculateMessageOperationOutputPageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CampaignCalculateMessageOperationOutputPage.title) + ' - ${targetStore.message}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCampaignCalculateMessageOperationOutputMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCampaignCalculateMessageOperationOutputTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCampaignCalculateMessageOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getCampaignCalculateMessageOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
