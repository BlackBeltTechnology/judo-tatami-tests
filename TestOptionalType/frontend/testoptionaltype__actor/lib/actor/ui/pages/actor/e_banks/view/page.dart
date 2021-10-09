//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.e_banks.view;

class ActorEBanksViewPageStore extends _ActorEBanksViewPageStore with _$ActorEBanksViewPageStore {}

abstract class _ActorEBanksViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;
  LoadingState deleteActionLoadingState;
  LoadingState editActionLoadingState;

  _ActorEBanksViewPageStore() {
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

  @action
  Future<void> updateBank(BankStore newTargetStore, BankStore oldTargetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankUpdate(newTargetStore);
      await refreshBank(oldTargetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not update TestOptionalType::Bank";
      throw error;
    }
  }

  @action
  Future<void> deleteBank(BankStore targetStore) async {
    try {
      errorMessage = null;
      await _actorRepository.testOptionalTypeBankDelete(targetStore);
    } on ApiException catch (error) {
      errorMessage = "Could not delete eBanks";
      throw error;
    }
  }

//OPERATIONS
}

class ActorEBanksViewPage extends StatefulWidget {
  static const String title = 'View';

  final String idParam;

  const ActorEBanksViewPage({Key key, @PathParam('id') this.idParam}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ActorEBanksViewPageState(idParam: idParam);
}

class _ActorEBanksViewPageState extends State<ActorEBanksViewPage> {
  final String idParam;
  BankStore targetStore;

  final tableService = locator<TableService>();
  final ActorEBanksViewPageStore pageStore = ActorEBanksViewPageStore();
  final ActorEBanksViewConfig pageConfig = ActorEBanksViewConfig();
  ActorEBanksViewPageActions pageActions;

  _ActorEBanksViewPageState({this.idParam}) {
    final navigation = locator<NavigationState>();

    targetStore = BankStore();
    targetStore.internal__signedIdentifier = idParam;
    pageStore.targetStore = targetStore;
    pageActions = ActorEBanksViewPageActions(navigation, targetStore, pageStore, pageConfig);
    pageStore.refreshBank(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorEBanksViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getActorEBanksViewMobilePage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getActorEBanksViewTabletPage(context, targetStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getActorEBanksViewDesktopPage(context, targetStore, pageStore, pageConfig);
      }
      return getActorEBanksViewDesktopPage(context, targetStore, pageStore, pageConfig);
    });

    return layout;
  }
}
