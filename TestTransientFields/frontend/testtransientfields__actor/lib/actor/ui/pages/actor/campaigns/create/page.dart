//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.campaigns.create;

class ActorCampaignsCreatePageStore extends _ActorCampaignsCreatePageStore with _$ActorCampaignsCreatePageStore {}

abstract class _ActorCampaignsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorCampaignsCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  CampaignStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'description': ErrorMessage(),
    'finishDate': ErrorMessage(),
    'startDate': ErrorMessage(),
    'title': ErrorMessage(),
    'confirmationRequests': ErrorMessage(),
    'futureRequests': ErrorMessage(),
    'message': ErrorMessage(),
    'messages': ErrorMessage(),
  }.asObservable();

  @action
  Future<CampaignStore> getDefaults() async {
    try {
      return await _actorRepository.testTransientFieldsCampaignDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<CampaignStore> validate(CampaignStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsActorCampaignsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate campaigns";
      throw error;
    }
  }

  @observable
  int confirmationRequestsQueryLimit = (10.0 - 2).round();

  // ConfirmationRequests embedded table paging

  @computed
  int get confirmationRequestsTableItemsRangeStart => confirmationRequestsTablePageNumber * confirmationRequestsQueryLimit + 1;

  @computed
  int get confirmationRequestsTableItemsRangeEnd => confirmationRequestsTableItemsRangeStart - 1 + confirmationRequestsTablePagingList.length;

  @observable
  int confirmationRequestsTablePageNumber = 0;

  @computed
  bool get confirmationRequestsTablePreviousEnable => confirmationRequestsTablePageNumber > 0;

  @computed
  bool get confirmationRequestsTableNextEnable =>
      (confirmationRequestsTablePageNumber * confirmationRequestsQueryLimit + confirmationRequestsQueryLimit) < targetStore.confirmationRequests.length;

  @action
  void confirmationRequestsTableNextPage() {
    if (confirmationRequestsTableNextEnable) {
      confirmationRequestsTablePageNumber++;
    }
  }

  @action
  void confirmationRequestsTablePreviousPage() {
    if (confirmationRequestsTablePreviousEnable) {
      confirmationRequestsTablePageNumber--;
    }
  }

  @computed
  List<ConfirmationRequestStore> get confirmationRequestsTablePagingList {
    int subListStart = confirmationRequestsTablePageNumber * confirmationRequestsQueryLimit;
    int subListEnd;
    if (confirmationRequestsTableNextEnable) {
      subListEnd = subListStart + confirmationRequestsQueryLimit;
    } else {
      subListEnd = targetStore.confirmationRequests.length;
    }
    return targetStore.confirmationRequests.sublist(subListStart, subListEnd);
  }

  // ConfirmationRequests range actions

  @observable
  ObservableFuture campaignConfirmationRequestsStoreRangeFuture;

  @observable
  int confirmationRequestsSortColumnIndexRange;

  @observable
  String confirmationRequestsSortColumnNameRange;

  @observable
  bool confirmationRequestsSortAscRange;

  @observable
  List<ConfirmationRequestStore> confirmationRequestsStoreRangeList = ObservableList<ConfirmationRequestStore>();

  @computed
  int get confirmationRequestsTableForRangeItemsRangeStart => nextPageCounterForConfirmationRequestsRange * confirmationRequestsQueryLimit + 1;

  @computed
  int get confirmationRequestsTableForRangeItemsRangeEnd => confirmationRequestsTableForRangeItemsRangeStart - 1 + confirmationRequestsStoreRangeList.length;

  @computed
  bool get nextButtonEnableForConfirmationRequestsRange =>
      confirmationRequestsStoreRangeList.length == confirmationRequestsQueryLimit && !nextPageIsEmptyForConfirmationRequestsRange;

  @observable
  int nextPageCounterForConfirmationRequestsRange = 0;

  @computed
  bool get previousButtonEnableForConfirmationRequestsRange => nextPageCounterForConfirmationRequestsRange > 0;

  @observable
  bool nextPageIsEmptyForConfirmationRequestsRange = false;

  @action
  void confirmationRequestsSetSortRange(CampaignStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    if (confirmationRequestsSortColumnIndexRange != sortColumnIndex) {
      confirmationRequestsSortAscRange = true;
    } else {
      confirmationRequestsSortAscRange = !confirmationRequestsSortAscRange;
    }

    confirmationRequestsSortColumnIndexRange = sortColumnIndex;
    confirmationRequestsSortColumnNameRange = sortColumnName;

    getRangeForConfirmationRequests(ownerStore, filterStoreList: filterStoreList, mask: mask)
        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @action
  Future<List<ConfirmationRequestStore>> getRangeForConfirmationRequests(CampaignStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForConfirmationRequestsRange = 0;
      }

      campaignConfirmationRequestsStoreRangeFuture = ObservableFuture(_actorRepository.testTransientFieldsCampaignRangeOfConfirmationRequestsToCreate(
        ownerStore,
        sortColumn: confirmationRequestsSortColumnNameRange,
        sortAscending: confirmationRequestsSortAscRange,
        queryLimit: queryLimit ?? confirmationRequestsQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? confirmationRequestsStoreRangeList.last : confirmationRequestsStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ConfirmationRequestStore> nextItemsList = await campaignConfirmationRequestsStoreRangeFuture;
      if (nextItemsList.isEmpty && isNext != null) {
        nextPageIsEmptyForConfirmationRequestsRange = true;
        return confirmationRequestsStoreRangeList;
      }

      nextPageIsEmptyForConfirmationRequestsRange = false;
      if (isNext != null) {
        if (isNext) {
          nextPageCounterForConfirmationRequestsRange++;
        } else {
          nextPageCounterForConfirmationRequestsRange--;
        }
      }

      confirmationRequestsStoreRangeList.clear();
      confirmationRequestsStoreRangeList.addAll(nextItemsList);
      return confirmationRequestsStoreRangeList;
    } on ApiException catch (error) {
      errorMessage = "Could not get range of confirmationRequests";
      throw error;
    }
  }

  @observable
  int futureRequestsQueryLimit = (10.0 - 2).round();

  // FutureRequests embedded table paging

  @computed
  int get futureRequestsTableItemsRangeStart => futureRequestsTablePageNumber * futureRequestsQueryLimit + 1;

  @computed
  int get futureRequestsTableItemsRangeEnd => futureRequestsTableItemsRangeStart - 1 + futureRequestsTablePagingList.length;

  @observable
  int futureRequestsTablePageNumber = 0;

  @computed
  bool get futureRequestsTablePreviousEnable => futureRequestsTablePageNumber > 0;

  @computed
  bool get futureRequestsTableNextEnable =>
      (futureRequestsTablePageNumber * futureRequestsQueryLimit + futureRequestsQueryLimit) < targetStore.futureRequests.length;

  @action
  void futureRequestsTableNextPage() {
    if (futureRequestsTableNextEnable) {
      futureRequestsTablePageNumber++;
    }
  }

  @action
  void futureRequestsTablePreviousPage() {
    if (futureRequestsTablePreviousEnable) {
      futureRequestsTablePageNumber--;
    }
  }

  @computed
  List<ConfirmationRequestStore> get futureRequestsTablePagingList {
    int subListStart = futureRequestsTablePageNumber * futureRequestsQueryLimit;
    int subListEnd;
    if (futureRequestsTableNextEnable) {
      subListEnd = subListStart + futureRequestsQueryLimit;
    } else {
      subListEnd = targetStore.futureRequests.length;
    }
    return targetStore.futureRequests.sublist(subListStart, subListEnd);
  }

  // FutureRequests range actions

  @observable
  int messagesQueryLimit = (10.0 - 2).round();

  // Messages embedded table paging

  @computed
  int get messagesTableItemsRangeStart => messagesTablePageNumber * messagesQueryLimit + 1;

  @computed
  int get messagesTableItemsRangeEnd => messagesTableItemsRangeStart - 1 + messagesTablePagingList.length;

  @observable
  int messagesTablePageNumber = 0;

  @computed
  bool get messagesTablePreviousEnable => messagesTablePageNumber > 0;

  @computed
  bool get messagesTableNextEnable => (messagesTablePageNumber * messagesQueryLimit + messagesQueryLimit) < targetStore.messages.length;

  @action
  void messagesTableNextPage() {
    if (messagesTableNextEnable) {
      messagesTablePageNumber++;
    }
  }

  @action
  void messagesTablePreviousPage() {
    if (messagesTablePreviousEnable) {
      messagesTablePageNumber--;
    }
  }

  @computed
  List<MessageStore> get messagesTablePagingList {
    int subListStart = messagesTablePageNumber * messagesQueryLimit;
    int subListEnd;
    if (messagesTableNextEnable) {
      subListEnd = subListStart + messagesQueryLimit;
    } else {
      subListEnd = targetStore.messages.length;
    }
    return targetStore.messages.sublist(subListStart, subListEnd);
  }

  // Messages range actions

  @observable
  int messageQueryLimit = 5; // For judo link setter dialog

  // Message range actions

  // ConfirmationRequests embedded table order

  @observable
  int confirmationRequestsSortColumnIndex;

  @observable
  String confirmationRequestsSortColumnName;

  @observable
  bool confirmationRequestsSortAsc;

  @observable
  Comparator confirmationRequestsSortCompare;

  @action
  void confirmationRequestsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, CampaignStore store) {
    if (confirmationRequestsSortColumnIndex != sortColumnIndex) {
      confirmationRequestsSortAsc = true;
    } else {
      confirmationRequestsSortAsc = !confirmationRequestsSortAsc;
    }
    confirmationRequestsSortColumnIndex = sortColumnIndex;
    confirmationRequestsSortColumnName = sortColumnName;
    confirmationRequestsSortCompare = sortCompare;

    store.confirmationRequests.sort(sortCompare);
  }

  // FutureRequests embedded table order

  @observable
  int futureRequestsSortColumnIndex;

  @observable
  String futureRequestsSortColumnName;

  @observable
  bool futureRequestsSortAsc;

  @observable
  Comparator futureRequestsSortCompare;

  @action
  void futureRequestsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, CampaignStore store) {
    if (futureRequestsSortColumnIndex != sortColumnIndex) {
      futureRequestsSortAsc = true;
    } else {
      futureRequestsSortAsc = !futureRequestsSortAsc;
    }
    futureRequestsSortColumnIndex = sortColumnIndex;
    futureRequestsSortColumnName = sortColumnName;
    futureRequestsSortCompare = sortCompare;

    store.futureRequests.sort(sortCompare);
  }

  // FutureRequests aggregation actions

  @observable
  ObservableFuture campaignFutureRequestsStoreFuture;

  // Message embedded table order

  // Messages embedded table order

  @observable
  int messagesSortColumnIndex;

  @observable
  String messagesSortColumnName;

  @observable
  bool messagesSortAsc;

  @observable
  Comparator messagesSortCompare;

  @action
  void messagesSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, CampaignStore store) {
    if (messagesSortColumnIndex != sortColumnIndex) {
      messagesSortAsc = true;
    } else {
      messagesSortAsc = !messagesSortAsc;
    }
    messagesSortColumnIndex = sortColumnIndex;
    messagesSortColumnName = sortColumnName;
    messagesSortCompare = sortCompare;

    store.messages.sort(sortCompare);
  }
}

