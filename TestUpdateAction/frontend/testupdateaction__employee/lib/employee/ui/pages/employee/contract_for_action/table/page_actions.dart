
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.employee.contract_for_action.table;

class EmployeeContractForActionTablePageActions extends PageActions {

    NavigationState navigation;

        
            final EmployeeContractForActionTablePageStore pageStore;
            final EmployeeContractForActionTableConfig pageConfig;
        
            EmployeeContractForActionTablePageActions(this.navigation, this.pageStore, this.pageConfig);

    List<Widget> getActions(BuildContext context) {
        List<Widget> list = [];

        list.add(JudoAppBarButton(
            loadingState: pageStore.refreshActionLoadingState,
            label: AppLocalizations.of(context).lookUpValue(context, 'Refresh'),
            icon: Icon(getIconByString('refresh')),
            disabled: pageStore.pageState.disabledByLoading || false
                        
            
            
            
,
            padding: EdgeInsets.symmetric(horizontal: 8.0),
                onPressed:



                                                () async {
                                await pageStore.getContractForAction().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                            }
,








        ));
        list.add(JudoAppBarPopupButton(
            label: AppLocalizations.of(context).lookUpValue(context, 'Add Filter'),
            icon: Icon(getIconByString('filter_alt')),
            disabled: pageStore.pageState.disabledByLoading || false
                        
            
            
            
,
            padding: EdgeInsets.symmetric(horizontal: 8.0),
                items: Map<FilterStore, JudoMenuItemData>.fromIterable(pageStore.selectableFilters,
    key: (item) => item,
    value: (item) => JudoMenuItemData(
    	value: item,
    	label: AppLocalizations.of(context).lookUpValue(context, item.attributeLabel),
    	onSelected: () {
        	item.setWidgetLabel(context);
        	pageStore.addNewFilter(item);
    	}
    )
)
,
        ));
        if (pageConfig.extendActions != null) {
            return pageConfig.extendActions(list,
                context: context,
                navigation: navigation,
                pageStore: pageStore,
            );
        }

        return list;
    }

}
