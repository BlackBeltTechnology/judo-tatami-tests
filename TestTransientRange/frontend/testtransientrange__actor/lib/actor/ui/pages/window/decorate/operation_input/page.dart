
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: TestTransientRange::Actor
// Container: default

part of actor.ui.pages.window.decorate.operation_input;
    
    
    class WindowDecorateOperationInputPageStore extends _WindowDecorateOperationInputPageStore with _$WindowDecorateOperationInputPageStore {}
    
    abstract class _WindowDecorateOperationInputPageStore with Store {
        ActorRepository _actorRepository = locator<ActorRepository>();
        final tableService = locator<TableService>();
    
        PageState pageState = PageState();
            LoadingState actionButtonLoadingState;
    
    
        _WindowDecorateOperationInputPageStore(){
            actionButtonLoadingState = LoadingState(pageState.setDisabledByLoading);
        
        }
    
        Function operationCall;
    
        @observable
        String errorMessage;
    
        @observable
        WallShelfStore targetStore;
    
        @observable
        ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap = {
                'size' : ErrorMessage(),
                'fruits' : ErrorMessage(),
        }.asObservable();
    
            @action
            Future<WallShelfStore> getDefaults() async {
                try {
                    return await _actorRepository.testTransientRangeWallShelfDefault();
                } on ApiException catch (error) {
                    errorMessage = "Could not load default values";
                    throw error;
                }
            }
    
            @observable
            int fruitsQueryLimit = (3.0 - 2).round();
    
            
            
            // Fruits embedded table paging
            
            @computed
            int get fruitsTableItemsRangeStart => fruitsTablePageNumber * fruitsQueryLimit + 1;
            
            @computed
            int get fruitsTableItemsRangeEnd => fruitsTableItemsRangeStart - 1 + fruitsTablePagingList.length;
            
            @observable
            int fruitsTablePageNumber = 0;
            
            @computed
            bool get fruitsTablePreviousEnable => fruitsTablePageNumber > 0;
            
            @computed
            bool get fruitsTableNextEnable =>
                (fruitsTablePageNumber*fruitsQueryLimit + fruitsQueryLimit) < targetStore.fruits.length;
            
            @action
            void fruitsTableNextPage() {
                if (fruitsTableNextEnable) {
                    fruitsTablePageNumber++;
                }
            }
            
            @action
            void fruitsTablePreviousPage() {
                if (fruitsTablePreviousEnable) {
                    fruitsTablePageNumber--;
                }
            }
            
            @computed
            List<FruitInfoStore> get fruitsTablePagingList {
                int subListStart = fruitsTablePageNumber * fruitsQueryLimit;
                int subListEnd;
                if (fruitsTableNextEnable) {
                    subListEnd = subListStart + fruitsQueryLimit;
                } else {
                    subListEnd = targetStore.fruits.length;
                }
                return targetStore.fruits.sublist(subListStart, subListEnd);
            }
            
            
            
    
            
            
            // Fruits range actions
            
            @observable
            ObservableFuture wallShelfFruitsStoreRangeFuture;
            
            @observable
            int fruitsSortColumnIndexRange;
            
            @observable
            String fruitsSortColumnNameRange;
            
            @observable
            bool fruitsSortAscRange;
            
            @observable
            List<FruitInfoStore> fruitsStoreRangeList = ObservableList<FruitInfoStore>();
            
            @computed
            int get fruitsTableForRangeItemsRangeStart => nextPageCounterForFruitsRange * fruitsQueryLimit + 1;
            
            @computed
            int get fruitsTableForRangeItemsRangeEnd => fruitsTableForRangeItemsRangeStart - 1 + fruitsStoreRangeList.length;
            
            @computed
            bool get nextButtonEnableForFruitsRange => fruitsStoreRangeList.length == fruitsQueryLimit && !nextPageIsEmptyForFruitsRange;
            
            @observable
            int nextPageCounterForFruitsRange = 0;
            
            @computed
            bool get previousButtonEnableForFruitsRange => nextPageCounterForFruitsRange > 0;
            
            @observable
            bool nextPageIsEmptyForFruitsRange = false;
            
            @action
            void fruitsSetSortRange(WallShelfStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, {List<FilterStore> filterStoreList, String mask}) {
                if (fruitsSortColumnIndexRange != sortColumnIndex) {
                    fruitsSortAscRange = true;
                } else {
                    fruitsSortAscRange = !fruitsSortAscRange;
                }
            
                fruitsSortColumnIndexRange = sortColumnIndex;
                fruitsSortColumnNameRange = sortColumnName;
            
                tableService.storeSorting('TestTransientRangeWindowDecorateInputFruitsRange',
                    sortColumnIndex: fruitsSortColumnIndexRange,
                    sortColumnName: fruitsSortColumnNameRange,
                    sortAsc: fruitsSortAscRange,
                );
            
                getRangeForFruits(ownerStore, filterStoreList: filterStoreList, mask: mask).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
            }
            
            @action
            Future<List<FruitInfoStore>> getRangeForFruits(WallShelfStore ownerStore, {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) async {
                try {
                    errorMessage = null;
            
                    if(isNext == null) {
                        nextPageCounterForFruitsRange = 0;
                    }
            
                    wallShelfFruitsStoreRangeFuture = ObservableFuture(_actorRepository.testTransientRangeWallShelfRangeOfFruitsToCreate(
                        ownerStore,
                        sortColumn: fruitsSortColumnNameRange,
                        sortAscending: fruitsSortAscRange,
                        queryLimit: queryLimit ?? fruitsQueryLimit,
                        filterStoreList: filterStoreList,
                        mask: mask,
                        lastItem: isNext != null ?
                            (isNext ? fruitsStoreRangeList.last : fruitsStoreRangeList.first)
                            : null,
                        reverse: isNext != null ?
                            !isNext
                            : null,
                    ));
            
                    List<FruitInfoStore> nextItemsList = await wallShelfFruitsStoreRangeFuture;
                    if (nextItemsList.isEmpty && isNext != null) {
                        nextPageIsEmptyForFruitsRange = true;
                        return fruitsStoreRangeList;
                    }
            
                    nextPageIsEmptyForFruitsRange = false;
                    if(isNext != null) {
                        if (isNext) {
                            nextPageCounterForFruitsRange++;
                        } else {
                            nextPageCounterForFruitsRange--;
                        }
                    }
            
                    fruitsStoreRangeList.clear();
                    fruitsStoreRangeList.addAll(nextItemsList);
                    return fruitsStoreRangeList;
                } on ApiException catch (error) {
                    errorMessage = "Could not get range of fruits";
                    throw error;
                }
            }
            
    
                    
                    
                    // Fruits embedded table order
                    
                    @observable
                    int fruitsSortColumnIndex;
                    
                    @observable
                    String fruitsSortColumnName;
                    
                    @observable
                    bool fruitsSortAsc;
                    
                    @observable
                    Comparator fruitsSortCompare;
                    
                    @action
                    void fruitsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator sortCompare, WallShelfStore store) {
                        if (fruitsSortColumnIndex != sortColumnIndex) {
                            fruitsSortAsc = true;
                        } else {
                            fruitsSortAsc = !fruitsSortAsc;
                        }
                        fruitsSortColumnIndex = sortColumnIndex;
                        fruitsSortColumnName = sortColumnName;
                        fruitsSortCompare = sortCompare;
                    
                        tableService.storeSorting('TestTransientRangeWindowDecorateInputFruits',
                            sortColumnIndex: fruitsSortColumnIndex,
                            sortColumnName: fruitsSortColumnName,
                            sortAsc: fruitsSortAsc,
                        );
                    
                        store.fruits.sort(sortCompare);
                    }
                    
                    
                    
                    
                    // Fruits input page transient actions
                    
                    @action
                    Future<void> createFruits(WallShelfStore ownerStore, FruitInfoStore targetStore) async {
                        try {
                            errorMessage = null;
                            ownerStore.fruits.add(targetStore);
                        } on ApiException catch (error) {
                            errorMessage = "Could not create fruits";
                            throw error;
                        }
                    }
                    
                    @action
                    Future<void> deleteFruitsFruitInfo(FruitInfoStore targetStore, WallShelfStore ownerStore) async {
                        try {
                            errorMessage = null;
                            ownerStore.fruits.remove(targetStore);
                        } on ApiException catch (error) {
                            errorMessage = "Could not delete fruitInfo";
                            throw error;
                        }
                    }
                    
                    @action
                    Future<FruitInfoStore> updateFruitsFruitInfo(FruitInfoStore targetStore, WallShelfStore ownerStore) async {
                        try {
                            errorMessage = null;
                            return targetStore;
                        } on ApiException catch (error) {
                            errorMessage = "Could not update fruitInfo";
                            throw error;
                        }
                    }
                    
                            
    }
    


