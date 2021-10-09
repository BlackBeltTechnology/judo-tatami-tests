
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientRange::Actor
// Container: desktop

part of actor.ui.pages.actor.windows.view;


Widget getActorWindowsViewDesktopPage(BuildContext context, WindowStore targetStore, ActorWindowsViewPageStore pageStore
        , ActorWindowsViewConfig pageConfig) {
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
                                    row: 3.1428571428571432,
                                    children: [

                                        JudoColumn(
                                                
                                                
                                                
                                                col: 12.0,
                                                row: 3.0,
                                                card: true,
                                                
                                                
                                                frameMargin: EdgeInsets.only(top: 4.0, bottom: 4.0, left: 4.0, right: 4.0),
                                                children: [

                                        JudoColumn(
                                                
                                                
                                                
                                                col: 12.0,
                                                row: 3.0,
                                                
                                                children: [

                                        JudoRow(
                                                
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                    JudoSpacer(
                                                        col: 4.0,
                                                        
                                                    ),
                                                    

                                                    Observer(
                                                        builder: (_) => JudoInputText(
                                                            key: UniqueKey(),
                                                            col: 4.0,
                                                            
                                                            maxLength: 255 ?? 250,
                                                            readOnly: true,
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'City'),
                                                            icon: Icon(getIconByString('text_fields')),
                                                            inCard: true,
                                                            initialValue: targetStore.city,
                                                        )
                                                    ),
                                                    
                                                    
                                                    JudoSpacer(
                                                        col: 4.0,
                                                        
                                                    ),
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                    JudoSpacer(
                                                        col: 4.0,
                                                        
                                                    ),
                                                    

                                                    Observer(
                                                        builder: (_) => JudoNumericInput(
                                                            key: UniqueKey(),
                                                            col: 4.0,
                                                            
                                                            inCard: true,
                                                            readOnly: true,
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Sum'),
                                                            icon: Icon(getIconByString('dialpad')),
                                                            initialValue: targetStore.sum?.toString(),
                                                        )
                                                    ),
                                                    
                                                    
                                                    JudoSpacer(
                                                        col: 4.0,
                                                        
                                                    ),
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [
                                                    
                                                    JudoSpacer(
                                                        col: 4.0,
                                                        
                                                    ),
                                                    
                                                    
                                                            
                                                            Observer(
                                                                builder: (_) =>
                                                                JudoButton
                                                                    (
                                                                        loadingState: pageStore.decorateLoadingState,
                                                                    
                                                                    col: 4.0,
                                                                    disabled: pageStore.pageState.disabledByLoading || false
                                                                        
                                                                                    
            
            
            
,
                                                                            onPressed:
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                            
                                                                                                                                                                () async {
                                                                                        var ret = await navigation.open(Routes.windowDecorateOperationInputPage,
                                                                                            arguments: WindowDecorateOperationInputPageArguments(
                                                                                                operationCall: (WallShelfStore input, WindowDecorateOperationInputPageStore inputPageStore) async {
                                                                                                    bool callSuccessful = true;
                                                                                        
                                                                                        
                                                                                        
                                                                                                    await pageStore.testTransientRangeWindowDecorate(input, targetStore)
                                                                                                        .catchError((error) {
                                                                                                            ErrorHandler.showErrorSnack(context, error.message, validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                                                                                            callSuccessful = false;
                                                                                                        });
                                                                                                    return callSuccessful;
                                                                                                }
                                                                                            )
                                                                                        );
                                                                                        
                                                                                        
                                                                                            if (ret != null) {
                                                                                                await pageStore.refreshWindow(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                            }
                                                                                }
,
                                                            
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'decorate'),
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
