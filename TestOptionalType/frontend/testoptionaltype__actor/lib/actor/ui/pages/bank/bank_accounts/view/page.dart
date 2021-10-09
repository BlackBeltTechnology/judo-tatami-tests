//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank.bank_accounts.view;

class BankBankAccountsViewPageStore extends _BankBankAccountsViewPageStore with _$BankBankAccountsViewPageStore {}

abstract class _BankBankAccountsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _BankBankAccountsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankAccountStore targetStore;

  @action
  Future<void> refreshBankAccount(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankAccountGetByIdentifier(
        targetStore,
        mask: '{number,deposit,withdrawal,credit,bankName}',
      ));

      targetStore.bank = await _actorRepository.testOptionalTypeBankAccountBankGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::BankAccount";
      throw error;
    }
  }

//OPERATIONS
}

class BankBankAccountsViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountStore targetStore;
  final BankStore ownerStore;

  const BankBankAccountsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankBankAccountsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BankBankAccountsViewPageState extends State<BankBankAccountsViewPage> {
  BankAccountStore targetStore;
  final BankStore ownerStore;

  final tableService = locator<TableService>();
  final BankBankAccountsViewPageStore pageStore = BankBankAccountsViewPageStore();
  final BankBankAccountsViewConfig pageConfig = BankBankAccountsViewConfig();
  BankBankAccountsViewPageActions pageActions;

  _BankBankAccountsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = BankBankAccountsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBankAccount(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankBankAccountsViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBankBankAccountsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBankBankAccountsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBankBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBankBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
