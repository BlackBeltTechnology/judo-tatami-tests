//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank_account_info.bank.view;

class BankAccountInfoBankViewPageStore extends _BankAccountInfoBankViewPageStore with _$BankAccountInfoBankViewPageStore {}

abstract class _BankAccountInfoBankViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _BankAccountInfoBankViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankInfoStore targetStore;

  @action
  Future<void> refreshBankInfo(BankInfoStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankInfoGetByIdentifier(
        targetStore,
        mask: '{name,address}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::BankInfo";
      throw error;
    }
  }

//OPERATIONS
}

class BankAccountInfoBankViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankInfoStore targetStore;
  final BankAccountInfoStore ownerStore;

  const BankAccountInfoBankViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankAccountInfoBankViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BankAccountInfoBankViewPageState extends State<BankAccountInfoBankViewPage> {
  BankInfoStore targetStore;
  final BankAccountInfoStore ownerStore;

  final tableService = locator<TableService>();
  final BankAccountInfoBankViewPageStore pageStore = BankAccountInfoBankViewPageStore();
  final BankAccountInfoBankViewConfig pageConfig = BankAccountInfoBankViewConfig();
  BankAccountInfoBankViewPageActions pageActions;

  _BankAccountInfoBankViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = BankAccountInfoBankViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBankInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankAccountInfoBankViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBankAccountInfoBankViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBankAccountInfoBankViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBankAccountInfoBankViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBankAccountInfoBankViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
