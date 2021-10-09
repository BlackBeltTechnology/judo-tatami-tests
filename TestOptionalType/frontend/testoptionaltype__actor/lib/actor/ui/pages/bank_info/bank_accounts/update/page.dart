//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank_info.bank_accounts.update;

class BankInfoBankAccountsUpdatePageStore extends _BankInfoBankAccountsUpdatePageStore with _$BankInfoBankAccountsUpdatePageStore {}

abstract class _BankInfoBankAccountsUpdatePageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState saveEditActionLoadingState;

  _BankInfoBankAccountsUpdatePageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    saveEditActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankAccountInfoStore targetStore;

  @observable
  ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
    'balance': ErrorMessage(),
    'bankName': ErrorMessage(),
    'credit': ErrorMessage(),
    'deposit': ErrorMessage(),
    'number': ErrorMessage(),
    'withdrawal': ErrorMessage(),
    'bank': ErrorMessage(),
  }.asObservable();

  @action
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankAccountInfoGetByIdentifier(targetStore));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::BankAccountInfo";
      throw error;
    }
  }

  @action
  Future<BankAccountInfoStore> validate(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      return await _actorRepository.testOptionalTypeBankAccountInfoValidateForUpdate(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not validate TestOptionalType::BankAccountInfo";
      throw error;
    }
  }
}

class BankInfoBankAccountsUpdatePage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountInfoStore targetStore;

  const BankInfoBankAccountsUpdatePage({Key key, @required this.targetStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankInfoBankAccountsUpdatePageState(targetStore: targetStore);
}

class _BankInfoBankAccountsUpdatePageState extends State<BankInfoBankAccountsUpdatePage> {
  final BankAccountInfoStore targetStore;

  final tableService = locator<TableService>();
  final BankInfoBankAccountsUpdatePageStore pageStore = BankInfoBankAccountsUpdatePageStore();
  final BankInfoBankAccountsUpdateConfig pageConfig = BankInfoBankAccountsUpdateConfig();
  BankInfoBankAccountsUpdatePageActions pageActions;

  _BankInfoBankAccountsUpdatePageState({@required this.targetStore}) {
    pageStore.targetStore = targetStore;

    final navigation = locator<NavigationState>();
    pageActions = BankInfoBankAccountsUpdatePageActions(navigation, targetStore, pageStore, pageConfig);

    pageStore.initSortAggregatedLists();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankInfoBankAccountsUpdatePage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
    });
  }

  var inputWidgetKeyMap = {
    'credit': GlobalKey(),
    'number': GlobalKey(),
    'withdrawal': GlobalKey(),
    'deposit': GlobalKey(),
  };

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBankInfoBankAccountsUpdateMobilePage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBankInfoBankAccountsUpdateTabletPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBankInfoBankAccountsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
      }
      return getBankInfoBankAccountsUpdateDesktopPage(context, targetStore, pageStore, pageConfig, inputWidgetKeyMap);
    });

    return layout;
  }
}
