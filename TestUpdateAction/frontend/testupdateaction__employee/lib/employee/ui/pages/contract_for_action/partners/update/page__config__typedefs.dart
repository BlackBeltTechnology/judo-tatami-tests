
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.partners.update;


typedef ContractForActionPartnersUpdatePageBackAction = Future<void> Function({
    NavigationState navigation,
    ContractForActionPartnersUpdatePageStore pageStore,
});

typedef ContractForActionPartnersUpdatePageExtendActions = List<Widget> Function(List<Widget> originalListOfActions, {
    BuildContext context,
    NavigationState navigation,
    ContractForActionPartnersUpdatePageStore pageStore,
        PartnerInfoStore targetStore,
});

        typedef ContractForActionPartnersUpdatePostNameChanged = Function(dynamic value, {
            ContractForActionPartnersUpdatePageStore pageStore,
            PartnerInfoStore targetStore
        });

