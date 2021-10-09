//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.dentist.shops_strange_name_relation.view;

class DentistShopsStrangeNameRelationViewPageStore extends _DentistShopsStrangeNameRelationViewPageStore with _$DentistShopsStrangeNameRelationViewPageStore {}

abstract class _DentistShopsStrangeNameRelationViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _DentistShopsStrangeNameRelationViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore targetStore;

  @action
  Future<void> refreshOrganicMarket(StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::strange_packageName_shops::services::medicalServices::OrganicMarket";
      throw error;
    }
  }

//OPERATIONS
}

class DentistShopsStrangeNameRelationViewPage extends StatefulWidget {
  static const String title = 'View';

  final StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore targetStore;
  final DentistStore ownerStore;

  const DentistShopsStrangeNameRelationViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _DentistShopsStrangeNameRelationViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _DentistShopsStrangeNameRelationViewPageState extends State<DentistShopsStrangeNameRelationViewPage> {
  StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore targetStore;
  final DentistStore ownerStore;

  final tableService = locator<TableService>();
  final DentistShopsStrangeNameRelationViewPageStore pageStore = DentistShopsStrangeNameRelationViewPageStore();
  final DentistShopsStrangeNameRelationViewConfig pageConfig = DentistShopsStrangeNameRelationViewConfig();
  DentistShopsStrangeNameRelationViewPageActions pageActions;

  _DentistShopsStrangeNameRelationViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = DentistShopsStrangeNameRelationViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshOrganicMarket(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, DentistShopsStrangeNameRelationViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getDentistShopsStrangeNameRelationViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getDentistShopsStrangeNameRelationViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getDentistShopsStrangeNameRelationViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getDentistShopsStrangeNameRelationViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
