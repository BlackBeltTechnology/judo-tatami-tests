//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.confirmation_request.manager.view;

class ConfirmationRequestManagerViewPageStore extends _ConfirmationRequestManagerViewPageStore with _$ConfirmationRequestManagerViewPageStore {}

abstract class _ConfirmationRequestManagerViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ConfirmationRequestManagerViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  ManagerStore targetStore;

  @action
  Future<void> refreshManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTransientFieldsManagerGetByIdentifier(
        targetStore,
        // mask: '{name,email}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTransientFields::Manager";
      throw error;
    }
  }

  @action
  Future<ManagerStore> updateManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsManagerUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestTransientFields::Manager";
      throw error;
    }
  }

  @action
  Future<void> deleteManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTransientFieldsManagerDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete manager";
      throw error;
    }
  }

//OPERATIONS
}

class ConfirmationRequestManagerViewPage extends StatefulWidget {
  static const String title = 'View';

  final ManagerStore targetStore;
  final ConfirmationRequestStore ownerStore;

  const ConfirmationRequestManagerViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ConfirmationRequestManagerViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ConfirmationRequestManagerViewPageState extends State<ConfirmationRequestManagerViewPage> {
  ManagerStore targetStore;
  final ConfirmationRequestStore ownerStore;

  final ConfirmationRequestManagerViewPageStore pageStore = ConfirmationRequestManagerViewPageStore();
  final ConfirmationRequestManagerViewConfig pageConfig = ConfirmationRequestManagerViewConfig();
  ConfirmationRequestManagerViewPageActions pageActions;

  _ConfirmationRequestManagerViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = ConfirmationRequestManagerViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshManager(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ConfirmationRequestManagerViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getConfirmationRequestManagerViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getConfirmationRequestManagerViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getConfirmationRequestManagerViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getConfirmationRequestManagerViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
