
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.contract_aggregation.view;


class ContractForActionContractAggregationViewPageStore extends _ContractForActionContractAggregationViewPageStore with _$ContractForActionContractAggregationViewPageStore {}

abstract class _ContractForActionContractAggregationViewPageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState editActionLoadingState;

    _ContractForActionContractAggregationViewPageStore(){
        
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



class ContractForActionContractAggregationViewPage extends StatefulWidget {
    static const String title = 'View';


        final ContractInfoStore targetStore;
        final ContractForActionStore ownerStore;
    
    const ContractForActionContractAggregationViewPage({Key key, @required this.targetStore, @required this.ownerStore }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _ContractForActionContractAggregationViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ContractForActionContractAggregationViewPageState extends State<ContractForActionContractAggregationViewPage> {
        ContractInfoStore targetStore;
        final ContractForActionStore ownerStore;

    final tableService = locator<TableService>();
    final ContractForActionContractAggregationViewPageStore pageStore = ContractForActionContractAggregationViewPageStore();
    final ContractForActionContractAggregationViewConfig pageConfig = ContractForActionContractAggregationViewConfig();
    ContractForActionContractAggregationViewPageActions pageActions;
    
    _ContractForActionContractAggregationViewPageState({ @required this.targetStore, @required this.ownerStore }){
        final navigation = locator<NavigationState>();


            pageStore.targetStore = targetStore;
            pageActions = ContractForActionContractAggregationViewPageActions(navigation, targetStore, ownerStore,  pageStore, pageConfig);
            pageStore
                .refreshContractInfo(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionContractAggregationViewPage.title) + ' - ${targetStore.topic }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getContractForActionContractAggregationViewMobilePage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getContractForActionContractAggregationViewTabletPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getContractForActionContractAggregationViewDesktopPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            return getContractForActionContractAggregationViewDesktopPage(context, targetStore, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
