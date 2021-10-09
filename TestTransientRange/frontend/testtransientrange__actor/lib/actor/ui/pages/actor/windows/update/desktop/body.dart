
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientRange::Actor
// Container: desktop

part of actor.ui.pages.actor.windows.update;


Widget getActorWindowsUpdateDesktopPage(BuildContext context, WindowStore targetStore, ActorWindowsUpdatePageStore pageStore, ActorWindowsUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                                            key: inputWidgetKeyMap['city'],
                                                            errorMessage: pageStore.validationAttributeErrorMessageMap['city'].message,
                                                            col: 4.0,
                                                            
                                                            maxLength: 255 ?? 250,
                                                            
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'City'),
                                                            icon: Icon(getIconByString('text_fields')),
                                                            inCard: true,
                                                            initialValue: targetStore.city,
                                                            
                                                            onChanged: (value) => targetStore.setCity(value.toString()),
                                                                onBlur: () {
                                                                    if (pageConfig.postCityChanged != null) {
                                                                        pageConfig.postCityChanged(targetStore.city, pageStore: pageStore, targetStore: targetStore);
                                                                    }
                                                                },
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
                                                            key: inputWidgetKeyMap['sum'],
                                                            errorMessage: pageStore.validationAttributeErrorMessageMap['sum'].message,
                                                            col: 4.0,
                                                            
                                                            inCard: true,
                                                            
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Sum'),
                                                            icon: Icon(getIconByString('dialpad')),
                                                            initialValue: targetStore.sum?.toString(),
                                                            
                                                            onChanged: (value) => targetStore.setSum(int.parse(value)),
                                                                onBlur: () {
                                                                    if (pageConfig.postSumChanged != null) {
                                                                        pageConfig.postSumChanged(targetStore.sum, pageStore: pageStore, targetStore: targetStore);
                                                                    }
                                                                },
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
                                                                    disabled: pageStore.pageState.disabledByLoading || true
                                                                        
                                                                                    
            
            
            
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
