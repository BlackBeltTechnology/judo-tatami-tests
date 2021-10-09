
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.employee.contract_for_action.view;


typedef EmployeeContractForActionViewPageBackAction = Future<void> Function({
    NavigationState navigation,
    EmployeeContractForActionViewPageStore pageStore,
});

typedef EmployeeContractForActionViewPageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    EmployeeContractForActionViewPageStore pageStore,
        ContractForActionStore targetStore,
});

