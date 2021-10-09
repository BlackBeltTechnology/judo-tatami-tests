//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.furnitures.create;

class RoomInfoFurnituresCreatePageStore extends _RoomInfoFurnituresCreatePageStore with _$RoomInfoFurnituresCreatePageStore {}

abstract class _RoomInfoFurnituresCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _RoomInfoFurnituresCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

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
  Future<FurnitureInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testReadOnlyFurnitureInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<FurnitureInfoStore> validate(RoomInfoStore ownerStore, FurnitureInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyRoomInfoFurnituresValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate furnitures";
      throw error;
    }
  }
}

class RoomInfoFurnituresCreatePage extends StatefulWidget {
  static const String title = 'Form - Furniture Info';

  final RoomInfoStore ownerStore;

  const RoomInfoFurnituresCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _RoomInfoFurnituresCreatePageState createState() => _RoomInfoFurnituresCreatePageState(ownerStore: ownerStore);
}

class _RoomInfoFurnituresCreatePageState extends State<RoomInfoFurnituresCreatePage> {
  final FurnitureInfoStore targetStore = FurnitureInfoStore();
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoFurnituresCreatePageStore pageStore = RoomInfoFurnituresCreatePageStore();
  final RoomInfoFurnituresCreateConfig pageConfig = RoomInfoFurnituresCreateConfig();
  RoomInfoFurnituresCreatePageActions pageActions;

  Future<FurnitureInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _RoomInfoFurnituresCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = RoomInfoFurnituresCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoFurnituresCreatePage.title));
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
        return getRoomInfoFurnituresCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoFurnituresCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoFurnituresCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getRoomInfoFurnituresCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<FurnitureInfoStore>(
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
