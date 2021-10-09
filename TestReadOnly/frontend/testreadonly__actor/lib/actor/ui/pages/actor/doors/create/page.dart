//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.doors.create;

class ActorDoorsCreatePageStore extends _ActorDoorsCreatePageStore with _$ActorDoorsCreatePageStore {}

abstract class _ActorDoorsCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ActorDoorsCreatePageStore() {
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
  Future<DoorInfoStore> validate(DoorInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testReadOnlyActorDoorsValidateForCreate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate doors";
      throw error;
    }
  }
}

class ActorDoorsCreatePage extends StatefulWidget {
  static const String title = 'Form - Door Info';

  const ActorDoorsCreatePage({Key key}) : super(key: key);

  @override
  _ActorDoorsCreatePageState createState() => _ActorDoorsCreatePageState();
}

class _ActorDoorsCreatePageState extends State<ActorDoorsCreatePage> {
  final DoorInfoStore targetStore = DoorInfoStore();

  final tableService = locator<TableService>();
  final ActorDoorsCreatePageStore pageStore = ActorDoorsCreatePageStore();
  final ActorDoorsCreateConfig pageConfig = ActorDoorsCreateConfig();
  ActorDoorsCreatePageActions pageActions;

  Future<DoorInfoStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ActorDoorsCreatePageState() {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorDoorsCreatePageActions(navigation, targetStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorDoorsCreatePage.title));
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
        return getActorDoorsCreateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorDoorsCreateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorDoorsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorDoorsCreateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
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
