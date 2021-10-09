
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestUpdateAction::Employee
// Container: desktop

part of employee.ui.pages.employee.contract_for_action.view;


Widget getEmployeeContractForActionViewDesktopPage(BuildContext context, ContractForActionStore targetStore, EmployeeContractForActionViewPageStore pageStore
        , EmployeeContractForActionViewConfig pageConfig) {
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
                            JudoColumn(
                                    col: 12.0,
                                    row: 9.0,
                                    children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 9.0,
                                                
                                                children: [

                                        JudoColumn(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                
                                                
                                                col: 12.0,
                                                row: 9.0,
                                                
                                                children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [

                                                    Observer(
                                                        builder: (_) => JudoInputText(
                                                            key: UniqueKey(),
                                                            col: 4.0,
                                                            
                                                            maxLength: 255 ?? 250,
                                                            readOnly: true,
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Topic'),
                                                            icon: Icon(getIconByString('text_fields')),
                                                            
                                                            initialValue: targetStore.topic,
                                                        )
                                                    ),
                                                    
                                                    
                                                    JudoSpacer(
                                                        col: 8.0,
                                                        
                                                    ),
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                            
                                                            Observer(
                                                                builder: (_) =>
                                                                JudoButton
                                                                    (
                                                                    
                                                                    col: 12.0,
                                                                    disabled: pageStore.pageState.disabledByLoading || false
                                                                         || targetStore.contractReference == null
                                                                                    
            
            
            
,
                                                                            onPressed:
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                                                                                                                                () async {
                                                                                            var response = await navigation.open(Routes.contractForActionContractReferenceViewPage,
                                                                                            arguments: ContractForActionContractReferenceViewPageArguments(ownerStore: targetStore, targetStore: targetStore.contractReference));
                                                                                                if (response != null) {
                                                                                                    pageStore.refreshContractForAction(targetStore)
                                                                                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                                }
                                                                                }
                                                                                
,
                                                            
                                                            
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Contract Reference'),
                                                                    icon: Icon(getIconByString('table_rows')),
                                                                )
                                                            ),
                                                            
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                    // AGGREGATION LINK

                                                    Observer(builder: (_) {
                                                        return JudoLink(
                                                    
                                                                label: AppLocalizations.of(context).lookUpValue(context, 'Contract Aggregation'),
                                                    
                                                                icon: Icon(getIconByString('table_rows')),
                                                    
                                                    
                                                                disabled: pageStore.pageState.disabledByLoading,
                                                    
                                                            readOnly: true,
                                                    
                                                            
                                                    
                                                            col: 12.0,
                                                            
                                                            formatter: (element) {
                                                                if (element == null) return '';
                                                                var ret = '';
                                                                        if (element.topic != null) {
                                                                            if (ret.length > 0) ret = ret + ' - ';
                                                                            ret = ret + (
            element.topic != null ? element.topic.toString() : ''

);
                                                                        }
                                                                return ret;
                                                            },
                                                    
                                                            data: targetStore.contractAggregation,
                                                            actions: [
                                                                        targetStore.contractAggregation != null ?
                                                                            IconButton(
                                                                                icon: Icon(
                                                                                    Icons.visibility,
                                                                                ),
                                                                                onPressed: 
                                                                                    pageStore.pageState.disabledByLoading ? null :
                                                                                    () async {
                                                                                            var response = await navigation.open(Routes.contractForActionContractAggregationViewPage,
                                                                                                arguments: ContractForActionContractAggregationViewPageArguments(ownerStore: targetStore, targetStore: targetStore.contractAggregation));
                                                                                                if (response != null) {
                                                                                                    pageStore.refreshContractForAction(targetStore)
                                                                                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                                }
                                                                                        }
                                                                            ) : null,
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                                        (targetStore.contractAggregation != null && targetStore.contractAggregation.internal__updatable) ?
                                                                            IconButton(
                                                                                icon: Icon(
                                                                                    Icons.edit,
                                                                                ),
                                                                                onPressed: 
                                                                                pageStore.pageState.disabledByLoading ? null :
                                                                                    () async {
                                                                                            pageStore.pageState.disabledByLoading = true;
                                                                                            ContractInfoStore cloned = ContractInfoStore.clone(targetStore.contractAggregation);
                                                                                            var res = await navigation.open(Routes.contractForActionContractAggregationUpdatePage,
                                                                                                arguments: ContractForActionContractAggregationUpdatePageArguments(targetStore: cloned));
                                                                                            if (res != null) {
                                                                                                await pageStore.updateContractAggregationContractInfo(cloned, targetStore)
                                                                                                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                            }
                                                                                            pageStore.pageState.disabledByLoading = false;
                                                                                        }
                                                                            ) : null,
                                                    
                                                    
                                                    
                                                    
                                                            ],
                                                        );
                                                    }),
                                                    
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                            
                                                            Observer(
                                                                builder: (_) =>
                                                                JudoButton
                                                                    (
                                                                    
                                                                    col: 12.0,
                                                                    disabled: pageStore.pageState.disabledByLoading || false
                                                                        
                                                                                    
            
            
            
,
                                                                            onPressed:
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                                                                                                                                () async {
                                                                                        await navigation.open(Routes.contractForActionContracts2TablePage,
                                                                                        arguments: ContractForActionContracts2TablePageArguments(ownerStore: targetStore));
                                                                                }
                                                                                
,
                                                            
                                                            
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Contracts 2'),
                                                                    icon: Icon(getIconByString('table_rows')),
                                                                )
                                                            ),
                                                            
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 4.0,
                                                
                                                children: [

                                        JudoColumn(
                                                
                                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                                
                                                col: 12.0,
                                                row: 4.0,
                                                
                                                children: [
                                                    
                                                    JudoLabel(
                                                        col: 12.0,
                                                        
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Partners'),
                                                        
                                                        icon: Icon(getIconByString('table_rows')),
                                                        iconMargin: 4.0,
                                                    ),
                                                    
                                                    
                                                    // AGGREGATION TABLE

                                                    Observer(builder: (_) {
                                                        var dataInfo = TestUpdateActionEmployeeContractForActionViewPartnersDesktopTable(context, disabled: false);
                                                        return JudoTable(
                                                            key: UniqueKey(),
                                                                disabled: pageStore.pageState.disabledByLoading,
                                                            col: 12.0,
                                                            row: 3.0 - 1,
                                                            
                                                            dataInfo: dataInfo,
                                                            rowList: pageStore.partnersTablePagingList,
                                                                sortAscending: pageStore.partnersSortAsc,
                                                                sortColumnIndex: pageStore.partnersSortColumnIndex,
                                                                sortInitially: true,
                                                                onSort: (int columnIndex, bool asc) {
                                                                  pageStore.partnersSetSort(
                                                                    context,
                                                                    dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                                    columnIndex,
                                                                    asc,
                                                                    EmployeeContractForActionViewPageStoreSortComparator.getPartnersSortComparator(columnIndex, asc),
                                                                    targetStore
                                                                  );
                                                                },
                                                                    navigateToViewPageAction: pageConfig.partnersTableConfig.rowClickNavigate ? (element) async {
                                                                        if (element != null) {
                                                                            await navigation.open(Routes.contractForActionPartnersViewPage,
                                                                                arguments: ContractForActionPartnersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                                                pageStore.refreshContractForAction(targetStore)
                                                                                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                        }
                                                                    } : null,
                                                    
                                                    
                                                    
                                                    
                                                    
                                                                    navigateToEditPageAction: (element) async {
                                                                        pageStore.pageState.disabledByLoading = true;
                                                                        PartnerInfoStore cloned = PartnerInfoStore.clone(element);
                                                                        var res = await navigation.open(Routes.contractForActionPartnersUpdatePage,
                                                                            arguments: ContractForActionPartnersUpdatePageArguments(targetStore: cloned));
                                                                        if (res != null) {
                                                                            await pageStore.updatePartnersPartnerInfo(cloned, targetStore)
                                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                        }
                                                                        pageStore.pageState.disabledByLoading = false;
                                                                    },
                                                    
                                                    
                                                    
                                                        );
                                                    }),
                                                    Padding(
                                                        padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                                                        child: Row(
                                                            children: [
                                                                Padding(
                                                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                    child: Observer(
                                                                        builder: (_) => Text(
                                                                            pageStore.partnersTableItemsRangeEnd != 0 ?
                                                                            '${pageStore.partnersTableItemsRangeStart} - ${pageStore.partnersTableItemsRangeEnd}'
                                                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.partnersTablePreviousEnable ? () async {
                                                                                pageStore.partnersTablePreviousPage();
                                                                            } : null,
                                                                            child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.partnersTableNextEnable ? () async {
                                                                                pageStore.partnersTableNextPage();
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
                                        
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                            
                                                            Observer(
                                                                builder: (_) =>
                                                                JudoButton
                                                                    (
                                                                        loadingState: pageStore.actionLoadingState,
                                                                    
                                                                    col: 4.0,
                                                                    disabled: pageStore.pageState.disabledByLoading || false
                                                                        
                                                                                    
            
            
            
,
                                                                            onPressed:
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                                                                                                                                () async {
                                                                                        
                                                                                        
                                                                                            await pageStore.testUpdateActionContractForActionAction()
                                                                                                .whenComplete(() => judoAlert(
                                                                                                    context: context,
                                                                                                    title: AppLocalizations.of(context).lookUpValue(context, 'Successful operation'),
                                                                                                    text: '${AppLocalizations.of(context).lookUpValue(context, 'Action')} ${AppLocalizations.of(context).lookUpValue(context, 'called successfully')}.'
                                                                                                ))
                                                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                                await pageStore.refreshContractForAction(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
,
                                                            
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Action'),
                                                                )
                                                            ),
                                                            
                                                    
                                                    
                                                    JudoSpacer(
                                                        col: 8.0,
                                                        
                                                    ),
                                                    
                                                ],
                                            ),
                                        
                                                ],
                                            ),
                                        
                                                ],
                                            ),
                                        
                                    ],
                                ),
                        ]
                    ),
                )
            ]
        ),
    );
}
