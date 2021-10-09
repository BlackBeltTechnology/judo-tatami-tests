//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.company.bank_accounts.view;

class CompanyBankAccountsViewPageStore extends _CompanyBankAccountsViewPageStore with _$CompanyBankAccountsViewPageStore {}

abstract class _CompanyBankAccountsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _CompanyBankAccountsViewPageStore() {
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

class CompanyBankAccountsViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountStore targetStore;
  final CompanyStore ownerStore;

  const CompanyBankAccountsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CompanyBankAccountsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _CompanyBankAccountsViewPageState extends State<CompanyBankAccountsViewPage> {
  BankAccountStore targetStore;
  final CompanyStore ownerStore;

  final tableService = locator<TableService>();
  final CompanyBankAccountsViewPageStore pageStore = CompanyBankAccountsViewPageStore();
  final CompanyBankAccountsViewConfig pageConfig = CompanyBankAccountsViewConfig();
  CompanyBankAccountsViewPageActions pageActions;

  _CompanyBankAccountsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = CompanyBankAccountsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBankAccount(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CompanyBankAccountsViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCompanyBankAccountsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCompanyBankAccountsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCompanyBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getCompanyBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
