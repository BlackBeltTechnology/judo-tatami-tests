//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.confirmation_request.manager.update;

class ConfirmationRequestManagerUpdatePageStore extends _ConfirmationRequestManagerUpdatePageStore with _$ConfirmationRequestManagerUpdatePageStore {}

abstract class _ConfirmationRequestManagerUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ConfirmationRequestManagerUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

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
  Future<void> refreshManager(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTransientFieldsManagerGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTransientFields::Manager";
      throw error;
    }
  }

  @action
  Future<ManagerStore> validate(ManagerStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testTransientFieldsManagerValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestTransientFields::Manager";
      throw error;
    }
  }
}

class ConfirmationRequestManagerUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final ManagerStore targetStore;

  const ConfirmationRequestManagerUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ConfirmationRequestManagerUpdatePageState(targetStore: targetStore);
}

class _ConfirmationRequestManagerUpdatePageState extends State<ConfirmationRequestManagerUpdatePage> {
  final ManagerStore targetStore;

  final ConfirmationRequestManagerUpdatePageStore pageStore = ConfirmationRequestManagerUpdatePageStore();
  final ConfirmationRequestManagerUpdateConfig pageConfig = ConfirmationRequestManagerUpdateConfig();
  ConfirmationRequestManagerUpdatePageActions pageActions;

  _ConfirmationRequestManagerUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ConfirmationRequestManagerUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ConfirmationRequestManagerUpdatePage.title) + ' - ${targetStore.name}');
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
        return getConfirmationRequestManagerUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getConfirmationRequestManagerUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getConfirmationRequestManagerUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getConfirmationRequestManagerUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
