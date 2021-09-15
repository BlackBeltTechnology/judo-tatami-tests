//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.actor.managers.view;

class ActorManagersViewPageStore extends _ActorManagersViewPageStore with _$ActorManagersViewPageStore {}

abstract class _ActorManagersViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;

  _ActorManagersViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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
  Future<void> deleteManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testTransientFieldsManagerDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete managers";
      throw error;
    }
  }

//OPERATIONS
}

class ActorManagersViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorManagersViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorManagersViewPageState(idParam: idParam);
}

class _ActorManagersViewPageState extends State<ActorManagersViewPage> {
  final String idParam;
  ManagerStore targetStore;

  final ActorManagersViewPageStore pageStore = ActorManagersViewPageStore();
  final ActorManagersViewConfig pageConfig = ActorManagersViewConfig();
  ActorManagersViewPageActions pageActions;

  _ActorManagersViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = ManagerStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorManagersViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshManager(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorManagersViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorManagersViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorManagersViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorManagersViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorManagersViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
