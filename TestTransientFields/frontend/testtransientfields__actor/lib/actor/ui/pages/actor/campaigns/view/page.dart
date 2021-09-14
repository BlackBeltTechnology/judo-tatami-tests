//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.campaigns.view;

class ActorCampaignsViewPageStore extends _ActorCampaignsViewPageStore with _$ActorCampaignsViewPageStore {}

abstract class _ActorCampaignsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();
  LoadingState calculateMessageLoadingState;
  LoadingState submitRequestLoadingState;

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorCampaignsViewPageStore() {
    calculateMessageLoadingState = LoadingState(pageState.setDisabledByLoading);
    submitRequestLoadingState = LoadingState(pageState.setDisabledByLoading);

    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {
    if (targetStore.confirmationRequests != null)
      targetStore.confirmationRequests.sort(
          ActorCampaignsViewPageStoreSortComparator.getConfirmationRequestsSortComparator(confirmationRequestsSortColumnIndex, confirmationRequestsSortAsc));
    if (targetStore.futureRequests != null)
      targetStore.futureRequests
          .sort(ActorCampaignsViewPageStoreSortComparator.getFutureRequestsSortComparator(futureRequestsSortColumnIndex, futureRequestsSortAsc));
    if (targetStore.messages != null)
      targetStore.messages.sort(ActorCampaignsViewPageStoreSortComparator.getMessagesSortComparator(messagesSortColumnIndex, messagesSortAsc));
  }

  @observable
  String errorMessage;

  @observable
  CampaignStore targetStore;

  @action
  Future<void> refreshCampaign(CampaignStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTransientFieldsCampaignGetByIdentifier(
        targetStore,
        // mask: '{startDate,finishDate,title,description,confirmationRequests{effectiveDate,comment},futureRequests{effectiveDate,comment},messages{message,numberOfUsers,effectiveDate,costs},message{message,numberOfUsers,effectiveDate,costs}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTransientFields::Campaign";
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

  @action
  Future<void> deleteCampaign(CampaignStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTransientFieldsCampaignDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete campaigns";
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

  @action
  Future<void> deleteFutureRequestsConfirmationRequest(ConfirmationRequestStore targetStore, CampaignStore ownerStore) async {
    try {
      await _actorRepository.testTransientFieldsConfirmationRequestDelete(targetStore);
      refreshCampaign(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete confirmationRequest";
      throw error;
    }
  }

  @action
  Future<ConfirmationRequestStore> updateFutureRequestsConfirmationRequest(ConfirmationRequestStore targetStore, CampaignStore ownerStore) async {
    try {
      errorMessage = null;
      var result = await _actorRepository.testTransientFieldsConfirmationRequestUpdate(targetStore);
      refreshCampaign(ownerStore);
      return result;
    } on ApiException catch (error) {
      errorMessage = "Could not update confirmationRequest";
      throw error;
    }
  }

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

//OPERATIONS
  @action
  Future<MessageStore> testTransientFieldsCampaignCalculateMessage(ConfirmationRequestStore targetStore, CampaignStore ownerStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsCampaignCalculateMessage(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation calculateMessage";
      throw error;
    }
  }

  @action
  Future<ConfirmationRequestStore> testTransientFieldsCampaignSubmitRequest(MessageStore targetStore, CampaignStore ownerStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsCampaignSubmitRequest(targetStore, ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not call operation submitRequest";
      throw error;
    }
  }
}

class ActorCampaignsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorCampaignsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorCampaignsViewPageState(idParam: idParam);
}

class _ActorCampaignsViewPageState extends State<ActorCampaignsViewPage> {
  final String idParam;
  CampaignStore targetStore;

  final ActorCampaignsViewPageStore pageStore = ActorCampaignsViewPageStore();
  final ActorCampaignsViewConfig pageConfig = ActorCampaignsViewConfig();
  ActorCampaignsViewPageActions pageActions;

  _ActorCampaignsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    /// Aggregate table sorting variables init with default values
    pageStore.confirmationRequestsSortColumnIndex = pageConfig.confirmationRequestsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.confirmationRequestsSortColumnName = pageConfig.confirmationRequestsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.confirmationRequestsSortAsc = pageConfig.confirmationRequestsTableConfig.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    pageStore.futureRequestsSortColumnIndex = pageConfig.futureRequestsTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.futureRequestsSortColumnName = pageConfig.futureRequestsTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.futureRequestsSortAsc = pageConfig.futureRequestsTableConfig.sortAsc; // TODO: JNG-2716
    /// Aggregate table sorting variables init with default values
    pageStore.messagesSortColumnIndex = pageConfig.messagesTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.messagesSortColumnName = pageConfig.messagesTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.messagesSortAsc = pageConfig.messagesTableConfig.sortAsc; // TODO: JNG-2716

    targetStore = CampaignStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorCampaignsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshCampaign(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorCampaignsViewPage.title) + ' - ${targetStore.title}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorCampaignsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorCampaignsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorCampaignsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorCampaignsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
