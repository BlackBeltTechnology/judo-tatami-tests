//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.doors.view;

class ActorDoorsViewPageStore extends _ActorDoorsViewPageStore with _$ActorDoorsViewPageStore {}

abstract class _ActorDoorsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorDoorsViewPageStore() {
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
  DoorInfoStore targetStore;

  @action
  Future<void> refreshDoorInfo(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyDoorInfoGetByIdentifier(
        targetStore,
        mask: '{material,selectMaterial,sign}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::DoorInfo";
      throw error;
    }
  }

  @action
  Future<void> updateDoorInfo(DoorInfoStore newTargetStore, DoorInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyDoorInfoUpdate(newTargetStore);
      await refreshDoorInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::DoorInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteDoorInfo(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyDoorInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete doors";
      throw error;
    }
  }

//OPERATIONS
}

class ActorDoorsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorDoorsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorDoorsViewPageState(idParam: idParam);
}

class _ActorDoorsViewPageState extends State<ActorDoorsViewPage> {
  final String idParam;
  DoorInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorDoorsViewPageStore pageStore = ActorDoorsViewPageStore();
  final ActorDoorsViewConfig pageConfig = ActorDoorsViewConfig();
  ActorDoorsViewPageActions pageActions;

  _ActorDoorsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = DoorInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorDoorsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshDoorInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorDoorsViewPage.title) + ' - ${targetStore.sign}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorDoorsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorDoorsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorDoorsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorDoorsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
