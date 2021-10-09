
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestUpdateAction::Employee
// Container: desktop

part of employee.ui.pages.contract_for_action.contract_aggregation.update;


Widget getContractForActionContractAggregationUpdateDesktopPage(BuildContext context, ContractInfoStore targetStore, ContractForActionContractAggregationUpdatePageStore pageStore, ContractForActionContractAggregationUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                    row: 1.0,
                                    children: [

                                        JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                
                                                
                                                col: 12.0,
                                                row: 1.0,
                                                
                                                children: [

                                                    Observer(
                                                        builder: (_) => JudoInputText(
                                                            key: inputWidgetKeyMap['topic'],
                                                            errorMessage: pageStore.validationAttributeErrorMessageMap['topic'].message,
                                                            col: 4.0,
                                                            
                                                            maxLength: 255 ?? 250,
                                                            
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Topic'),
                                                            icon: Icon(getIconByString('text_fields')),
                                                            
                                                            initialValue: targetStore.topic,
                                                            
                                                            onChanged: (value) => targetStore.setTopic(value.toString()),
                                                                onBlur: () {
                                                                    if (pageConfig.postTopicChanged != null) {
                                                                        pageConfig.postTopicChanged(targetStore.topic, pageStore: pageStore, targetStore: targetStore);
                                                                    }
                                                                },
                                                        )
                                                    ),
                                                    
                                                    
                                                    JudoSpacer(
                                                        col: 8.0,
                                                        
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
