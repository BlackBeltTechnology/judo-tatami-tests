
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestUpdateAction::Employee
// Container: desktop

part of employee.ui.pages.contract_for_action.contract_reference.table;


Widget getContractForActionContractReferenceTableDesktopPage(BuildContext context, ContractForActionStore ownerStore, ContractForActionContractReferenceTablePageStore pageStore
        , ContractForActionContractReferenceTableConfig pageConfig) {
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
                                    row: 2.0 + pageStore.getPlusRowSize,
                                    children: [

                                        Observer(
                                            builder: (_) => JudoColumn(
                                                
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                
                                                col: 12.0,
                                                row: 2.0 + pageStore.getPlusRowSize,
                                                
                                                children: [
                                                    
                                                    // ASSOCIATION TABLE
                                                    
                                                    Observer(
                                                        builder: (_) => JudoColumn(
                                                            col: 1,
                                                            row: pageStore.getPlusRowSize as double,
                                                            children: getInputFilterWidgetsForTablePage(context, pageStore.availableFilterList, pageStore.pageMaxCol, () => pageStore.getContractReference(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message)), pageStore.filtersHorizontalOrientation, pageStore.pageState),
                                                        ),
                                                    ),
                                                    // ignore: missing_return
                                                    Observer(builder: (_) {
                                                        switch(pageStore.contractForActionContractReferenceStoreFuture.status){
                                                            case FutureStatus.pending:
                                                                return JudoLoadingProgress();
                                                            case FutureStatus.rejected:
                                                                return Container();
                                                            case FutureStatus.fulfilled:
                                                                var dataInfo = TestUpdateActionContractForActionContractReferenceTableTableDesktopTable(context, disabled: false);
                                                                return JudoTable(
                                                                    key: UniqueKey(),
                                                                        disabled: pageStore.pageState.disabledByLoading,
                                                                    col: 12.0,
                                                                    
                                                                    
                                                                    dataInfo: dataInfo,
                                                                    rowList: [ownerStore.contractReference].asObservable(),
                                                                            navigateToViewPageAction: pageConfig.contractReferenceTableConfig.rowClickNavigate ? (element) async {
                                                                                if (element != null) {
                                                                                    await navigation.open(Routes.contractForActionContractReferenceViewPage,
                                                                                        arguments: ContractForActionContractReferenceViewPageArguments(ownerStore: ownerStore, targetStore: element));
                                                                                        pageStore.getContractReference(ownerStore)
                                                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
                                                                            } : null,
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                                            navigateToEditPageAction: (element) async {
                                                                                ContractInfoStore cloned = ContractInfoStore.clone(element);
                                                                                var res = await navigation.open(Routes.contractForActionContractReferenceUpdatePage,
                                                                                    arguments: ContractForActionContractReferenceUpdatePageArguments(targetStore: cloned));
                                                                                if (res != null) {
                                                                                    await pageStore.updateContractInfo(ownerStore, cloned)
                                                                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
                                                                            },
                                                    
                                                    
                                                    
                                                                );
                                                        }
                                                    }),
                                                    
                                                    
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
