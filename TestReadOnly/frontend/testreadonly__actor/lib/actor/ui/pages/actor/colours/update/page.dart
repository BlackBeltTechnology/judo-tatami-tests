//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.colours.update;

class ActorColoursUpdatePageStore extends _ActorColoursUpdatePageStore with _$ActorColoursUpdatePageStore {}

abstract class _ActorColoursUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorColoursUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshColourInfo(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testReadOnlyColourInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestReadOnly::ColourInfo";
      throw error;
    }
  }

  @action
  Future<ColourInfoStore> validate(ColourInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyColourInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestReadOnly::ColourInfo";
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
      'TestReadOnlyActorColoursEditDoorInfo',
      sortColumnIndex: doorInfoSortColumnIndex,
      sortColumnName: doorInfoSortColumnName,
      sortAsc: doorInfoSortAsc,
    );

    store.doorInfo.sort(sortCompare);
  }
}

class ActorColoursUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final ColourInfoStore targetStore;

  const ActorColoursUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorColoursUpdatePageState(targetStore: targetStore);
}

class _ActorColoursUpdatePageState extends State<ActorColoursUpdatePage> {
  final ColourInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorColoursUpdatePageStore pageStore = ActorColoursUpdatePageStore();
  final ActorColoursUpdateConfig pageConfig = ActorColoursUpdateConfig();
  ActorColoursUpdatePageActions pageActions;

  _ActorColoursUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorColoursUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorColoursUpdatePage.title) + ' - ${targetStore.name}');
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
        return getActorColoursUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorColoursUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorColoursUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorColoursUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
