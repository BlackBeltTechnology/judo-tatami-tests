//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_accounts.update;

class ActorEAccountsUpdatePageStore extends _ActorEAccountsUpdatePageStore with _$ActorEAccountsUpdatePageStore {}

abstract class _ActorEAccountsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _ActorEAccountsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankAccountStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'bankName': ErrorMessage(),
    'credit': ErrorMessage(),
    'deposit': ErrorMessage(),
    'number': ErrorMessage(),
    'withdrawal': ErrorMessage(),
    'bank': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshBankAccount(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankAccountGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::BankAccount";
      throw error;
    }
  }

  @action
  Future<BankAccountStore> validate(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeBankAccountValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOptionalType::BankAccount";
      throw error;
    }
  }
}

class ActorEAccountsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountStore targetStore;

  const ActorEAccountsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorEAccountsUpdatePageState(targetStore: targetStore);
}

class _ActorEAccountsUpdatePageState extends State<ActorEAccountsUpdatePage> {
  final BankAccountStore targetStore;

  final tableService = locator<TableService>();
  final ActorEAccountsUpdatePageStore pageStore = ActorEAccountsUpdatePageStore();
  final ActorEAccountsUpdateConfig pageConfig = ActorEAccountsUpdateConfig();
  ActorEAccountsUpdatePageActions pageActions;

  _ActorEAccountsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = ActorEAccountsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEAccountsUpdatePage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'number': GlobalKey(),
    'deposit': GlobalKey(),
    'withdrawal': GlobalKey(),
    'credit': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorEAccountsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorEAccountsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorEAccountsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getActorEAccountsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
