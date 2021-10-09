//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.back_door.update;

class RoomInfoBackDoorUpdatePageStore extends _RoomInfoBackDoorUpdatePageStore with _$RoomInfoBackDoorUpdatePageStore {}

abstract class _RoomInfoBackDoorUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _RoomInfoBackDoorUpdatePageStore() {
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

class RoomInfoBackDoorUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final DoorInfoStore targetStore;

  const RoomInfoBackDoorUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RoomInfoBackDoorUpdatePageState(targetStore: targetStore);
}

class _RoomInfoBackDoorUpdatePageState extends State<RoomInfoBackDoorUpdatePage> {
  final DoorInfoStore targetStore;

  final tableService = locator<TableService>();
  final RoomInfoBackDoorUpdatePageStore pageStore = RoomInfoBackDoorUpdatePageStore();
  final RoomInfoBackDoorUpdateConfig pageConfig = RoomInfoBackDoorUpdateConfig();
  RoomInfoBackDoorUpdatePageActions pageActions;

  _RoomInfoBackDoorUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = RoomInfoBackDoorUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoBackDoorUpdatePage.title) + ' - ${targetStore.sign}');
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
        return getRoomInfoBackDoorUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoBackDoorUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoBackDoorUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getRoomInfoBackDoorUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
