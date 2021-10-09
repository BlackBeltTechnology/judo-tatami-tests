
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.partners.view;


class ContractForActionPartnersViewPageStore extends _ContractForActionPartnersViewPageStore with _$ContractForActionPartnersViewPageStore {}

abstract class _ContractForActionPartnersViewPageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState editActionLoadingState;

    _ContractForActionPartnersViewPageStore(){
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            editActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
    }

    @observable
    String errorMessage;

    @observable
    PartnerInfoStore targetStore;


        @action
        Future<void> refreshPartnerInfo(PartnerInfoStore targetStore) async {
            try {
                errorMessage = null;
                targetStore.updateWith(await _actorRepository.testUpdateActionPartnerInfoGetByIdentifier(
                    targetStore,
                    mask: '{name}',
                ));
        
            } on ApiException catch (error) {
                errorMessage = "Could not refresh TestUpdateAction::PartnerInfo";
                throw error;
            }
        }

        @action
        Future<void> updatePartnerInfo(PartnerInfoStore newTargetStore, PartnerInfoStore oldTargetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testUpdateActionPartnerInfoUpdate(newTargetStore);
                await refreshPartnerInfo(oldTargetStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update TestUpdateAction::PartnerInfo";
                throw error;
            }
        }





//OPERATIONS
}



class ContractForActionPartnersViewPage extends StatefulWidget {
    static const String title = 'View';


        final PartnerInfoStore targetStore;
        final ContractForActionStore ownerStore;
    
    const ContractForActionPartnersViewPage({Key key, @required this.targetStore, @required this.ownerStore }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _ContractForActionPartnersViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ContractForActionPartnersViewPageState extends State<ContractForActionPartnersViewPage> {
        PartnerInfoStore targetStore;
        final ContractForActionStore ownerStore;

    final tableService = locator<TableService>();
    final ContractForActionPartnersViewPageStore pageStore = ContractForActionPartnersViewPageStore();
    final ContractForActionPartnersViewConfig pageConfig = ContractForActionPartnersViewConfig();
    ContractForActionPartnersViewPageActions pageActions;
    
    _ContractForActionPartnersViewPageState({ @required this.targetStore, @required this.ownerStore }){
        final navigation = locator<NavigationState>();


            pageStore.targetStore = targetStore;
            pageActions = ContractForActionPartnersViewPageActions(navigation, targetStore, ownerStore,  pageStore, pageConfig);
            pageStore
                .refreshPartnerInfo(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionPartnersViewPage.title) + ' - ${targetStore.name }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getContractForActionPartnersViewMobilePage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getContractForActionPartnersViewTabletPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getContractForActionPartnersViewDesktopPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            return getContractForActionPartnersViewDesktopPage(context, targetStore, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
