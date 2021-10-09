
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.contract_reference.view;


typedef ContractForActionContractReferenceViewPageBackAction = Future<void> Function({
    NavigationState navigation,
    ContractForActionContractReferenceViewPageStore pageStore,
});

typedef ContractForActionContractReferenceViewPageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ContractForActionContractReferenceViewPageStore pageStore,
ContractForActionStore ownerStore,
        ContractInfoStore targetStore,
});

