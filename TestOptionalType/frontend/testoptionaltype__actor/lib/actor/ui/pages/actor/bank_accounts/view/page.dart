//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.bank_accounts.view;

class ActorBankAccountsViewPageStore extends _ActorBankAccountsViewPageStore with _$ActorBankAccountsViewPageStore {}

abstract class _ActorBankAccountsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorBankAccountsViewPageStore() {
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

class ActorBankAccountsViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorBankAccountsViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorBankAccountsViewPageState(idParam: idParam);
}

class _ActorBankAccountsViewPageState extends State<ActorBankAccountsViewPage> {
  final String idParam;
  BankAccountInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorBankAccountsViewPageStore pageStore = ActorBankAccountsViewPageStore();
  final ActorBankAccountsViewConfig pageConfig = ActorBankAccountsViewConfig();
  ActorBankAccountsViewPageActions pageActions;

  _ActorBankAccountsViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = BankAccountInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorBankAccountsViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshBankAccountInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorBankAccountsViewPage.title) + ' - ${targetStore.number}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorBankAccountsViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorBankAccountsViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorBankAccountsViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorBankAccountsViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
