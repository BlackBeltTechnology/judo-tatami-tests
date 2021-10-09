
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.contract_aggregation.update;


typedef ContractForActionContractAggregationUpdatePageBackAction = Future<void> Function({
    NavigationState navigation,
    ContractForActionContractAggregationUpdatePageStore pageStore,
});

typedef ContractForActionContractAggregationUpdatePageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ContractForActionContractAggregationUpdatePageStore pageStore,
        ContractInfoStore targetStore,
});

        typedef ContractForActionContractAggregationUpdatePostTopicChanged = Function(dynamic value, {
            ContractForActionContractAggregationUpdatePageStore pageStore,
            ContractInfoStore targetStore
        });

