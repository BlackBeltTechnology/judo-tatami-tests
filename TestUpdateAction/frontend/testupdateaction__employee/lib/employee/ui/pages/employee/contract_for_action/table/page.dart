
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.employee.contract_for_action.table;


class EmployeeContractForActionTablePageStore extends _EmployeeContractForActionTablePageStore with _$EmployeeContractForActionTablePageStore {}

abstract class _EmployeeContractForActionTablePageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    TableService tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState refreshActionLoadingState;
        LoadingState filterActionLoadingState;

    _EmployeeContractForActionTablePageStore(){
        
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @observable
    String errorMessage;

    @observable
    ContractForActionStore targetStore;

            final List<FilterStore> selectableFilters = [
                        FilterStore(attributeName: 'topic', attributeLabel: 'topic', filterType: FilterType.string),
            ];

            final String mask = '{topic}';

            bool filtersHorizontalOrientation = true;

            void setFiltersHorizontalOrientation(bool horizontal) {
                filtersHorizontalOrientation = horizontal;
            }

            @observable
            int pageMaxCol = 12;

            @action
            void setPageMaxCol(int maxCol) {
                pageMaxCol = maxCol;
            }

            @computed
            int get getPlusRowSize {
                if (availableFilterList.isEmpty) {
                    return 0;
                }

                if (!filtersHorizontalOrientation) {
                    return availableFilterList.length;
                }

                if (availableFilterList.length % (pageMaxCol / 4) == 0) {
                    return (availableFilterList.length / (pageMaxCol / 4)).round();
                } else {
                    return (availableFilterList.length / (pageMaxCol / 4)).truncate() + 1;
                }
            }

            @observable
            ObservableList<FilterStore> availableFilterList = <FilterStore>[].asObservable();

            @action
            void addNewFilter(FilterStore newFilterStore) => availableFilterList.add(FilterStore.clone(newFilterStore));

        @observable
        int contractForActionQueryLimit = (12.0 - 2).round();

        @action
        void setContractForActionQueryLimit(double queryLimit) {
            contractForActionQueryLimit = queryLimit.round();
        }

            @observable
            List<ContractForActionStore> contractForActionStoreList = ObservableList<ContractForActionStore>();

            @computed
            bool get nextButtonEnable => contractForActionStoreList.length == contractForActionQueryLimit && !nextPageIsEmpty;

        @computed
        int get pageTableItemsRangeStart => nextPageCounter * contractForActionQueryLimit + 1;

        @observable
        int nextPageCounter = 0;

        @computed
        bool get previousButtonEnable => nextPageCounter > 0;

        @observable
        bool nextPageIsEmpty = false;

        @observable
        int contractForActionSortColumnIndex;

        @observable
        String contractForActionSortColumnName;

        @observable
        bool contractForActionSortAsc;

        @action
        void contractForActionSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {

            if (contractForActionSortColumnIndex != sortColumnIndex) {
              contractForActionSortAsc = true;
            } else {
              contractForActionSortAsc = !contractForActionSortAsc;
            }

            contractForActionSortColumnIndex = sortColumnIndex;
            contractForActionSortColumnName = sortColumnName;
            tableService.storeSorting('TestUpdateActionEmployeeContractForActionTableContractForAction',
                sortColumnIndex: contractForActionSortColumnIndex,
                sortColumnName: contractForActionSortColumnName,
                sortAsc: contractForActionSortAsc,
            );
                getContractForAction().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }

    @observable
    ObservableFuture employeeContractForActionStoreFuture;




        @action
        Future<List<ContractForActionStore>> getContractForAction({ int queryLimit, bool isNext }) async {
            try {
                errorMessage = null;
                if(isNext == null) {
                    nextPageCounter = 0;
                }
        
                        employeeContractForActionStoreFuture = ObservableFuture(_actorRepository.testUpdateActionEmployeeContractForActionList(
                            sortColumn: contractForActionSortColumnName,
                            sortAscending: contractForActionSortAsc,
                                filterStoreList: availableFilterList,
                            queryLimit: queryLimit ?? contractForActionQueryLimit,
                            mask: mask,
                            lastItem: isNext != null ?
                                (isNext ? contractForActionStoreList.last : contractForActionStoreList.first)
                                : null,
                            reverse: isNext != null ?
                                !isNext
                                : null,
                        ));
        
                        List<ContractForActionStore> nextItemsList = await employeeContractForActionStoreFuture;
                        if (nextItemsList.isEmpty && isNext != null) {
                            nextPageIsEmpty = true;
                            return contractForActionStoreList;
                        }
        
                        nextPageIsEmpty = false;
                        if (isNext != null) {
                            if (isNext) {
                                nextPageCounter++;
                            } else {
                                nextPageCounter--;
                            }
                        }
        
                        contractForActionStoreList.clear();
                        contractForActionStoreList.addAll(nextItemsList);
        
                        return contractForActionStoreList;
            } on ApiException catch (error) {
                errorMessage = "Could not load contractForAction";
                throw error;
            }
        }

    
    
    // ContractForAction range actions
    




}



