//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank_info.bank_accounts.view;

class BankInfoBankAccountsViewPageStore extends _BankInfoBankAccountsViewPageStore with _$BankInfoBankAccountsViewPageStore {}

abstract class _BankInfoBankAccountsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _BankInfoBankAccountsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    deleteActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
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

  @action
  Future<void> updateBankAccountInfo(BankAccountInfoStore newTargetStore, BankAccountInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountInfoUpdate(newTargetStore);
      await refreshBankAccountInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::BankAccountInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteBankAccountInfo(BankAccountInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete bankAccounts";
      throw error;
    }
  }

//OPERATIONS
}

class BankInfoBankAccountsViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankAccountInfoStore targetStore;
  final BankInfoStore ownerStore;

  const BankInfoBankAccountsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankInfoBankAccountsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BankInfoBankAccountsViewPageState extends State<BankInfoBankAccountsViewPage> {
  BankAccountInfoStore targetStore;
  final BankInfoStore ownerStore;

  final tableService = locator<TableService>();
  final BankInfoBankAccountsViewPageStore pageStore = BankInfoBankAccountsViewPageStore();
  final BankInfoBankAccountsViewConfig pageConfig = BankInfoBankAccountsViewConfig();
  BankInfoBankAccountsViewPageActions pageActions;

  _BankInfoBankAccountsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = BankInfoBankAccountsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBankAccountInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankInfoBankAccountsViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBankInfoBankAccountsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBankInfoBankAccountsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBankInfoBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBankInfoBankAccountsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
