//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.colours.create;

class ActorColoursCreatePageStore extends _ActorColoursCreatePageStore with _$ActorColoursCreatePageStore {}

abstract class _ActorColoursCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorColoursCreatePageStore() {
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
  Future<ColourInfoStore> validate(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyActorColoursValidateForCreate(targetStore);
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
      'TestReadOnlyActorColoursCreateDoorInfo',
      sortColumnIndex: doorInfoSortColumnIndex,
      sortColumnName: doorInfoSortColumnName,
      sortAsc: doorInfoSortAsc,
    );

    store.doorInfo.sort(sortCompare);
  }
}

class ActorColoursCreatePage extends StatefulWidget {
  static const String title = 'Form - Colour Info';

  const ActorColoursCreatePage({Key key}) : super(key: key);

  @override
  _ActorColoursCreatePageState createState() => _ActorColoursCreatePageState();
}

class _ActorColoursCreatePageState extends State<ActorColoursCreatePage> {
  final ColourInfoStore targetStore = ColourInfoStore();

  final tableService = locator<TableService>();
  final ActorColoursCreatePageStore pageStore = ActorColoursCreatePageStore();
  final ActorColoursCreateConfig pageConfig = ActorColoursCreateConfig();
  ActorColoursCreatePageActions pageActions;

  Future<ColourInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorColoursCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorColoursCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorColoursCreatePage.title));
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
        return getActorColoursCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorColoursCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorColoursCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorColoursCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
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
