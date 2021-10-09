//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.front_door.update;

class RoomInfoFrontDoorUpdatePageStore extends _RoomInfoFrontDoorUpdatePageStore with _$RoomInfoFrontDoorUpdatePageStore {}

abstract class _RoomInfoFrontDoorUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _RoomInfoFrontDoorUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  DoorInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'material': ErrorMessage(),
    'selectMaterial': ErrorMessage(),
    'sign': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshDoorInfo(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyDoorInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::DoorInfo";
      throw error;
    }
  }

  @action
  Future<DoorInfoStore> validate(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyDoorInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestReadOnly::DoorInfo";
      throw error;
    }
  }
}

class RoomInfoFrontDoorUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final DoorInfoStore targetStore;

  const RoomInfoFrontDoorUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoFrontDoorUpdatePageState(targetStore: targetStore);
}

class _RoomInfoFrontDoorUpdatePageState extends State<RoomInfoFrontDoorUpdatePage> {
  final DoorInfoStore targetStore;

  final tableService = locator<TableService>();
  final RoomInfoFrontDoorUpdatePageStore pageStore = RoomInfoFrontDoorUpdatePageStore();
  final RoomInfoFrontDoorUpdateConfig pageConfig = RoomInfoFrontDoorUpdateConfig();
  RoomInfoFrontDoorUpdatePageActions pageActions;

  _RoomInfoFrontDoorUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = RoomInfoFrontDoorUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoFrontDoorUpdatePage.title) + ' - ${targetStore.sign}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'material': GlobalKey(),
    'sign': GlobalKey(),
    'selectMaterial': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoFrontDoorUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoFrontDoorUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoFrontDoorUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getRoomInfoFrontDoorUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
