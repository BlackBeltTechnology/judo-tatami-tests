
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestUpdateAction::Employee
// Container: default

part of employee.ui.pages.contract_for_action.contract_reference.table;


class ContractForActionContractReferenceTablePageStore extends _ContractForActionContractReferenceTablePageStore with _$ContractForActionContractReferenceTablePageStore {}

abstract class _ContractForActionContractReferenceTablePageStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();
    TableService tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState backActionLoadingState;
        LoadingState refreshActionLoadingState;
        LoadingState filterActionLoadingState;

    _ContractForActionContractReferenceTablePageStore(){
        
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
        int contractReferenceQueryLimit = (2.0 - 2).round();

        @action
        void setContractReferenceQueryLimit(double queryLimit) {
            contractReferenceQueryLimit = queryLimit.round();
        }


    @observable
    ObservableFuture contractForActionContractReferenceStoreFuture;




        @action
        Future<ContractInfoStore> getContractReference(ContractForActionStore ownerStore, { int queryLimit, bool isNext }) async {
            try {
                errorMessage = null;
                        contractForActionContractReferenceStoreFuture = ObservableFuture(_actorRepository.testUpdateActionContractForActionContractReferenceGet(
                            ownerStore,
                            mask: mask,
                        ));
                        ownerStore.contractReference = await contractForActionContractReferenceStoreFuture;
                        return ownerStore.contractReference;
            } on ApiException catch (error) {
                errorMessage = "Could not load contractReference";
                throw error;
            }
        }

    
    
    // ContractReference range actions
    




        @action
        Future<void> updateContractInfo(ContractForActionStore ownerStore, ContractInfoStore newTargetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testUpdateActionContractInfoUpdate(newTargetStore);
                await getContractReference(ownerStore);
            } on ApiException catch (error) {
                errorMessage = "Could not update TestUpdateAction::ContractInfo";
                throw error;
            }
        }
}



class ContractForActionContractReferenceTablePage extends StatefulWidget {
    static const String title = 'Table - Contract Reference';


        final ContractForActionStore ownerStore;

        const ContractForActionContractReferenceTablePage({Key key, @required this.ownerStore}) : super(key: key);

    @override
    State<StatefulWidget> createState() => _ContractForActionContractReferenceTablePageState(ownerStore: ownerStore);
}

class _ContractForActionContractReferenceTablePageState extends State<ContractForActionContractReferenceTablePage> {
        final ContractForActionStore ownerStore;

    final tableService = locator<TableService>();
    final ContractForActionContractReferenceTablePageStore pageStore = ContractForActionContractReferenceTablePageStore();
    final ContractForActionContractReferenceTableConfig pageConfig = ContractForActionContractReferenceTableConfig();
    ContractForActionContractReferenceTablePageActions pageActions;

    _ContractForActionContractReferenceTablePageState({@required this.ownerStore}){
        if (pageConfig.contractReferenceTableConfig.defaultOpenedFilters.isNotEmpty) {
            pageStore.availableFilterList.addAll(pageConfig.contractReferenceTableConfig.defaultOpenedFilters);
        }
        if (pageConfig.contractReferenceTableConfig.selectableFilters.isNotEmpty) {
            pageStore.selectableFilters.clear();
            pageStore.selectableFilters.addAll(pageConfig.contractReferenceTableConfig.selectableFilters);
        }
        pageStore.setFiltersHorizontalOrientation(pageConfig.contractReferenceTableConfig.filtersHorizontalOrientation);

            

        final navigation = locator<NavigationState>();
        pageActions = ContractForActionContractReferenceTablePageActions(navigation, ownerStore,  pageStore, pageConfig);
        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ContractForActionContractReferenceTablePage.title));
            navigation.setCurrentPageActions(pageActions);
            setFiltersLocalizedLabel(context, pageStore.availableFilterList);
        });

        pageStore.getContractReference( ownerStore ).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }



    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                    pageStore.setPageMaxCol(4);
                return getContractForActionContractReferenceTableMobilePage(context, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                    pageStore.setPageMaxCol(8);
                return getContractForActionContractReferenceTableTabletPage(context, ownerStore, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                    pageStore.setPageMaxCol(12);
                return getContractForActionContractReferenceTableDesktopPage(context, ownerStore, pageStore
                    , pageConfig);
            }
                pageStore.setPageMaxCol(12);
            return getContractForActionContractReferenceTableDesktopPage(context, ownerStore, pageStore
                , pageConfig);
        });

            return layout;
    }
}
