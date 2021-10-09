//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.back_door.create;

class RoomInfoBackDoorCreatePageStore extends _RoomInfoBackDoorCreatePageStore with _$RoomInfoBackDoorCreatePageStore {}

abstract class _RoomInfoBackDoorCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _RoomInfoBackDoorCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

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
  Future<DoorInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testReadOnlyDoorInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<DoorInfoStore> validate(RoomInfoStore ownerStore, DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyRoomInfoBackDoorValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate backDoor";
      throw error;
    }
  }
}

class RoomInfoBackDoorCreatePage extends StatefulWidget {
  static const String title = 'Form - Door Info';

  final RoomInfoStore ownerStore;

  const RoomInfoBackDoorCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _RoomInfoBackDoorCreatePageState createState() => _RoomInfoBackDoorCreatePageState(ownerStore: ownerStore);
}

class _RoomInfoBackDoorCreatePageState extends State<RoomInfoBackDoorCreatePage> {
  final DoorInfoStore targetStore = DoorInfoStore();
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoBackDoorCreatePageStore pageStore = RoomInfoBackDoorCreatePageStore();
  final RoomInfoBackDoorCreateConfig pageConfig = RoomInfoBackDoorCreateConfig();
  RoomInfoBackDoorCreatePageActions pageActions;

  Future<DoorInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _RoomInfoBackDoorCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = RoomInfoBackDoorCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoBackDoorCreatePage.title));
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
        return getRoomInfoBackDoorCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoBackDoorCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoBackDoorCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getRoomInfoBackDoorCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<DoorInfoStore>(
      future: futureTemplate,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("${snapshot.error}");
        } else if (snapshot.hasData) {
          targetStore.updateWith(snapshot.data);
          return layout;
        }
        return Column(children: [JudoLoadingProgress()]);
      },
    );
  }
}
