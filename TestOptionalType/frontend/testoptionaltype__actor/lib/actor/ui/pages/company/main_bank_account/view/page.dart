//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.company.main_bank_account.view;

class CompanyMainBankAccountViewPageStore extends _CompanyMainBankAccountViewPageStore with _$CompanyMainBankAccountViewPageStore {}

abstract class _CompanyMainBankAccountViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _CompanyMainBankAccountViewPageStore() {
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

class CompanyMainBankAccountViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountStore targetStore;
  final CompanyStore ownerStore;

  const CompanyMainBankAccountViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CompanyMainBankAccountViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _CompanyMainBankAccountViewPageState extends State<CompanyMainBankAccountViewPage> {
  BankAccountStore targetStore;
  final CompanyStore ownerStore;

  final tableService = locator<TableService>();
  final CompanyMainBankAccountViewPageStore pageStore = CompanyMainBankAccountViewPageStore();
  final CompanyMainBankAccountViewConfig pageConfig = CompanyMainBankAccountViewConfig();
  CompanyMainBankAccountViewPageActions pageActions;

  _CompanyMainBankAccountViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = CompanyMainBankAccountViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBankAccount(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, CompanyMainBankAccountViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getCompanyMainBankAccountViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getCompanyMainBankAccountViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getCompanyMainBankAccountViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getCompanyMainBankAccountViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
