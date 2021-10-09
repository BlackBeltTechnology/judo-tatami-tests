//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: default

part of actor.ui.pages.dentist.shops.view;

class DentistShopsViewPageStore extends _DentistShopsViewPageStore with _$DentistShopsViewPageStore {}

abstract class _DentistShopsViewPageStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();
  final tableService = locator<TableService>();

  PageState pageState = PageState();

  LoadingState backActionLoadingState;
  LoadingState refreshActionLoadingState;

  _DentistShopsViewPageStore() {
    backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
  }

  @action
  void initSortAggregatedLists() {}

  @observable
  String errorMessage;

  @observable
  StrangePackageNameShopsServicesMedicalServicesDentalClinicStore targetStore;

  @action
  Future<void> refreshDentalClinic(StrangePackageNameShopsServicesMedicalServicesDentalClinicStore targetStore) async {
    try {
      errorMessage = null;
      targetStore.updateWith(await _actorRepository.testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicGetByIdentifier(
        targetStore,
        mask: '{name}',
      ));
    } on ApiException catch (error) {
      errorMessage = "Could not refresh TestTemplateRefactor::strange_packageName_shops::services::medicalServices::DentalClinic";
      throw error;
    }
  }

//OPERATIONS
}

class DentistShopsViewPage extends StatefulWidget {
  static const String title = 'View';

  final StrangePackageNameShopsServicesMedicalServicesDentalClinicStore targetStore;
  final DentistStore ownerStore;

  const DentistShopsViewPage({Key key, @required this.targetStore, @required this.ownerStore}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _DentistShopsViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _DentistShopsViewPageState extends State<DentistShopsViewPage> {
  StrangePackageNameShopsServicesMedicalServicesDentalClinicStore targetStore;
  final DentistStore ownerStore;

  final tableService = locator<TableService>();
  final DentistShopsViewPageStore pageStore = DentistShopsViewPageStore();
  final DentistShopsViewConfig pageConfig = DentistShopsViewConfig();
  DentistShopsViewPageActions pageActions;

  _DentistShopsViewPageState({@required this.targetStore, @required this.ownerStore}) {
    final navigation = locator<NavigationState>();

    pageStore.targetStore = targetStore;
    pageActions = DentistShopsViewPageActions(navigation, targetStore, ownerStore, pageStore, pageConfig);
    pageStore.refreshDentalClinic(targetStore).then((_) {
      navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, DentistShopsViewPage.title) + ' - ${targetStore.name}');
      navigation.setCurrentPageActions(pageActions);
      pageStore.initSortAggregatedLists();
    }).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getDentistShopsViewMobilePage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getDentistShopsViewTabletPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getDentistShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
      }
      return getDentistShopsViewDesktopPage(context, targetStore, ownerStore, pageStore, pageConfig);
    });

    return layout;
  }
}
