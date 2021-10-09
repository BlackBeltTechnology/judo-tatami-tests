
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientRange::Actor
// Container: mobile

part of actor.ui.pages.wall_shelf.fruits.view;


Widget getWallShelfFruitsViewMobilePage(BuildContext context, FruitInfoStore targetStore, WallShelfStore ownerStore, WallShelfFruitsViewPageStore pageStore
        , WallShelfFruitsViewConfig pageConfig) {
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
                                    col: 4.0,
                                    row: 2.0,
                                    children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 4.0,
                                                row: 2.0,
                                                
                                                children: [

                                        JudoColumn(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                
                                                
                                                col: 4.0,
                                                row: 2.0,
                                                
                                                children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 4.0,
                                                row: 1.0,
                                                
                                                children: [

                                                    Observer(
                                                        builder: (_) => JudoInputText(
                                                            key: UniqueKey(),
                                                            col: 4.0,
                                                            
                                                            maxLength: 255 ?? 250,
                                                            readOnly: true,
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Type'),
                                                            icon: Icon(getIconByString('text_fields')),
                                                            
                                                            initialValue: targetStore.type,
                                                        )
                                                    ),
                                                    
                                                ],
                                            ),
                                        

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 4.0,
                                                row: 1.0,
                                                
                                                children: [

                                                    Observer(
                                                        builder: (_) => JudoNumericInput(
                                                            key: UniqueKey(),
                                                            col: 4.0,
                                                            
                                                            
                                                            readOnly: true,
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Quantity'),
                                                            icon: Icon(getIconByString('dialpad')),
                                                            initialValue: targetStore.quantity?.toString(),
                                                        )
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
