//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.furnitures.view;

class RoomInfoFurnituresViewPageStore extends _RoomInfoFurnituresViewPageStore with _$RoomInfoFurnituresViewPageStore {}

abstract class _RoomInfoFurnituresViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _RoomInfoFurnituresViewPageStore() {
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
  FurnitureInfoStore targetStore;

  @action
  Future<void> refreshFurnitureInfo(FurnitureInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyFurnitureInfoGetByIdentifier(
        targetStore,
        mask: '{name,price,material,selectMaterial}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::FurnitureInfo";
      throw error;
    }
  }

  @action
  Future<void> updateFurnitureInfo(FurnitureInfoStore newTargetStore, FurnitureInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyFurnitureInfoUpdate(newTargetStore);
      await refreshFurnitureInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestReadOnly::FurnitureInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteFurnitureInfo(FurnitureInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testReadOnlyFurnitureInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete furnitures";
      throw error;
    }
  }

//OPERATIONS
}

class RoomInfoFurnituresViewPage extends StatefulWidget {
  static const String title = 'View';

  final FurnitureInfoStore targetStore;
  final RoomInfoStore ownerStore;

  const RoomInfoFurnituresViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoFurnituresViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _RoomInfoFurnituresViewPageState extends State<RoomInfoFurnituresViewPage> {
  FurnitureInfoStore targetStore;
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoFurnituresViewPageStore pageStore = RoomInfoFurnituresViewPageStore();
  final RoomInfoFurnituresViewConfig pageConfig = RoomInfoFurnituresViewConfig();
  RoomInfoFurnituresViewPageActions pageActions;

  _RoomInfoFurnituresViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = RoomInfoFurnituresViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshFurnitureInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoFurnituresViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoFurnituresViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoFurnituresViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoFurnituresViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getRoomInfoFurnituresViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
