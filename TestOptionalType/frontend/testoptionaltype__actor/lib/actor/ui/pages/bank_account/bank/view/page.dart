//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.bank_account.bank.view;

class BankAccountBankViewPageStore extends _BankAccountBankViewPageStore with _$BankAccountBankViewPageStore {}

abstract class _BankAccountBankViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _BankAccountBankViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  BankStore targetStore;

  @action
  Future<void> refreshBank(BankStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOptionalTypeBankGetByIdentifier(
        targetStore,
        mask: '{name,address}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOptionalType::Bank";
      throw error;
    }
  }

//OPERATIONS
}

class BankAccountBankViewPage extends StatefulWidget {
  static const String title = 'View';

  final BankStore targetStore;
  final BankAccountStore ownerStore;

  const BankAccountBankViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BankAccountBankViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BankAccountBankViewPageState extends State<BankAccountBankViewPage> {
  BankStore targetStore;
  final BankAccountStore ownerStore;

  final tableService = locator<TableService>();
  final BankAccountBankViewPageStore pageStore = BankAccountBankViewPageStore();
  final BankAccountBankViewConfig pageConfig = BankAccountBankViewConfig();
  BankAccountBankViewPageActions pageActions;

  _BankAccountBankViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = BankAccountBankViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshBank(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BankAccountBankViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBankAccountBankViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBankAccountBankViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBankAccountBankViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBankAccountBankViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
