
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.contracts2.view;


class ContractForActionContracts2ViewPageStore extends _ContractForActionContracts2ViewPageStore with _$ContractForActionContracts2ViewPageStore {}

abstract class _ContractForActionContracts2ViewPageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState editActionLoadingState;

    _ContractForActionContracts2ViewPageStore(){
        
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



class ContractForActionContracts2ViewPage extends StatefulWidget {
    static const String title = 'View';


        final ContractInfoStore targetStore;
        final ContractForActionStore ownerStore;
    
    const ContractForActionContracts2ViewPage({Key key, @required this.targetStore, @required this.ownerStore }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _ContractForActionContracts2ViewPageState(targetStore: targetStore, ownerStore: ownerStore);
}

class _ContractForActionContracts2ViewPageState extends State<ContractForActionContracts2ViewPage> {
        ContractInfoStore targetStore;
        final ContractForActionStore ownerStore;

    final tableService = locator<TableService>();
    final ContractForActionContracts2ViewPageStore pageStore = ContractForActionContracts2ViewPageStore();
    final ContractForActionContracts2ViewConfig pageConfig = ContractForActionContracts2ViewConfig();
    ContractForActionContracts2ViewPageActions pageActions;
    
    _ContractForActionContracts2ViewPageState({ @required this.targetStore, @required this.ownerStore }){
        final navigation = locator<NavigationState>();


            pageStore.targetStore = targetStore;
            pageActions = ContractForActionContracts2ViewPageActions(navigation, targetStore, ownerStore,  pageStore, pageConfig);
            pageStore
                .refreshContractInfo(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionContracts2ViewPage.title) + ' - ${targetStore.topic }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getContractForActionContracts2ViewMobilePage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getContractForActionContracts2ViewTabletPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getContractForActionContracts2ViewDesktopPage(context, targetStore, ownerStore, pageStore
                    , pageConfig);
            }
            return getContractForActionContracts2ViewDesktopPage(context, targetStore, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
