//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.furnitures.update;

class RoomInfoFurnituresUpdatePageStore extends _RoomInfoFurnituresUpdatePageStore with _$RoomInfoFurnituresUpdatePageStore {}

abstract class _RoomInfoFurnituresUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _RoomInfoFurnituresUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  FurnitureInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'material': ErrorMessage(),
    'name': ErrorMessage(),
    'price': ErrorMessage(),
    'selectMaterial': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshFurnitureInfo(FurnitureInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyFurnitureInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::FurnitureInfo";
      throw error;
    }
  }

  @action
  Future<FurnitureInfoStore> validate(FurnitureInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyFurnitureInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestReadOnly::FurnitureInfo";
      throw error;
    }
  }
}

class RoomInfoFurnituresUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final FurnitureInfoStore targetStore;

  const RoomInfoFurnituresUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoFurnituresUpdatePageState(targetStore: targetStore);
}

class _RoomInfoFurnituresUpdatePageState extends State<RoomInfoFurnituresUpdatePage> {
  final FurnitureInfoStore targetStore;

  final tableService = locator<TableService>();
  final RoomInfoFurnituresUpdatePageStore pageStore = RoomInfoFurnituresUpdatePageStore();
  final RoomInfoFurnituresUpdateConfig pageConfig = RoomInfoFurnituresUpdateConfig();
  RoomInfoFurnituresUpdatePageActions pageActions;

  _RoomInfoFurnituresUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = RoomInfoFurnituresUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoFurnituresUpdatePage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
    'price': GlobalKey(),
    'material': GlobalKey(),
    'selectMaterial': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoFurnituresUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoFurnituresUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoFurnituresUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getRoomInfoFurnituresUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
