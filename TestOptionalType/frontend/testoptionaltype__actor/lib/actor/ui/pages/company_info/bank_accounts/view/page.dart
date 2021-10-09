//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.company_info.bank_accounts.view;

class CompanyInfoBankAccountsViewPageStore extends _CompanyInfoBankAccountsViewPageStore with _$CompanyInfoBankAccountsViewPageStore {}

abstract class _CompanyInfoBankAccountsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _CompanyInfoBankAccountsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankAccountInfoStore targetStore;

  @action
  Future<void> refreshBankAccountInfo(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankAccountInfoGetByIdentifier(
        targetStore,
        mask: '{credit,number,withdrawal,deposit,balance,bankName}',
      ));

      targetStore.bank = await _actorRepository.testOptionalTypeBankAccountInfoBankGet(targetStore, mask: '{}');
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::BankAccountInfo";
      throw error;
    }
  }

//OPERATIONS
}

class CompanyInfoBankAccountsViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountInfoStore targetStore;
  final CompanyInfoStore ownerStore;

  const CompanyInfoBankAccountsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CompanyInfoBankAccountsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _CompanyInfoBankAccountsViewPageState extends State<CompanyInfoBankAccountsViewPage> {
  BankAccountInfoStore targetStore;
  final CompanyInfoStore ownerStore;

  final tableService = locator<TableService>();
  final CompanyInfoBankAccountsViewPageStore pageStore = CompanyInfoBankAccountsViewPageStore();
  final CompanyInfoBankAccountsViewConfig pageConfig = CompanyInfoBankAccountsViewConfig();
  CompanyInfoBankAccountsViewPageActions pageActions;

  _CompanyInfoBankAccountsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = CompanyInfoBankAccountsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBankAccountInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CompanyInfoBankAccountsViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCompanyInfoBankAccountsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCompanyInfoBankAccountsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCompanyInfoBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getCompanyInfoBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
