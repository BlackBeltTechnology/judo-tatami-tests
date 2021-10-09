
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.employee.contract_for_action.view;


class EmployeeContractForActionViewPageStore extends _EmployeeContractForActionViewPageStore with _$EmployeeContractForActionViewPageStore {}

abstract class _EmployeeContractForActionViewPageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    final tableService = locator<TableService>();

    PageState pageState = PageState();
        LoadingState actionLoadingState;

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;

    _EmployeeContractForActionViewPageStore(){
            actionLoadingState = LoadingState(pageState.setDisabledByLoading);
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @action
    void initSortAggregatedLists() {
            if (targetStore.partners != null)
                targetStore.partners.sort(
                    EmployeeContractForActionViewPageStoreSortComparator.getPartnersSortComparator(
                        partnersSortColumnIndex, partnersSortAsc
                    )
                );
    }

    @observable
    String errorMessage;

    @observable
    ContractForActionStore targetStore;


        @action
        Future<void> refreshContractForAction(ContractForActionStore targetStore) async {
            try {
                errorMessage = null;
                targetStore.updateWith(await _actorRepository.testUpdateActionContractForActionGetByIdentifier(
                    targetStore,
                    mask: '{topic,contractAggregation{topic},partners{name}}',
                ));
        
                                targetStore.contractReference = await _actorRepository.testUpdateActionContractForActionContractReferenceGet(targetStore,
                                    mask: '{}'
                                );
            } on ApiException catch (error) {
                errorMessage = "Could not refresh TestUpdateAction::ContractForAction";
                throw error;
            }
        }




    @observable
    int partnersQueryLimit = (3.0 - 2).round();

    
    
    // Partners embedded table paging
    
    @computed
    int get partnersTableItemsRangeStart => partnersTablePageNumber * partnersQueryLimit + 1;
    
    @computed
    int get partnersTableItemsRangeEnd => partnersTableItemsRangeStart - 1 + partnersTablePagingList.length;
    
    @observable
    int partnersTablePageNumber = 0;
    
    @computed
    bool get partnersTablePreviousEnable => partnersTablePageNumber > 0;
    
    @computed
    bool get partnersTableNextEnable =>
        (partnersTablePageNumber*partnersQueryLimit + partnersQueryLimit) < targetStore.partners.length;
    
    @action
    void partnersTableNextPage() {
        if (partnersTableNextEnable) {
            partnersTablePageNumber++;
        }
    }
    
    @action
    void partnersTablePreviousPage() {
        if (partnersTablePreviousEnable) {
            partnersTablePageNumber--;
        }
    }
    
    @computed
    List<PartnerInfoStore> get partnersTablePagingList {
        int subListStart = partnersTablePageNumber * partnersQueryLimit;
        int subListEnd;
        if (partnersTableNextEnable) {
            subListEnd = subListStart + partnersQueryLimit;
        } else {
            subListEnd = targetStore.partners.length;
        }
        return targetStore.partners.sublist(subListStart, subListEnd);
    }
    
    
    

    
    
    // ContractAggregation embedded table order
    
    
    
    
    // ContractAggregation aggregation actions
    
    @observable
    ObservableFuture contractForActionContractAggregationStoreFuture;
    
    
    
    
    
    
    
        @action
        Future<void> updateContractAggregationContractInfo(ContractInfoStore targetStore, ContractForActionStore ownerStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testUpdateActionContractInfoUpdate(targetStore);
                await refreshContractForAction(ownerStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update contractInfo";
                throw error;
            }
        }
    
    
    
    // Partners embedded table order
    
    @observable
    int partnersSortColumnIndex;
    
    @observable
    String partnersSortColumnName;
    
    @observable
    bool partnersSortAsc;
    
    @observable
    Comparator partnersSortCompare;
    
    @action
    void partnersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, ContractForActionStore store) {
        if (partnersSortColumnIndex != sortColumnIndex) {
            partnersSortAsc = true;
        } else {
            partnersSortAsc = !partnersSortAsc;
        }
        partnersSortColumnIndex = sortColumnIndex;
        partnersSortColumnName = sortColumnName;
        partnersSortCompare = sortCompare;
    
        tableService.storeSorting('TestUpdateActionEmployeeContractForActionViewPartners',
            sortColumnIndex: partnersSortColumnIndex,
            sortColumnName: partnersSortColumnName,
            sortAsc: partnersSortAsc,
        );
    
        store.partners.sort(sortCompare);
    }
    
    
    
    
    // Partners aggregation actions
    
    @observable
    ObservableFuture contractForActionPartnersStoreFuture;
    
    
    
    
    
    
    
        @action
        Future<void> updatePartnersPartnerInfo(PartnerInfoStore targetStore, ContractForActionStore ownerStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testUpdateActionPartnerInfoUpdate(targetStore);
                await refreshContractForAction(ownerStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update partnerInfo";
                throw error;
            }
        }
    

