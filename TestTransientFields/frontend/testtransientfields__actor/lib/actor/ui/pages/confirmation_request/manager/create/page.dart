//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.confirmation_request.manager.create;

class ConfirmationRequestManagerCreatePageStore extends _ConfirmationRequestManagerCreatePageStore with _$ConfirmationRequestManagerCreatePageStore {}

abstract class _ConfirmationRequestManagerCreatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveCreateActionLoadingState;

  _ConfirmationRequestManagerCreatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveCreateActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @observable
  String errorMessage;

  @observable
  ManagerStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'email': ErrorMessage(),
    'name': ErrorMessage(),
  }.asObservable();

  @action
  Future<ManagerStore> getDefaults() async {
    try {
      return await _actorRepository.testTransientFieldsManagerDefault();
    } on ApiException catch (error) {
      errorMessage = "Could not load default values";
      throw error;
    }
  }

  @action
  Future<ManagerStore> validate(ConfirmationRequestStore ownerStore, ManagerStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsConfirmationRequestManagerValidateForCreate(ownerStore, targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate manager";
      throw error;
    }
  }
}

class ConfirmationRequestManagerCreatePage extends StatefulWidget {
  static const String title = 'Form - Manager';

  final ConfirmationRequestStore ownerStore;

  const ConfirmationRequestManagerCreatePage({Key key, @required this.ownerStore}) : super(key: key);

  @override
  _ConfirmationRequestManagerCreatePageState createState() => _ConfirmationRequestManagerCreatePageState(ownerStore: ownerStore);
}

class _ConfirmationRequestManagerCreatePageState extends State<ConfirmationRequestManagerCreatePage> {
  final ManagerStore targetStore = ManagerStore();
  final ConfirmationRequestStore ownerStore;

  final ConfirmationRequestManagerCreatePageStore pageStore = ConfirmationRequestManagerCreatePageStore();
  final ConfirmationRequestManagerCreateConfig pageConfig = ConfirmationRequestManagerCreateConfig();
  ConfirmationRequestManagerCreatePageActions pageActions;

  Future<ManagerStore> futureTemplate;

  @override
  void initState() {
    super.initState();
    futureTemplate = pageStore.getDefaults();
  }

  _ConfirmationRequestManagerCreatePageState({@required this.ownerStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ConfirmationRequestManagerCreatePageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ConfirmationRequestManagerCreatePage.title));
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
    'email': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getConfirmationRequestManagerCreateMobilePage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getConfirmationRequestManagerCreateTabletPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getConfirmationRequestManagerCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getConfirmationRequestManagerCreateDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return FutureBuilder<ManagerStore>(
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
