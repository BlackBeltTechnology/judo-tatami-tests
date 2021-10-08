//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

class TestTestFormTOMultipleOtherAssocTOTablePageActions extends PageActions {
  NavigationState navigation;

  final TestTestFormTOStore ownerStore;
  final TestTestFormTOMultipleOtherAssocTOTablePageStore pageStore;
  final TestTestFormTOMultipleOtherAssocTOTableConfig pageConfig;

  TestTestFormTOMultipleOtherAssocTOTablePageActions(this.navigation, this.ownerStore, this.pageStore, this.pageConfig);

  List<Widget> getActions(BuildContext context) {
    List<Widget> list = [];

    list.add(JudoAppBarButton(
      loadingState: pageStore.refreshActionLoadingState,
      label: AppLocalizations.of(context).lookUpValue(context, 'Refresh'),
      icon: Icon(getIconByString('refresh')),
      disabled: pageStore.pageState.disabledByLoading || false,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        await pageStore.getMultipleOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
      },
    ));
    list.add(JudoAppBarPopupButton(
      label: AppLocalizations.of(context).lookUpValue(context, 'Add Filter'),
      icon: Icon(getIconByString('filter_alt')),
      disabled: pageStore.pageState.disabledByLoading || false,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      items: Map<FilterStore, JudoMenuItemData>.fromIterable(pageStore.selectableFilters,
          key: (item) => item,
          value: (item) => JudoMenuItemData(
              value: item,
              label: AppLocalizations.of(context).lookUpValue(context, item.attributeLabel),
              onSelected: () {
                item.setWidgetLabel(context);
                pageStore.addNewFilter(item);
              })),
    ));
    list.add(JudoAppBarButton(
      label: AppLocalizations.of(context).lookUpValue(context, 'Create'),
      icon: Icon(getIconByString('note_add')),
      disabled: pageStore.pageState.disabledByLoading || false || ownerStore.internal__updatable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        var created = await navigation.open(Routes.testTestFormTOMultipleOtherAssocTOCreatePage,
            arguments: TestTestFormTOMultipleOtherAssocTOCreatePageArguments(ownerStore: ownerStore));
        if (created != null) {
          pageStore.createMultipleOtherAssocTO(ownerStore, created).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }
      },
    ));
    list.add(JudoAppBarButton(
      label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
      icon: Icon(getIconByString('link')),
      disabled: pageStore.pageState.disabledByLoading || false || !ownerStore.internal__updatable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        var selected = await judoSelectTestTestFormTOMultipleOtherAssocTOTableDialog(
          context: context,
          ownerStore: ownerStore,
          pageStore: pageStore,
          pageConfig: pageConfig,
        );

        if (selected != null) {
          pageStore.setMultipleOtherAssocTO(ownerStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }
      },
    ));
    list.add(JudoAppBarButton(
      label: AppLocalizations.of(context).lookUpValue(context, 'Add'),
      icon: Icon(getIconByString('add_link')),
      disabled: pageStore.pageState.disabledByLoading || false || !ownerStore.internal__updatable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        var selected = await judoSelectTestTestFormTOMultipleOtherAssocTOTableDialog(
          context: context,
          ownerStore: ownerStore,
          pageStore: pageStore,
          pageConfig: pageConfig,
          dialogTypeAdder: true,
        );

        if (selected != null) {
          pageStore.addMultipleOtherAssocTO(ownerStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }
      },
    ));
    if (pageConfig.extendActions != null) {
      return pageConfig.extendActions(
        list,
        context: context,
        navigation: navigation,
        pageStore: pageStore,
        ownerStore: ownerStore,
      );
    }

    return list;
  }

  Widget getBackIcon(BuildContext context) {
    return JudoAppBarButton(
      padding: EdgeInsets.only(right: 8.0),
      icon: Icon(
        getIconByString('arrow_back'),
        color: Theme.of(context).colorScheme.secondary,
        size: 28,
      ),
      label: null,
      outlined: true,
      onPressed: () {
        if (pageConfig.backAction != null) {
          pageConfig.backAction(navigation: navigation, pageStore: pageStore);
        } else {
          navigation.close();
        }
      },
      disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
    );
  }
}
