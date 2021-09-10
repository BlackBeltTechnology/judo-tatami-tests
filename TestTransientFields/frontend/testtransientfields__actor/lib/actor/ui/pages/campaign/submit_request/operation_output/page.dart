//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.submit_request.operation_output;

class CampaignSubmitRequestOperationOutputPageStore extends _CampaignSubmitRequestOperationOutputPageStore
    with _$CampaignSubmitRequestOperationOutputPageStore {}

abstract class _CampaignSubmitRequestOperationOutputPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;

  _CampaignSubmitRequestOperationOutputPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  ConfirmationRequestStore targetStore;

  @observable
  ObservableFuture outputStoreFuture;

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
  Future<void> deleteManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) async {
    try {
      await _actorRepository.testTransientFieldsManagerDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete manager";
      throw error;
    }
  }

  @action
  Future<ManagerStore> updateManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) async {
    try {
      errorMessage = null;
      var result = await _actorRepository.testTransientFieldsManagerUpdate(targetStore);
      return result;
    } on ApiException catch (error) {
      errorMessage = "Could not update manager";
      throw error;
    }
  }

  //OPERATIONS
}

class CampaignSubmitRequestOperationOutputPage extends StatefulWidget {
  static const String title = 'View - Submit Request';

  final ConfirmationRequestStore targetStore;

  const CampaignSubmitRequestOperationOutputPage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CampaignSubmitRequestOperationOutputPageState(targetStore: targetStore);
}

class _CampaignSubmitRequestOperationOutputPageState extends State<CampaignSubmitRequestOperationOutputPage> {
  final ConfirmationRequestStore targetStore;

  final CampaignSubmitRequestOperationOutputPageStore pageStore = CampaignSubmitRequestOperationOutputPageStore();
  final CampaignSubmitRequestOperationOutputConfig pageConfig = CampaignSubmitRequestOperationOutputConfig();
  CampaignSubmitRequestOperationOutputPageActions pageActions;

  _CampaignSubmitRequestOperationOutputPageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    /// Rangeable (link) sorting variables init with default values
    pageStore.managerSortColumnIndexRange = pageConfig.managerTableConfig.sortColumnIndex; // TODO: JNG-2716
    pageStore.managerSortColumnNameRange = pageConfig.managerTableConfig.sortColumnName; // TODO: JNG-2716
    pageStore.managerSortAscRange = pageConfig.managerTableConfig.sortAsc;

    final navigation = locator<NavigationState>();
    pageActions = CampaignSubmitRequestOperationOutputPageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation
          .setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CampaignSubmitRequestOperationOutputPage.title) + ' - ${targetStore.comment}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCampaignSubmitRequestOperationOutputMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCampaignSubmitRequestOperationOutputTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCampaignSubmitRequestOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getCampaignSubmitRequestOperationOutputDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