class ActorCampaignsCreatePage extends StatefulWidget {
  static const String title = 'Form - Campaign';

  const ActorCampaignsCreatePage({Key key}) : super(key: key);

  @override
  _ActorCampaignsCreatePageState createState() => _ActorCampaignsCreatePageState();
}

class _ActorCampaignsCreatePageState extends State<ActorCampaignsCreatePage> {
  final CampaignStore targetStore = CampaignStore();

  final ActorCampaignsCreatePageStore pageStore = ActorCampaignsCreatePageStore();
  final ActorCampaignsCreateConfig pageConfig = ActorCampaignsCreateConfig();
  ActorCampaignsCreatePageActions pageActions;

  Future<CampaignStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorCampaignsCreatePageState() {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    pageStore.confirmationRequestsSortColumnIndexRange = pageConfig.confirmationRequestsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.confirmationRequestsSortColumnNameRange = pageConfig.confirmationRequestsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.confirmationRequestsSortAscRange = pageConfig.confirmationRequestsTableConfig.sortAsc;

    final navigation = locator<NavigationState>();
    pageActions = ActorCampaignsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorCampaignsCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'startDate': GlobalKey(),
    'finishDate': GlobalKey(),
    'title': GlobalKey(),
    'description': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorCampaignsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorCampaignsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorCampaignsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorCampaignsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<CampaignStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.updateWith(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
