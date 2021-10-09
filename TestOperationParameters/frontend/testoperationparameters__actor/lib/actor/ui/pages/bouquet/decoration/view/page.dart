//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.bouquet.decoration.view;

class BouquetDecorationViewPageStore extends _BouquetDecorationViewPageStore with _$BouquetDecorationViewPageStore {}

abstract class _BouquetDecorationViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _BouquetDecorationViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  DecorationStore targetStore;

  @action
  Future<void> refreshDecoration(DecorationStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testOperationParametersDecorationGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestOperationParameters::Decoration";
      throw error;
    }
  }

//OPERATIONS
}

class BouquetDecorationViewPage extends StatefulWidget {
  static const String title = 'View';

  final DecorationStore targetStore;
  final BouquetStore ownerStore;

  const BouquetDecorationViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _BouquetDecorationViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _BouquetDecorationViewPageState extends State<BouquetDecorationViewPage> {
  DecorationStore targetStore;
  final BouquetStore ownerStore;

  final tableService = locator<TableService>();
  final BouquetDecorationViewPageStore pageStore = BouquetDecorationViewPageStore();
  final BouquetDecorationViewConfig pageConfig = BouquetDecorationViewConfig();
  BouquetDecorationViewPageActions pageActions;

  _BouquetDecorationViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = BouquetDecorationViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshDecoration(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, BouquetDecorationViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getBouquetDecorationViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getBouquetDecorationViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getBouquetDecorationViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getBouquetDecorationViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
