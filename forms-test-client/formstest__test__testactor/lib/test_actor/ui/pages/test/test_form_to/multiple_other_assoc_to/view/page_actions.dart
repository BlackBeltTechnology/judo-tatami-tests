//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.view;

class TestTestFormTOMultipleOtherAssocTOViewPageActions extends PageActions {
  NavigationState navigation;

  final TestOtherAssocTOStore targetStore;
  final TestTestFormTOStore ownerStore;
  final TestTestFormTOMultipleOtherAssocTOViewPageStore pageStore;
  final TestTestFormTOMultipleOtherAssocTOViewConfig pageConfig;

  TestTestFormTOMultipleOtherAssocTOViewPageActions(this.navigation, this.targetStore, this.ownerStore, this.pageStore, this.pageConfig);

  List<Widget> getActions(BuildContext context) {
    List<Widget> list = [];

    list.add(JudoAppBarButton(
      loadingState: pageStore.refreshActionLoadingState,
      label: AppLocalizations.of(context).lookUpValue(context, 'Refresh'),
      icon: Icon(getIconByString('refresh')),
      disabled: pageStore.pageState.disabledByLoading || false,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        await pageStore.refreshOtherAssocTO(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
      },
    ));
    list.add(JudoAppBarButton(
      loadingState: pageStore.deleteActionLoadingState,
      label: AppLocalizations.of(context).lookUpValue(context, 'Delete'),
      icon: Icon(getIconByString('delete_forever')),
      disabled: pageStore.pageState.disabledByLoading || false || !targetStore.internal__deletable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        await pageStore.deleteOtherAssocTO(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        navigation.close(targetStore);
      },
    ));
    list.add(JudoAppBarButton(
      label: AppLocalizations.of(context).lookUpValue(context, 'Edit'),
      icon: Icon(getIconByString('edit')),
      disabled: pageStore.pageState.disabledByLoading || false || !targetStore.internal__updatable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        pageStore.pageState.disabledByLoading = true;
        TestOtherAssocTOStore cloned = TestOtherAssocTOStore.clone(targetStore);
        var res = await navigation.open(Routes.testTestFormTOMultipleOtherAssocTOUpdatePage,
            arguments: TestTestFormTOMultipleOtherAssocTOUpdatePageArguments(targetStore: cloned));
        if (res != null) {
          await pageStore.updateOtherAssocTO(cloned, targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        }
        pageStore.pageState.disabledByLoading = false;
      },
    ));
    if (pageConfig.extendActions != null) {
      return pageConfig.extendActions(
        list,
        context: context,
        navigation: navigation,
        pageStore: pageStore,
        ownerStore: ownerStore,
        targetStore: targetStore,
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
