//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_banks.update;

class ActorEBanksUpdatePageStore extends _ActorEBanksUpdatePageStore with _$ActorEBanksUpdatePageStore {}

abstract class _ActorEBanksUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorEBanksUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'address': ErrorMessage(),
    'name': ErrorMessage(),
    'bankAccounts': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshBank(BankStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::Bank";
      throw error;
    }
  }

  @action
  Future<BankStore> validate(BankStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeBankValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOptionalType::Bank";
      throw error;
    }
  }
}

class ActorEBanksUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final BankStore targetStore;

  const ActorEBanksUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorEBanksUpdatePageState(targetStore: targetStore);
}

class _ActorEBanksUpdatePageState extends State<ActorEBanksUpdatePage> {
  final BankStore targetStore;

  final tableService = locator<TableService>();
  final ActorEBanksUpdatePageStore pageStore = ActorEBanksUpdatePageStore();
  final ActorEBanksUpdateConfig pageConfig = ActorEBanksUpdateConfig();
  ActorEBanksUpdatePageActions pageActions;

  _ActorEBanksUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorEBanksUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEBanksUpdatePage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'name': GlobalKey(),
    'address': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorEBanksUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorEBanksUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorEBanksUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorEBanksUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
