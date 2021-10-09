//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.back_door.view;

class RoomInfoBackDoorViewPageStore extends _RoomInfoBackDoorViewPageStore with _$RoomInfoBackDoorViewPageStore {}

abstract class _RoomInfoBackDoorViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _RoomInfoBackDoorViewPageStore() {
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
      errorMessage = "Could not delete backDoor";
      throw error;
    }
  }

//OPERATIONS
}

class RoomInfoBackDoorViewPage extends StatefulWidget {
  static const String title = 'View';

  final DoorInfoStore targetStore;
  final RoomInfoStore ownerStore;

  const RoomInfoBackDoorViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoBackDoorViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _RoomInfoBackDoorViewPageState extends State<RoomInfoBackDoorViewPage> {
  DoorInfoStore targetStore;
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoBackDoorViewPageStore pageStore = RoomInfoBackDoorViewPageStore();
  final RoomInfoBackDoorViewConfig pageConfig = RoomInfoBackDoorViewConfig();
  RoomInfoBackDoorViewPageActions pageActions;

  _RoomInfoBackDoorViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = RoomInfoBackDoorViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshDoorInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoBackDoorViewPage.title) + ' - ${targetStore.sign}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoBackDoorViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoBackDoorViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoBackDoorViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getRoomInfoBackDoorViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
