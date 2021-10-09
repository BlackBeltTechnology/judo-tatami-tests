//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.colours.view;

class RoomInfoColoursViewPageStore extends _RoomInfoColoursViewPageStore with _$RoomInfoColoursViewPageStore {}

abstract class _RoomInfoColoursViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _RoomInfoColoursViewPageStore() {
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
  ColourInfoStore targetStore;

  @action
  Future<void> refreshColourInfo(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyColourInfoGetByIdentifier(
        targetStore,
        mask: '{name,red,green,blue}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::ColourInfo";
      throw error;
    }
  }

  @action
  Future<void> updateColourInfo(ColourInfoStore newTargetStore, ColourInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoUpdate(newTargetStore);
      await refreshColourInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::ColourInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteColourInfo(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyColourInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete colours";
      throw error;
    }
  }

  // DoorInfo embedded table order

  @observable
  int doorInfoSortColumnIndex;

  @observable
  String doorInfoSortColumnName;

  @observable
  bool doorInfoSortAsc;

  @observable
  Comparator doorInfoSortCompare;

  @action
  void doorInfoSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, ColourInfoStore store) {
    if (doorInfoSortColumnIndex != sortColumnIndex) {
      doorInfoSortAsc = true;
    } else {
      doorInfoSortAsc = !doorInfoSortAsc;
    }
    doorInfoSortColumnIndex = sortColumnIndex;
    doorInfoSortColumnName = sortColumnName;
    doorInfoSortCompare = sortCompare;

    tableService.storeSorting(
      'TestReadOnlyRoomInfoColoursViewDoorInfo',
      sortColumnIndex: doorInfoSortColumnIndex,
      sortColumnName: doorInfoSortColumnName,
      sortAsc: doorInfoSortAsc,
    );

    store.doorInfo.sort(sortCompare);
  }

//OPERATIONS
}

class RoomInfoColoursViewPage extends StatefulWidget {
  static const String title = 'View';

  final ColourInfoStore targetStore;
  final RoomInfoStore ownerStore;

  const RoomInfoColoursViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoColoursViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _RoomInfoColoursViewPageState extends State<RoomInfoColoursViewPage> {
  ColourInfoStore targetStore;
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoColoursViewPageStore pageStore = RoomInfoColoursViewPageStore();
  final RoomInfoColoursViewConfig pageConfig = RoomInfoColoursViewConfig();
  RoomInfoColoursViewPageActions pageActions;

  _RoomInfoColoursViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = RoomInfoColoursViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshColourInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoColoursViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoColoursViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoColoursViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoColoursViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getRoomInfoColoursViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
