
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.partners.view;


typedef ContractForActionPartnersViewPageBackAction = Future<void> Function({
    NavigationState navigation,
    ContractForActionPartnersViewPageStore pageStore,
});

typedef ContractForActionPartnersViewPageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ContractForActionPartnersViewPageStore pageStore,
ContractForActionStore ownerStore,
        PartnerInfoStore targetStore,
});

