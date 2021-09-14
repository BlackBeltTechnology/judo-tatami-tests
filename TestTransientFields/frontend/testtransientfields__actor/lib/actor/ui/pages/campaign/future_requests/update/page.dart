//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.future_requests.update;

class CampaignFutureRequestsUpdatePageStore extends _CampaignFutureRequestsUpdatePageStore with _$CampaignFutureRequestsUpdatePageStore {}

abstract class _CampaignFutureRequestsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _CampaignFutureRequestsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshConfirmationRequest(ConfirmationRequestStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTransientFieldsConfirmationRequestGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTransientFields::ConfirmationRequest";
      throw error;
    }
  }

  @action
  Future<ConfirmationRequestStore> validate(ConfirmationRequestStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsConfirmationRequestValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestTransientFields::ConfirmationRequest";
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

      confirmationRequestManagerStoreRangeFuture = ObservableFuture(_actorRepository.testTransientFieldsConfirmationRequestRangeOfManagerToUpdate(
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

  // Manager embedded table order

  // Manager aggregation actions

  @observable
  ObservableFuture confirmationRequestManagerStoreFuture;

  @action
  Future<void> setManager(ConfirmationRequestStore ownerStore, ManagerStore selectedStore) async {
    try {
      ownerStore.manager = selectedStore;
    } on ApiException catch (error) {
      errorMessage = "Could not set manager";
      throw error;
    }
  }

  @action
  Future<void> unsetManager(ConfirmationRequestStore ownerStore) async {
    try {
      ownerStore.manager = null;
    } on ApiException catch (error) {
      errorMessage = "Could not unset manager";
      throw error;
    }
  }
}

class CampaignFutureRequestsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final ConfirmationRequestStore targetStore;

  const CampaignFutureRequestsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CampaignFutureRequestsUpdatePageState(targetStore: targetStore);
}

class _CampaignFutureRequestsUpdatePageState extends State<CampaignFutureRequestsUpdatePage> {
  final ConfirmationRequestStore targetStore;

  final CampaignFutureRequestsUpdatePageStore pageStore = CampaignFutureRequestsUpdatePageStore();
  final CampaignFutureRequestsUpdateConfig pageConfig = CampaignFutureRequestsUpdateConfig();
  CampaignFutureRequestsUpdatePageActions pageActions;

  _CampaignFutureRequestsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    pageStore.managerSortColumnIndexRange = pageConfig.managerTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.managerSortColumnNameRange = pageConfig.managerTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.managerSortAscRange = pageConfig.managerTableConfig.sortAsc;

    final navigation = locator<NavigationState>();
    pageActions = CampaignFutureRequestsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CampaignFutureRequestsUpdatePage.title) + ' - ${targetStore.comment}');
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
        return getCampaignFutureRequestsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCampaignFutureRequestsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCampaignFutureRequestsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getCampaignFutureRequestsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
