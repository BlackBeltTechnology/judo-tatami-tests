
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.actor.windows.table;


class ActorWindowsTablePageStore extends _ActorWindowsTablePageStore with _$ActorWindowsTablePageStore {}

abstract class _ActorWindowsTablePageStore with Store {
    ActorRepository _actorRepository = locator<ActorRepository>();
    TableService tableService = locator<TableService>();

    PageState pageState = PageState();

        LoadingState refreshActionLoadingState;
        LoadingState filterActionLoadingState;
        LoadingState createActionLoadingState;

    _ActorWindowsTablePageStore(){
        
            refreshActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            filterActionLoadingState = LoadingState(pageState.setDisabledByLoading);
            createActionLoadingState = LoadingState(pageState.setDisabledByLoading);
    }

    @observable
    String errorMessage;

    @observable
    WindowStore targetStore;

            final List<FilterStore> selectableFilters = [
                        FilterStore(attributeName: 'city', attributeLabel: 'city', filterType: FilterType.string),
                        FilterStore(attributeName: 'sum', attributeLabel: 'sum', filterType: FilterType.numeric),
            ];

            final String mask = '{city,sum}';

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
        int windowsQueryLimit = (12.0 - 2).round();

        @action
        void setWindowsQueryLimit(double queryLimit) {
            windowsQueryLimit = queryLimit.round();
        }

            @observable
            List<WindowStore> windowsStoreList = ObservableList<WindowStore>();

            @computed
            bool get nextButtonEnable => windowsStoreList.length == windowsQueryLimit && !nextPageIsEmpty;

        @computed
        int get pageTableItemsRangeStart => nextPageCounter * windowsQueryLimit + 1;

        @observable
        int nextPageCounter = 0;

        @computed
        bool get previousButtonEnable => nextPageCounter > 0;

        @observable
        bool nextPageIsEmpty = false;

        @observable
        int windowsSortColumnIndex;

        @observable
        String windowsSortColumnName;

        @observable
        bool windowsSortAsc;

        @action
        void windowsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {

            if (windowsSortColumnIndex != sortColumnIndex) {
              windowsSortAsc = true;
            } else {
              windowsSortAsc = !windowsSortAsc;
            }

            windowsSortColumnIndex = sortColumnIndex;
            windowsSortColumnName = sortColumnName;
            tableService.storeSorting('TestTransientRangeActorWindowsTableWindows',
                sortColumnIndex: windowsSortColumnIndex,
                sortColumnName: windowsSortColumnName,
                sortAsc: windowsSortAsc,
            );
                getWindows().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }

    @observable
    ObservableFuture actorWindowsStoreFuture;

        @action
        Future<WindowStore> createWindows(WindowStore targetStore) async {
            try {
                errorMessage = null;
                var created = await _actorRepository.testTransientRangeActorWindowsCreate(targetStore);
                getWindows();
                return created;
            } on ApiException catch (error) {
                errorMessage = "Could not create windows";
                throw error;
            }
        }



        @action
        Future<List<WindowStore>> getWindows({ int queryLimit, bool isNext }) async {
            try {
                errorMessage = null;
                if(isNext == null) {
                    nextPageCounter = 0;
                }
        
                        actorWindowsStoreFuture = ObservableFuture(_actorRepository.testTransientRangeActorWindowsList(
                            sortColumn: windowsSortColumnName,
                            sortAscending: windowsSortAsc,
                                filterStoreList: availableFilterList,
                            queryLimit: queryLimit ?? windowsQueryLimit,
                            mask: mask,
                            lastItem: isNext != null ?
                                (isNext ? windowsStoreList.last : windowsStoreList.first)
                                : null,
                            reverse: isNext != null ?
                                !isNext
                                : null,
                        ));
        
                        List<WindowStore> nextItemsList = await actorWindowsStoreFuture;
                        if (nextItemsList.isEmpty && isNext != null) {
                            nextPageIsEmpty = true;
                            return windowsStoreList;
                        }
        
                        nextPageIsEmpty = false;
                        if (isNext != null) {
                            if (isNext) {
                                nextPageCounter++;
                            } else {
                                nextPageCounter--;
                            }
                        }
        
                        windowsStoreList.clear();
                        windowsStoreList.addAll(nextItemsList);
        
                        return windowsStoreList;
            } on ApiException catch (error) {
                errorMessage = "Could not load windows";
                throw error;
            }
        }

            
            
