//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.owner_info.shops.view;

class OwnerInfoShopsViewPageStore extends _OwnerInfoShopsViewPageStore with _$OwnerInfoShopsViewPageStore {}

abstract class _OwnerInfoShopsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _OwnerInfoShopsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  StrangePackageNameShopsGiftShopStore targetStore;

  @action
  Future<void> refreshGiftShop(StrangePackageNameShopsGiftShopStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorStrangePackageNameShopsGiftShopGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::strange_packageName_shops::GiftShop";
      throw error;
    }
  }

//OPERATIONS
}

class OwnerInfoShopsViewPage extends StatefulWidget {
  static const String title = 'View';

  final StrangePackageNameShopsGiftShopStore targetStore;
  final OwnerInfoStore ownerStore;

  const OwnerInfoShopsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _OwnerInfoShopsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _OwnerInfoShopsViewPageState extends State<OwnerInfoShopsViewPage> {
  StrangePackageNameShopsGiftShopStore targetStore;
  final OwnerInfoStore ownerStore;

  final tableService = locator<TableService>();
  final OwnerInfoShopsViewPageStore pageStore = OwnerInfoShopsViewPageStore();
  final OwnerInfoShopsViewConfig pageConfig = OwnerInfoShopsViewConfig();
  OwnerInfoShopsViewPageActions pageActions;

  _OwnerInfoShopsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = OwnerInfoShopsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshGiftShop(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, OwnerInfoShopsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getOwnerInfoShopsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getOwnerInfoShopsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getOwnerInfoShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getOwnerInfoShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