class WindowDecorateOperationInputPage extends StatefulWidget {
    static const String title = 'Form - Decorate';



    final Function operationCall;

    const WindowDecorateOperationInputPage({Key key, @required this.operationCall}) : super(key: key);

    @override
    _WindowDecorateOperationInputPageState createState() => _WindowDecorateOperationInputPageState(operationCall: operationCall);
}

class _WindowDecorateOperationInputPageState extends State<WindowDecorateOperationInputPage> {

    final WallShelfStore targetStore = WallShelfStore();

    final tableService = locator<TableService>();
    final WindowDecorateOperationInputPageStore pageStore = WindowDecorateOperationInputPageStore();
    final WindowDecorateOperationInputConfig pageConfig = WindowDecorateOperationInputConfig();
    WindowDecorateOperationInputPageActions pageActions;

    final Function operationCall;

        Future<WallShelfStore> futureTemplate;

        @override
        void initState() {
            super.initState();
            futureTemplate = pageStore.getDefaults();
        }

    _WindowDecorateOperationInputPageState({@required this.operationCall}){
        pageStore.targetStore = targetStore;
        pageStore.operationCall = operationCall;

                        /// Rangeable (table) sorting variables init with default values
                        SortSettings fruitsTableRangeSortSettings = pageStore.tableService.loadSortingUsingFallback('TestTransientRangeWindowDecorateInputFruitsRange',
                            sortColumnIndex: pageConfig.fruitsTableConfig.sortColumnIndex,
                            sortColumnName: pageConfig.fruitsTableConfig.sortColumnName,
                            sortAsc: pageConfig.fruitsTableConfig.sortAsc,
                        );
        
                        pageStore.fruitsSortColumnIndexRange = fruitsTableRangeSortSettings.sortColumnIndex; // TODO: JNG-2716
                        pageStore.fruitsSortColumnNameRange = fruitsTableRangeSortSettings.sortColumnName; // TODO: JNG-2716
                        pageStore.fruitsSortAscRange = fruitsTableRangeSortSettings.sortAsc;

        final navigation = locator<NavigationState>();
        pageActions = WindowDecorateOperationInputPageActions(navigation, targetStore, pageStore, pageConfig);

    SchedulerBinding.instance.addPostFrameCallback((_) {
            navigation.setCurrentTitle(AppLocalizations.of(context).lookUpValue(context, WindowDecorateOperationInputPage.title));
            navigation.setCurrentPageActions(pageActions);
        });
    }
    

    var inputWidgetKeyMap = {
        'size' : GlobalKey(),
    };

    @override
    Widget build(BuildContext context) {

        LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
            if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
                return getWindowDecorateOperationInputMobilePage(context, targetStore
                    , pageStore
                    , pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
                return getWindowDecorateOperationInputTabletPage(context, targetStore
                    , pageStore
                    , pageConfig, inputWidgetKeyMap);
            }
            if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
                return getWindowDecorateOperationInputDesktopPage(context, targetStore
                    , pageStore
                    , pageConfig, inputWidgetKeyMap);
            }
            return getWindowDecorateOperationInputDesktopPage(context, targetStore
                , pageStore
                , pageConfig, inputWidgetKeyMap);
        });

            return FutureBuilder<WallShelfStore>(
                future: futureTemplate,
                builder: (context, snapshot) {
                    if (snapshot.hasError) {
                        return Text("${snapshot.error}");
                    } else if (snapshot.hasData) {
                        targetStore.updateWith(snapshot.data);
                        return layout;
                    }
                return Column(
                    children: [
                        JudoLoadingProgress()
                    ]
                );
                },
            );
    }
}
