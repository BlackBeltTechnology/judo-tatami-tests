//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.calculate_message.operation_input;

class CampaignCalculateMessageOperationInputPageStore extends _CampaignCalculateMessageOperationInputPageStore
    with _$CampaignCalculateMessageOperationInputPageStore {}

abstract class _CampaignCalculateMessageOperationInputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();
  LoadingState saveLoadingState;

  _CampaignCalculateMessageOperationInputPageStore() {
    saveLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  Function operationCall;

  @observable
  String errorMessage;

  @observable
  ConfirmationRequestStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'comment': ErrorMessage(),
    'effectiveDate': ErrorMessage(),
    'funding': ErrorMessage(),
    'manager': ErrorMessage(),
  }.asObservable();

  @action
  Future<ConfirmationRequestStore> getDefaults() async {
    try {
      return await _actorRepository.testTransientFieldsConfirmationRequestDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @observable
  int fundingQueryLimit = 5; // For judo link setter dialog

  // Funding range actions

  @observable
  int managerQueryLimit = 5; // For judo link setter dialog

  // Manager range actions

  @observable
  ObservableFuture confirmationRequestManagerStoreRangeFuture;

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
  void managerSetSortRange(ConfirmationRequestStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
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
  Future<List<ManagerStore>> getRangeForManager(ConfirmationRequestStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
    try {
      errorMessage = null;

      if (isNext == null) {
        nextPageCounterForManagerRange = 0;
      }

      confirmationRequestManagerStoreRangeFuture = ObservableFuture(_actorRepository.testTransientFieldsConfirmationRequestRangeOfManagerToCreate(
        ownerStore,
        sortColumn: managerSortColumnNameRange,
        sortAscending: managerSortAscRange,
        queryLimit: queryLimit ?? managerQueryLimit,
        filterStoreList: filterStoreList,
        mask: mask,
        lastItem: isNext != null ? (isNext ? managerStoreRangeList.last : managerStoreRangeList.first) : null,
        reverse: isNext != null ? !isNext : null,
      ));

      List<ManagerStore> nextItemsList = await confirmationRequestManagerStoreRangeFuture;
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

  // Funding embedded table order

  // Funding input page transient actions

  @action
  Future<void> createFunding(ConfirmationRequestStore ownerStore, FundingStore targetStore) async {
    try {
      errorMessage = null;
      ownerStore.funding = targetStore;
    } on ApiException catch (error) {
      errorMessage = "Could not create funding";
      throw error;
    }
  }

  @action
  Future<void> deleteFundingFunding(FundingStore targetStore, ConfirmationRequestStore ownerStore) async {
    try {
      errorMessage = null;
      ownerStore.funding = null;
    } on ApiException catch (error) {
      errorMessage = "Could not delete funding";
      throw error;
    }
  }

  @action
  Future<FundingStore> updateFundingFunding(FundingStore targetStore, ConfirmationRequestStore ownerStore) async {
    try {
      errorMessage = null;
      return targetStore;
    } on ApiException catch (error) {
      errorMessage = "Could not update funding";
      throw error;
    }
  }

  // Manager embedded table order

  // Manager stored aggregation in-memory actions

  @observable
  ObservableFuture confirmationRequestManagerStoreFuture;

  @action
  Future<void> setManager(ConfirmationRequestStore ownerStore, ManagerStore selectedStore) async {
    try {
      errorMessage = null;
      ownerStore.manager = selectedStore;
    } on ApiException catch (error) {
      errorMessage = "Could not set manager";
      throw error;
    }
  }

  @action
  Future<void> unsetManager(ConfirmationRequestStore ownerStore) async {
    try {
      errorMessage = null;
      ownerStore.manager = null;
    } on ApiException catch (error) {
      errorMessage = "Could not unset manager";
      throw error;
    }
  }
}

class CampaignCalculateMessageOperationInputPage extends StatefulWidget {
  static const String title = 'Form - Calculate Message';

  final Function operationCall;

  const CampaignCalculateMessageOperationInputPage({Key key, @required this.operationCall}) : super(key: key);

  @override
  _CampaignCalculateMessageOperationInputPageState createState() => _CampaignCalculateMessageOperationInputPageState(operationCall: operationCall);
}

class _CampaignCalculateMessageOperationInputPageState extends State<CampaignCalculateMessageOperationInputPage> {
  final ConfirmationRequestStore targetStore = ConfirmationRequestStore();

  final CampaignCalculateMessageOperationInputPageStore pageStore = CampaignCalculateMessageOperationInputPageStore();
  final CampaignCalculateMessageOperationInputConfig pageConfig = CampaignCalculateMessageOperationInputConfig();
  CampaignCalculateMessageOperationInputPageActions pageActions;

  final Function operationCall;

  Future<ConfirmationRequestStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _CampaignCalculateMessageOperationInputPageState({@required this.operationCall}) {
    pageStore.targetStore = targetStore;
    pageStore.operationCall = operationCall;

    /// Rangeable (link) sorting variables init with default values
    pageStore.managerSortColumnIndexRange = pageConfig.managerTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.managerSortColumnNameRange = pageConfig.managerTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.managerSortAscRange = pageConfig.managerTableConfig.sortAsc;

    final navigation = locator<NavigationState>();
    pageActions = CampaignCalculateMessageOperationInputPageActions(navigation, targetStore, pageStore, pageConfig);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CampaignCalculateMessageOperationInputPage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'effectiveDate': GlobalKey(),
    'comment': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCampaignCalculateMessageOperationInputMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCampaignCalculateMessageOperationInputTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCampaignCalculateMessageOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getCampaignCalculateMessageOperationInputDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<ConfirmationRequestStore>(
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
