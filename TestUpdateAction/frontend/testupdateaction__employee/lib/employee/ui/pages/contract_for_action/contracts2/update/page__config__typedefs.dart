
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.contracts2.update;


typedef ContractForActionContracts2UpdatePageBackAction = Future<void> Function({
    NavigationState navigation,
    ContractForActionContracts2UpdatePageStore pageStore,
});

typedef ContractForActionContracts2UpdatePageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ContractForActionContracts2UpdatePageStore pageStore,
        ContractInfoStore targetStore,
});

        typedef ContractForActionContracts2UpdatePostTopicChanged = Function(dynamic value, {
            ContractForActionContracts2UpdatePageStore pageStore,
            ContractInfoStore targetStore
        });

