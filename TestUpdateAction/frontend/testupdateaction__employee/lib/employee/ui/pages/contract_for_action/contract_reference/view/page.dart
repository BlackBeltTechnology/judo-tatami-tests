
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.contract_reference.view;


class ContractForActionContractReferenceViewPageStore extends _ContractForActionContractReferenceViewPageStore with _$ContractForActionContractReferenceViewPageStore {}

abstract class _ContractForActionContractReferenceViewPageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState editActionLoadingState;

    _ContractForActionContractReferenceViewPageStore(){
        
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
    ContractInfoStore targetStore;


        @action
        Future<void> refreshContractInfo(ContractInfoStore targetStore) async {
            try {
                errorMessage = null;
                targetStore.updateWith(await _actorRepository.testUpdateActionContractInfoGetByIdentifier(
                    targetStore,
                    mask: '{topic}',
                ));
        
            } on ApiException catch (error) {
                errorMessage = "Could not refresh TestUpdateAction::ContractInfo";
                throw error;
            }
        }

        @action
        Future<void> updateContractInfo(ContractInfoStore newTargetStore, ContractInfoStore oldTargetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testUpdateActionContractInfoUpdate(newTargetStore);
                await refreshContractInfo(oldTargetStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update TestUpdateAction::ContractInfo";
                throw error;
            }
        }





//OPERATIONS
}



class ContractForActionContractReferenceViewPage extends StatefulWidget {
    static const String title = 'View';


        final ContractInfoStore targetStore;
        final ContractForActionStore ownerStore;
    
    const ContractForActionContractReferenceViewPage({Key key, @required this.targetStore, @required this.ownerStore }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _ContractForActionContractReferenceViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ContractForActionContractReferenceViewPageState extends State<ContractForActionContractReferenceViewPage> {
        ContractInfoStore targetStore;
        final ContractForActionStore ownerStore;

    final tableService = locator<TableService>();
    final ContractForActionContractReferenceViewPageStore pageStore = ContractForActionContractReferenceViewPageStore();
    final ContractForActionContractReferenceViewConfig pageConfig = ContractForActionContractReferenceViewConfig();
    ContractForActionContractReferenceViewPageActions pageActions;
    
    _ContractForActionContractReferenceViewPageState({ @required this.targetStore, @required this.ownerStore }){
        final navigation = locator<NavigationState>();


            pageStore.targetStore = targetStore;
            pageActions = ContractForActionContractReferenceViewPageActions(navigation, targetStore, ownerStore,  pageStore, pageConfig);
            pageStore
                .refreshContractInfo(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionContractReferenceViewPage.title) + ' - ${targetStore.topic }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getContractForActionContractReferenceViewMobilePage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getContractForActionContractReferenceViewTabletPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getContractForActionContractReferenceViewDesktopPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            return getContractForActionContractReferenceViewDesktopPage(context, targetStore, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
