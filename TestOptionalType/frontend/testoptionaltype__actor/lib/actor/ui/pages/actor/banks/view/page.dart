//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.banks.view;

class ActorBanksViewPageStore extends _ActorBanksViewPageStore with _$ActorBanksViewPageStore {}

abstract class _ActorBanksViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorBanksViewPageStore() {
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

  @action
  Future<void> updateBankInfo(BankInfoStore newTargetStore, BankInfoStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankInfoUpdate(newTargetStore);
      await refreshBankInfo(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::BankInfo";
      throw error;
    }
  }

  @action
  Future<void> deleteBankInfo(BankInfoStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankInfoDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete banks";
      throw error;
    }
  }

//OPERATIONS
}

class ActorBanksViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorBanksViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorBanksViewPageState(idParam: idParam);
}

class _ActorBanksViewPageState extends State<ActorBanksViewPage> {
  final String idParam;
  BankInfoStore targetStore;

  final tableService = locator<TableService>();
  final ActorBanksViewPageStore pageStore = ActorBanksViewPageStore();
  final ActorBanksViewConfig pageConfig = ActorBanksViewConfig();
  ActorBanksViewPageActions pageActions;

  _ActorBanksViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = BankInfoStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorBanksViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshBankInfo(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorBanksViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorBanksViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorBanksViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorBanksViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorBanksViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