            // Windows range actions
            



        @action
        Future<void> deleteWindow(WindowStore targetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testTransientRangeWindowDelete(targetStore);
                getWindows();
            } on ApiException catch (error) {
                errorMessage = "Could not delete TestTransientRange::Window";
                throw error;
            }
        }

        @action
        Future<void> updateWindow(WindowStore newTargetStore) async {
            try {
                errorMessage = null;
                await _actorRepository.testTransientRangeWindowUpdate(newTargetStore);
                await getWindows();
            } on ApiException catch (error) {
                errorMessage = "Could not update TestTransientRange::Window";
                throw error;
            }
        }
}



class ActorWindowsTablePage extends StatefulWidget {
    static const String title = 'Table - Windows';




    @override
    State<StatefulWidget> createState() => _ActorWindowsTablePageState();
}

class _ActorWindowsTablePageState extends State<ActorWindowsTablePage> {

    final tableService = locator<TableService>();
    final ActorWindowsTablePageStore pageStore = ActorWindowsTablePageStore();
    final ActorWindowsTableConfig pageConfig = ActorWindowsTableConfig();
    ActorWindowsTablePageActions pageActions;

    _ActorWindowsTablePageState(){
        if (pageConfig.windowsTableConfig.defaultOpenedFilters.isNotEmpty) {
            pageStore.availableFilterList.addAll(pageConfig.windowsTableConfig.defaultOpenedFilters);
        }
        if (pageConfig.windowsTableConfig.selectableFilters.isNotEmpty) {
            pageStore.selectableFilters.clear();
            pageStore.selectableFilters.addAll(pageConfig.windowsTableConfig.selectableFilters);
        }
        pageStore.setFiltersHorizontalOrientation(pageConfig.windowsTableConfig.filtersHorizontalOrientation);

                        // Table sorting variables init with default values
                        SortSettings windowsSortSettings = pageStore.tableService.loadSortingUsingFallback('TestTransientRangeActorWindowsTableWindows',
                            sortColumnIndex: pageConfig.windowsTableConfig.sortColumnIndex,
                            sortColumnName: pageConfig.windowsTableConfig.sortColumnName,
                            sortAsc: pageConfig.windowsTableConfig.sortAsc,
                        );
            
                        pageStore.windowsSortColumnIndex = windowsSortSettings.sortColumnIndex; // TODO: JNG-2716
                        pageStore.windowsSortColumnName = windowsSortSettings.sortColumnName; // TODO: JNG-2716
                        pageStore.windowsSortAsc = windowsSortSettings.sortAsc; // TODO: JNG-2716
            

        final navigation = locator<NavigationState>();
        pageActions = ActorWindowsTablePageActions(navigation,  pageStore, pageConfig);
        SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, ActorWindowsTablePage.title));
            navigation.setCurrentPageActions(pageActions);
            setFiltersLocalizedLabel(context, pageStore.availableFilterList);
        });

        pageStore.getWindows().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
    }



    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                    pageStore.setPageMaxCol(4);
                return getActorWindowsTableMobilePage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                    pageStore.setPageMaxCol(8);
                return getActorWindowsTableTabletPage(context, pageStore
                    , pageConfig);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                    pageStore.setPageMaxCol(12);
                return getActorWindowsTableDesktopPage(context, pageStore
                    , pageConfig);
            }
                pageStore.setPageMaxCol(12);
            return getActorWindowsTableDesktopPage(context, pageStore
                , pageConfig);
        });

            return layout;
    }
}
