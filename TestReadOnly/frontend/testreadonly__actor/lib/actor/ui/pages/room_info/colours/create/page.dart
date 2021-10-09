//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.room_info.colours.create;

class RoomInfoColoursCreatePageStore extends _RoomInfoColoursCreatePageStore with _$RoomInfoColoursCreatePageStore {}

abstract class _RoomInfoColoursCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _RoomInfoColoursCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  ColourInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'blue': ErrorMessage(),
    'green': ErrorMessage(),
    'name': ErrorMessage(),
    'red': ErrorMessage(),
    'doorInfo': ErrorMessage(),
  }.asObservable();

  @action
  Future<ColourInfoStore> getDefaults() async {
    try {
      return await _actorRepository.testReadOnlyColourInfoDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<ColourInfoStore> validate(RoomInfoStore ownerStore, ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyRoomInfoColoursValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate colours";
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
      'TestReadOnlyRoomInfoColoursCreateDoorInfo',
      sortColumnIndex: doorInfoSortColumnIndex,
      sortColumnName: doorInfoSortColumnName,
      sortAsc: doorInfoSortAsc,
    );

    store.doorInfo.sort(sortCompare);
  }
}

class RoomInfoColoursCreatePage extends StatefulWidget {
  static const String title = 'Form - Colour Info';

  final RoomInfoStore ownerStore;

  const RoomInfoColoursCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _RoomInfoColoursCreatePageState createState() => _RoomInfoColoursCreatePageState(ownerStore: ownerStore);
}

class _RoomInfoColoursCreatePageState extends State<RoomInfoColoursCreatePage> {
  final ColourInfoStore targetStore = ColourInfoStore();
  final RoomInfoStore ownerStore;

  final tableService = locator<TableService>();
  final RoomInfoColoursCreatePageStore pageStore = RoomInfoColoursCreatePageStore();
  final RoomInfoColoursCreateConfig pageConfig = RoomInfoColoursCreateConfig();
  RoomInfoColoursCreatePageActions pageActions;

  Future<ColourInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _RoomInfoColoursCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = RoomInfoColoursCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, RoomInfoColoursCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
    'red': GlobalKey(),
    'green': GlobalKey(),
    'blue': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getRoomInfoColoursCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getRoomInfoColoursCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getRoomInfoColoursCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getRoomInfoColoursCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<ColourInfoStore>(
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
