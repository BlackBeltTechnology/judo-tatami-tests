
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.contract_aggregation.update;

class ContractForActionContractAggregationUpdatePageActions extends PageActions {

    NavigationState navigation;

        
            final ContractInfoStore targetStore;
            final ContractForActionContractAggregationUpdatePageStore pageStore;
            final ContractForActionContractAggregationUpdateConfig pageConfig;
        
            ContractForActionContractAggregationUpdatePageActions(this.navigation, this.targetStore, this.pageStore, this.pageConfig);

    List<Widget> getActions(BuildContext context) {
        List<Widget> list = [];

        list.add(JudoAppBarButton(
            loadingState: pageStore.saveEditActionLoadingState,
            label: AppLocalizations.of(context).lookUpValue(context, 'Save'),
            icon: Icon(getIconByString('save')),
            disabled: pageStore.pageState.disabledByLoading || false
                        
            
            
            
,
            padding: EdgeInsets.symmetric(horizontal: 8.0),
                onPressed:

                                        () async {
                        var res = await pageStore.validate(targetStore)
                            .catchError((error) => ErrorHandler.showErrorSnack(
                                context,
                                error.message,
                                validationAttributeErrorMessageMap: pageStore.validationAttributeErrorMessageMap
                            ));
                        if (res != null) {
                            navigation.close(targetStore);
                        }
                    }
,










        ));
        if (pageConfig.extendActions != null) {
            return pageConfig.extendActions(list,
                context: context,
                navigation: navigation,
                pageStore: pageStore,
                    targetStore: targetStore,
            );
        }

        return list;
    }

    Widget getBackIcon(BuildContext context) {
        return JudoAppBarButton(
            padding: EdgeInsets.only(right: 8.0),
            icon: Icon(getIconByString('arrow_back'), color: Theme.of(context).colorScheme.secondary, size: 28,),
            label: null,
            outlined: true,
            onPressed: () {
    if (pageConfig.backAction != null) {
        pageConfig.backAction(navigation: navigation, pageStore: pageStore);
    } else {
        navigation.close();
    }
}
,
            disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
        );
    }
}
