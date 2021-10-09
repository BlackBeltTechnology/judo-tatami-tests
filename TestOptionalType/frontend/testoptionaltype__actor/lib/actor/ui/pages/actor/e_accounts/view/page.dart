//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_accounts.view;

class ActorEAccountsViewPageStore extends _ActorEAccountsViewPageStore with _$ActorEAccountsViewPageStore {}

abstract class _ActorEAccountsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorEAccountsViewPageStore() {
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

  @action
  Future<void> updateBankAccount(BankAccountStore newTargetStore, BankAccountStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountUpdate(newTargetStore);
      await refreshBankAccount(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::BankAccount";
      throw error;
    }
  }

  @action
  Future<void> deleteBankAccount(BankAccountStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankAccountDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete eAccounts";
      throw error;
    }
  }

//OPERATIONS
}

class ActorEAccountsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorEAccountsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorEAccountsViewPageState(idParam: idParam);
}

class _ActorEAccountsViewPageState extends State<ActorEAccountsViewPage> {
  final String idParam;
  BankAccountStore targetStore;

  final tableService = locator<TableService>();
  final ActorEAccountsViewPageStore pageStore = ActorEAccountsViewPageStore();
  final ActorEAccountsViewConfig pageConfig = ActorEAccountsViewConfig();
  ActorEAccountsViewPageActions pageActions;

  _ActorEAccountsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = BankAccountStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorEAccountsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshBankAccount(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEAccountsViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorEAccountsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorEAccountsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorEAccountsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorEAccountsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
