
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestUpdateAction::Employee
// Container: desktop

part of employee.ui.pages.contract_for_action.contracts2.table;


Widget getContractForActionContracts2TableDesktopPage(BuildContext context, ContractForActionStore ownerStore, ContractForActionContracts2TablePageStore pageStore
        , ContractForActionContracts2TableConfig pageConfig) {
    final navigation = locator<NavigationState>();
    final tabService = locator<TabService>();

    return Scrollbar(
        isAlwaysShown: true,
        child: CustomScrollView(
            slivers: [
                SliverFillRemaining(
                    hasScrollBody: false,
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                            Observer(
                                builder: (_) => JudoColumn(
                                    col: 12.0,
                                    row: 12.0 + pageStore.getPlusRowSize,
                                    children: [

                                        Observer(
                                            builder: (_) => JudoColumn(
                                                
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                
                                                col: 12.0,
                                                row: 12.0 + pageStore.getPlusRowSize,
                                                
                                                children: [
                                                    
                                                    // ASSOCIATION TABLE
                                                    
                                                    Observer(
                                                        builder: (_) => JudoColumn(
                                                            col: 1,
                                                            row: pageStore.getPlusRowSize as double,
                                                            children: getInputFilterWidgetsForTablePage(context, pageStore.availableFilterList, pageStore.pageMaxCol, () => pageStore.getContracts2(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message)), pageStore.filtersHorizontalOrientation, pageStore.pageState),
                                                        ),
                                                    ),
                                                    // ignore: missing_return
                                                    Observer(builder: (_) {
                                                        switch(pageStore.contractForActionContracts2StoreFuture.status){
                                                            case FutureStatus.pending:
                                                                return JudoLoadingProgress();
                                                            case FutureStatus.rejected:
                                                                return Container();
                                                            case FutureStatus.fulfilled:
                                                                var dataInfo = TestUpdateActionContractForActionContracts2TableTableDesktopTable(context, disabled: false);
                                                                return JudoTable(
                                                                    key: UniqueKey(),
                                                                        disabled: pageStore.pageState.disabledByLoading,
                                                                    col: 12.0,
                                                                    row: 12.0 - 1,
                                                                    
                                                                    dataInfo: dataInfo,
                                                                    rowList: ownerStore.contracts2,
                                                                        sortAscending: pageStore.contracts2SortAsc,
                                                                        sortColumnIndex: pageStore.contracts2SortColumnIndex,
                                                                        onSort: (int columnIndex, bool asc) {
                                                                            pageStore.contracts2SetSort(
                                                                                ownerStore,
                                                                                context,
                                                                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                                                columnIndex,
                                                                                asc,
                                                                            );
                                                                        },
                                                                            navigateToViewPageAction: pageConfig.contracts2TableConfig.rowClickNavigate ? (element) async {
                                                                                if (element != null) {
                                                                                    await navigation.open(Routes.contractForActionContracts2ViewPage,
                                                                                        arguments: ContractForActionContracts2ViewPageArguments(ownerStore: ownerStore, targetStore: element));
                                                                                        pageStore.getContracts2(ownerStore)
                                                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
                                                                            } : null,
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                                            navigateToEditPageAction: (element) async {
                                                                                ContractInfoStore cloned = ContractInfoStore.clone(element);
                                                                                var res = await navigation.open(Routes.contractForActionContracts2UpdatePage,
                                                                                    arguments: ContractForActionContracts2UpdatePageArguments(targetStore: cloned));
                                                                                if (res != null) {
                                                                                    await pageStore.updateContractInfo(ownerStore, cloned)
                                                                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
                                                                            },
                                                    
                                                    
                                                    
                                                                );
                                                        }
                                                    }),
                                                    Padding(
                                                        padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                                                        child: Row(
                                                            children: [
                                                                Padding(
                                                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                    child: Observer(
                                                                        builder: (_) => Text(
                                                                            ownerStore.contracts2.length != 0 ?
                                                                            '${pageStore.pageTableItemsRangeStart} - ${pageStore.pageTableItemsRangeStart - 1 + ownerStore.contracts2.length }'
                                                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.previousButtonEnable && !pageStore.pageState.disabledByLoading ?
                                                                                () async {
                                                                                    await pageStore.getContracts2(ownerStore, isNext: false);
                                                                                } : null,
                                                                            child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.nextButtonEnable && !pageStore.pageState.disabledByLoading ?
                                                                                () async {
                                                                                    await pageStore.getContracts2(ownerStore, isNext: true);
                                                                                } : null,
                                                                            child: Text(AppLocalizations.of(context).lookUpValue(context, 'Next')),
                                                                        ),
                                                                    ),
                                                                ),
                                                            ],
                                                        ),
                                                    ),
                                                    
                                                    
                                                ],
                                            ),
                                        ),
                                        
                                    ],
                                ),
                            ),
                        ]
                    ),
                )
            ]
        ),
    );
}
