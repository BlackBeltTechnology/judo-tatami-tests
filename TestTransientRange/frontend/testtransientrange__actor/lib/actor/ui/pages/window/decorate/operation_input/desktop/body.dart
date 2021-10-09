
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientRange::Actor
// Container: desktop

part of actor.ui.pages.window.decorate.operation_input;


Widget getWindowDecorateOperationInputDesktopPage(BuildContext context, WallShelfStore targetStore
        , WindowDecorateOperationInputPageStore pageStore
        , WindowDecorateOperationInputConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    row: 6.0,
                                    children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 6.0,
                                                
                                                children: [

                                        JudoColumn(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                
                                                
                                                col: 12.0,
                                                row: 6.0,
                                                
                                                children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [

                                                    
                                                    Observer(
                                                        builder: (_) => JudoComboBox<TypesSize>(
                                                            key: inputWidgetKeyMap['size'],
                                                            errorMessage: pageStore.validationAttributeErrorMessageMap['size'].message,
                                                            col: 4.0,
                                                            
                                                            icon: Icon(getIconByString('list')),
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Size'),
                                                            
                                                            
                                                            
                                                            items: TypesSize.values,
                                                            value: targetStore.size,
                                                            onChanged: (value) {
                                                                targetStore.setSize(value);
                                                                    if (pageConfig.postSizeChanged != null) {
                                                                        pageConfig.postSizeChanged(targetStore.size, pageStore: pageStore, targetStore: targetStore);
                                                                    }
                                                            },
                                                            dropdownMenuShow: (value) => new DropdownMenuItem<TypesSize>(
                                                                value: value,
                                                                child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))
                                                            ),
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
                                                row: 4.0,
                                                
                                                children: [

                                        JudoColumn(
                                                
                                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                                
                                                col: 12.0,
                                                row: 4.0,
                                                
                                                children: [
                                                    
                                                    JudoLabel(
                                                        col: 12.0,
                                                        
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Fruits'),
                                                        
                                                        icon: Icon(getIconByString('table_rows')),
                                                        iconMargin: 4.0,
                                                    ),
                                                    
                                                    
                                                    // AGGREGATION TABLE

                                                    Observer(builder: (_) {
                                                        var dataInfo = TestTransientRangeWindowDecorateInputFruitsDesktopTable(context, disabled: true);
                                                        return JudoTable(
                                                            key: UniqueKey(),
                                                                disabled: true,
                                                            col: 12.0,
                                                            row: 3.0 - 1,
                                                            
                                                            dataInfo: dataInfo,
                                                            rowList: pageStore.fruitsTablePagingList,
                                                                sortAscending: pageStore.fruitsSortAsc,
                                                                sortColumnIndex: pageStore.fruitsSortColumnIndex,
                                                                sortInitially: true,
                                                                onSort: (int columnIndex, bool asc) {
                                                                  pageStore.fruitsSetSort(
                                                                    context,
                                                                    dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                                    columnIndex,
                                                                    asc,
                                                                    WindowDecorateOperationInputPageStoreSortComparator.getFruitsSortComparator(columnIndex, asc),
                                                                    targetStore
                                                                  );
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
                                                                            pageStore.fruitsTableItemsRangeEnd != 0 ?
                                                                            '${pageStore.fruitsTableItemsRangeStart} - ${pageStore.fruitsTableItemsRangeEnd}'
                                                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.fruitsTablePreviousEnable ? () async {
                                                                                pageStore.fruitsTablePreviousPage();
                                                                            } : null,
                                                                            child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.fruitsTableNextEnable ? () async {
                                                                                pageStore.fruitsTableNextPage();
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
                                                                        loadingState: pageStore.actionButtonLoadingState,
                                                                    
                                                                    col: 4.0,
                                                                    disabled: pageStore.pageState.disabledByLoading || false
                                                                        
                                                                                    
            
            
            
,
                                                                            onPressed:
                                                            
                                                            
                                                                                                                                                                () async {
                                                                                    if (pageConfig.operationCall != null) {
                                                                                            await pageConfig.operationCall(
                                                                                                navigation: navigation,
                                                                                                targetStore: targetStore,
                                                                                                pageStore:pageStore,
                                                                                            );
                                                                                    } else {
                                                                                        bool success = await pageStore.operationCall(targetStore, pageStore);
                                                                                        if (success) {
                                                                                            if (pageConfig.operationCallSuccess != null) {
                                                                                                await pageConfig.operationCallSuccess(
                                                                                                navigation: navigation,
                                                                                                targetStore: targetStore,
                                                                                                pageStore:pageStore,
                                                                                            );
                                                                                            } else {
                                                                                                navigation.close(true); // must send back true to view page to trigger refresh if the operation call is successful
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
,
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'submit'),
                                                                    icon: Icon(getIconByString('save')),
                                                                )
                                                            ),
                                                            
                                                    
                                                    
                                                            
                                                            Observer(
                                                                builder: (_) =>
                                                                JudoButton
                                                                    (
                                                                    
                                                                    col: 4.0,
                                                                    disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0
                                                                        
                                                                                    
            
            
            
,
                                                                            onPressed:
                                                            
                                                            
                                                            
                                                                                () {
    if (pageConfig.backAction != null) {
        pageConfig.backAction(navigation: navigation, pageStore: pageStore);
    } else {
        navigation.close();
    }
}
,
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'cancel'),
                                                                    icon: Icon(getIconByString('arrow_back')),
                                                                )
                                                            ),
                                                            
                                                    
                                                    
                                                    JudoSpacer(
                                                        col: 4.0,
                                                        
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