//OPERATIONS
    @action
    Future<void> testUpdateActionContractForActionAction() async {
        try {
            errorMessage = null;
            await _actorRepository.testUpdateActionContractForActionAction();
        } on ApiException catch (error) {
            errorMessage = "Could not call operation action";
            throw error;
        }
    }
}



class EmployeeContractForActionViewPage extends StatefulWidget {
    static const String title = 'View';


        final String idParam;
    
    const EmployeeContractForActionViewPage({Key key, @PathParam('id') this.idParam }) : super(key: key);
    
    @override
    State<StatefulWidget> createState() => _EmployeeContractForActionViewPageState(idParam: idParam);
}

class _EmployeeContractForActionViewPageState extends State<EmployeeContractForActionViewPage> {
        final String idParam;
        ContractForActionStore targetStore;

    final tableService = locator<TableService>();
    final EmployeeContractForActionViewPageStore pageStore = EmployeeContractForActionViewPageStore();
    final EmployeeContractForActionViewConfig pageConfig = EmployeeContractForActionViewConfig();
    EmployeeContractForActionViewPageActions pageActions;
    
    _EmployeeContractForActionViewPageState({ this.idParam }){
        final navigation = locator<NavigationState>();

                        /// Aggregate table sorting variables init with default values
                        SortSettings partnersSortSettings = pageStore.tableService.loadSortingUsingFallback('TestUpdateActionEmployeeContractForActionViewPartners',
                            sortColumnIndex: pageConfig.partnersTableConfig.sortColumnIndex,
                            sortColumnName: pageConfig.partnersTableConfig.sortColumnName,
                            sortAsc: pageConfig.partnersTableConfig.sortAsc,
                        );
        
                        pageStore.partnersSortColumnIndex = partnersSortSettings.sortColumnIndex; // TODO: JNG-2716
                        pageStore.partnersSortColumnName = partnersSortSettings.sortColumnName; // TODO: JNG-2716
                        pageStore.partnersSortAsc = partnersSortSettings.sortAsc; // TODO: JNG-2716

                targetStore = ContractForActionStore();
                targetStore.internal__signedIdentifier = idParam;
            pageStore.targetStore = targetStore;
            pageActions = EmployeeContractForActionViewPageActions(navigation, targetStore,  pageStore, pageConfig);
            pageStore
                .refreshContractForAction(targetStore)
                    .then((_) {
                        navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, EmployeeContractForActionViewPage.title) + ' - ${targetStore.topic }');
                        navigation.setCurrentPageActions(pageActions);
                        pageStore.initSortAggregatedLists();
                    })
                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }
        


    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getEmployeeContractForActionViewMobilePage(context, targetStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getEmployeeContractForActionViewTabletPage(context, targetStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getEmployeeContractForActionViewDesktopPage(context, targetStore, pageStore
                    , pageConfig);
            }
            return getEmployeeContractForActionViewDesktopPage(context, targetStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
