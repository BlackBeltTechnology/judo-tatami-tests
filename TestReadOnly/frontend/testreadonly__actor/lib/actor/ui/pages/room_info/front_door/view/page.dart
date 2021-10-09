//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.front_door.view;

class RoomInfoFrontDoorViewPageStore extends _RoomInfoFrontDoorViewPageStore with _$RoomInfoFrontDoorViewPageStore {}

abstract class _RoomInfoFrontDoorViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState editActionLoadingState;

  _RoomInfoFrontDoorViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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

//OPERATIONS
}

class RoomInfoFrontDoorViewPage extends StatefulWidget {
  static const String title = 'View';

  final DoorInfoStore targetStore;
  final RoomInfoStore ownerStore;

  const RoomInfoFrontDoorViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoFrontDoorViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _RoomInfoFrontDoorViewPageState extends State<RoomInfoFrontDoorViewPage> {
  DoorInfoStore targetStore;
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoFrontDoorViewPageStore pageStore = RoomInfoFrontDoorViewPageStore();
  final RoomInfoFrontDoorViewConfig pageConfig = RoomInfoFrontDoorViewConfig();
  RoomInfoFrontDoorViewPageActions pageActions;

  _RoomInfoFrontDoorViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = RoomInfoFrontDoorViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshDoorInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoFrontDoorViewPage.title) + ' - ${targetStore.sign}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoFrontDoorViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoFrontDoorViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoFrontDoorViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getRoomInfoFrontDoorViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