class EmployeeContractForActionTablePage extends StatefulWidget {
    static const String title = 'Table - Contract For Action';




    @override
    State<StatefulWidget> createState() => _EmployeeContractForActionTablePageState();
}

class _EmployeeContractForActionTablePageState extends State<EmployeeContractForActionTablePage> {

    final tableService = locator<TableService>();
    final EmployeeContractForActionTablePageStore pageStore = EmployeeContractForActionTablePageStore();
    final EmployeeContractForActionTableConfig pageConfig = EmployeeContractForActionTableConfig();
    EmployeeContractForActionTablePageActions pageActions;

    _EmployeeContractForActionTablePageState(){
        if (pageConfig.contractForActionTableConfig.defaultOpenedFilters.isNotEmpty) {
            pageStore.availableFilterList.addAll(pageConfig.contractForActionTableConfig.defaultOpenedFilters);
        }
        if (pageConfig.contractForActionTableConfig.selectableFilters.isNotEmpty) {
            pageStore.selectableFilters.clear();
            pageStore.selectableFilters.addAll(pageConfig.contractForActionTableConfig.selectableFilters);
        }
        pageStore.setFiltersHorizontalOrientation(pageConfig.contractForActionTableConfig.filtersHorizontalOrientation);

                        // Table sorting variables init with default values
                        SortSettings contractForActionSortSettings = pageStore.tableService.loadSortingUsingFallback('TestUpdateActionEmployeeContractForActionTableContractForAction',
                            sortColumnIndex: pageConfig.contractForActionTableConfig.sortColumnIndex,
                            sortColumnName: pageConfig.contractForActionTableConfig.sortColumnName,
                            sortAsc: pageConfig.contractForActionTableConfig.sortAsc,
                        );
            
                        pageStore.contractForActionSortColumnIndex = contractForActionSortSettings.sortColumnIndex; // TODO: JNG-2716
                        pageStore.contractForActionSortColumnName = contractForActionSortSettings.sortColumnName; // TODO: JNG-2716
                        pageStore.contractForActionSortAsc = contractForActionSortSettings.sortAsc; // TODO: JNG-2716
            

        final navigation = locator<NavigationState>();
        pageActions = EmployeeContractForActionTablePageActions(navigation,  pageStore, pageConfig);
        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, EmployeeContractForActionTablePage.title));
            navigation.setCurrentPageActions(pageActions);
            setFiltersLocalizedLabel(context, pageStore.availableFilterList);
        });

        pageStore.getContractForAction().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }



    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                    pageStore.setPageMaxCol(4);
                return getEmployeeContractForActionTableMobilePage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                    pageStore.setPageMaxCol(8);
                return getEmployeeContractForActionTableTabletPage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                    pageStore.setPageMaxCol(12);
                return getEmployeeContractForActionTableDesktopPage(context, pageStore
                    , pageConfig);
            }
                pageStore.setPageMaxCol(12);
            return getEmployeeContractForActionTableDesktopPage(context, pageStore
                , pageConfig);
        });

            return layout;
    }
}
