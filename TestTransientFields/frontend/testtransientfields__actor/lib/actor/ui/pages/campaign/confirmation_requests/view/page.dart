//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.confirmation_requests.view;

class CampaignConfirmationRequestsViewPageStore extends _CampaignConfirmationRequestsViewPageStore with _$CampaignConfirmationRequestsViewPageStore {}

abstract class _CampaignConfirmationRequestsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _CampaignConfirmationRequestsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  ConfirmationRequestStore targetStore;

  @action
  Future<void> refreshConfirmationRequest(ConfirmationRequestStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTransientFieldsConfirmationRequestGetByIdentifier(
        targetStore,
        // mask: '{effectiveDate,comment,funding{amount,source_},manager{name,email}}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTransientFields::ConfirmationRequest";
      throw error;
    }
  }

  // Funding embedded table order

  // Manager embedded table order

  // Manager aggregation actions

  @observable
  ObservableFuture confirmationRequestManagerStoreFuture;

  @action
  Future<void> createManager(ConfirmationRequestStore ownerStore, ManagerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTransientFieldsConfirmationRequestManagerCreate(ownerStore, targetStore);
      refreshConfirmationRequest(ownerStore);
    } on ApiException catch (error) {
      errorMessage = "Could not create manager";
      throw error;
    }
  }

  @action
  Future<void> deleteManagerManager(ManagerStore targetStore, ConfirmationRequestStore ownerStore) async {
    try {
      await _actorRepository.testTransientFieldsManagerDelete(targetStore);
      refreshConfirmationRequest(ownerStore);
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
      refreshConfirmationRequest(ownerStore);
      return result;
    } on ApiException catch (error) {
      errorMessage = "Could not update manager";
      throw error;
    }
  }

//OPERATIONS
}

class CampaignConfirmationRequestsViewPage extends StatefulWidget {
  static const String title = 'View';

  final ConfirmationRequestStore targetStore;
  final CampaignStore ownerStore;

  const CampaignConfirmationRequestsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CampaignConfirmationRequestsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _CampaignConfirmationRequestsViewPageState extends State<CampaignConfirmationRequestsViewPage> {
  ConfirmationRequestStore targetStore;
  final CampaignStore ownerStore;

  final CampaignConfirmationRequestsViewPageStore pageStore = CampaignConfirmationRequestsViewPageStore();
  final CampaignConfirmationRequestsViewConfig pageConfig = CampaignConfirmationRequestsViewConfig();
  CampaignConfirmationRequestsViewPageActions pageActions;

  _CampaignConfirmationRequestsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = CampaignConfirmationRequestsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshConfirmationRequest(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CampaignConfirmationRequestsViewPage.title) + ' - ${targetStore.comment}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCampaignConfirmationRequestsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCampaignConfirmationRequestsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCampaignConfirmationRequestsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getCampaignConfirmationRequestsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
