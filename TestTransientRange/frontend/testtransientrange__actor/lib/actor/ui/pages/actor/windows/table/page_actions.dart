
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.actor.windows.table;

class ActorWindowsTablePageActions extends PageActions {

    NavigationState navigation;

        
            final ActorWindowsTablePageStore pageStore;
            final ActorWindowsTableConfig pageConfig;
        
            ActorWindowsTablePageActions(this.navigation, this.pageStore, this.pageConfig);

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
                                await pageStore.getWindows().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
        list.add(JudoAppBarButton(
            label: AppLocalizations.of(context).lookUpValue(context, 'Create'),
            icon: Icon(getIconByString('note_add')),
            disabled: pageStore.pageState.disabledByLoading || false
                        
            
            
            
,
            padding: EdgeInsets.symmetric(horizontal: 8.0),
                onPressed:




                                        () async {
                        var created = await navigation.open(Routes.actorWindowsCreatePage);
                        if (created != null) {
                            pageStore.createWindows(created)
                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                        }
                    }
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
