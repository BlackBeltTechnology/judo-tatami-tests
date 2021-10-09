
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.contracts2.table;


class ContractForActionContracts2TablePageStore extends _ContractForActionContracts2TablePageStore with _$ContractForActionContracts2TablePageStore {}

abstract class _ContractForActionContracts2TablePageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    TableService tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState filterActionLoadingState;

    _ContractForActionContracts2TablePageStore(){
        
            backActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @observable
    String errorMessage;

    @observable
    ContractInfoStore targetStore;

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
        int contracts2QueryLimit = (12.0 - 2).round();

        @action
        void setContracts2QueryLimit(double queryLimit) {
            contracts2QueryLimit = queryLimit.round();
        }

            @observable
            bool nextButtonEnable = true;

        @computed
        int get pageTableItemsRangeStart => nextPageCounter * contracts2QueryLimit + 1;

        @observable
        int nextPageCounter = 0;

        @computed
        bool get previousButtonEnable => nextPageCounter > 0;

        @observable
        bool nextPageIsEmpty = false;

        @observable
        int contracts2SortColumnIndex;

        @observable
        String contracts2SortColumnName;

        @observable
        bool contracts2SortAsc;

        @action
        void contracts2SetSort(ContractForActionStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {

            if (contracts2SortColumnIndex != sortColumnIndex) {
              contracts2SortAsc = true;
            } else {
              contracts2SortAsc = !contracts2SortAsc;
            }

            contracts2SortColumnIndex = sortColumnIndex;
            contracts2SortColumnName = sortColumnName;
            tableService.storeSorting('TestUpdateActionContractForActionContracts2TableContracts2',
                sortColumnIndex: contracts2SortColumnIndex,
                sortColumnName: contracts2SortColumnName,
                sortAsc: contracts2SortAsc,
            );
                getContracts2(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }

    @observable
    ObservableFuture contractForActionContracts2StoreFuture;




        @action
        Future<List<ContractInfoStore>> getContracts2(ContractForActionStore ownerStore, { int queryLimit, bool isNext }) async {
            try {
                errorMessage = null;
                if(isNext == null) {
                    nextPageCounter = 0;
                }
        
                        contractForActionContracts2StoreFuture = ObservableFuture(_actorRepository.testUpdateActionContractForActionContracts2List(
                        ownerStore,
                        sortColumn: contracts2SortColumnName,
                        sortAscending: contracts2SortAsc,
                            filterStoreList: availableFilterList,
                            queryLimit: queryLimit ?? contracts2QueryLimit,
                            mask: mask,
                            lastItem: isNext != null ?
                                (isNext ? ownerStore.contracts2.last : ownerStore.contracts2.first)
                                : null,
                            reverse: isNext != null ?
                                !isNext
                                : null,
                        ));
        
                        List<ContractInfoStore> nextItemsList = await contractForActionContracts2StoreFuture;
                        if (nextItemsList.isEmpty && isNext != null) {
                            nextButtonEnable = false;
                            return ownerStore.contracts2;
                        }
        
                        nextButtonEnable = true && nextItemsList.length >= contracts2QueryLimit;
                        if(isNext != null) {
                            if (isNext) {
                                nextPageCounter++;
                            } else {
                                nextPageCounter--;
                            }
                        }
        
                        ownerStore.contracts2.clear();
                        ownerStore.contracts2.addAll(nextItemsList);
        
                        return ownerStore.contracts2;
            } on ApiException catch (error) {
                errorMessage = "Could not load contracts2";
                throw error;
            }
        }

    
    
    // Contracts2 range actions
    




        @action
        Future<void> updateContractInfo(ContractForActionStore ownerStore, ContractInfoStore newTargetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testUpdateActionContractInfoUpdate(newTargetStore);
                await getContracts2(ownerStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update TestUpdateAction::ContractInfo";
                throw error;
            }
        }
}



class ContractForActionContracts2TablePage extends StatefulWidget {
    static const String title = 'Table - Contracts 2';


        final ContractForActionStore ownerStore;

        const ContractForActionContracts2TablePage({Key key, @required this.ownerStore}) : super(key: key);

    @override
    State<StatefulWidget> createState() => _ContractForActionContracts2TablePageState(ownerStore: ownerStore);
}

class _ContractForActionContracts2TablePageState extends State<ContractForActionContracts2TablePage> {
        final ContractForActionStore ownerStore;

    final tableService = locator<TableService>();
    final ContractForActionContracts2TablePageStore pageStore = ContractForActionContracts2TablePageStore();
    final ContractForActionContracts2TableConfig pageConfig = ContractForActionContracts2TableConfig();
    ContractForActionContracts2TablePageActions pageActions;

    _ContractForActionContracts2TablePageState({@required this.ownerStore}){
        if (pageConfig.contracts2TableConfig.defaultOpenedFilters.isNotEmpty) {
            pageStore.availableFilterList.addAll(pageConfig.contracts2TableConfig.defaultOpenedFilters);
        }
        if (pageConfig.contracts2TableConfig.selectableFilters.isNotEmpty) {
            pageStore.selectableFilters.clear();
            pageStore.selectableFilters.addAll(pageConfig.contracts2TableConfig.selectableFilters);
        }
        pageStore.setFiltersHorizontalOrientation(pageConfig.contracts2TableConfig.filtersHorizontalOrientation);

                        // Table sorting variables init with default values
                        SortSettings contracts2SortSettings = pageStore.tableService.loadSortingUsingFallback('TestUpdateActionContractForActionContracts2TableContracts2',
                            sortColumnIndex: pageConfig.contracts2TableConfig.sortColumnIndex,
                            sortColumnName: pageConfig.contracts2TableConfig.sortColumnName,
                            sortAsc: pageConfig.contracts2TableConfig.sortAsc,
                        );
            
                        pageStore.contracts2SortColumnIndex = contracts2SortSettings.sortColumnIndex; // TODO: JNG-2716
                        pageStore.contracts2SortColumnName = contracts2SortSettings.sortColumnName; // TODO: JNG-2716
                        pageStore.contracts2SortAsc = contracts2SortSettings.sortAsc; // TODO: JNG-2716
            

        final navigation = locator<NavigationState>();
        pageActions = ContractForActionContracts2TablePageActions(navigation, ownerStore,  pageStore, pageConfig);
        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionContracts2TablePage.title));
            navigation.setCurrentPageActions(pageActions);
            setFiltersLocalizedLabel(context, pageStore.availableFilterList);
        });

        pageStore.getContracts2( ownerStore ).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }



    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                    pageStore.setPageMaxCol(4);
                return getContractForActionContracts2TableMobilePage(context, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                    pageStore.setPageMaxCol(8);
                return getContractForActionContracts2TableTabletPage(context, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                    pageStore.setPageMaxCol(12);
                return getContractForActionContracts2TableDesktopPage(context, ownerStore, pageStore
                    , pageConfig);
            }
                pageStore.setPageMaxCol(12);
            return getContractForActionContracts2TableDesktopPage(context, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
