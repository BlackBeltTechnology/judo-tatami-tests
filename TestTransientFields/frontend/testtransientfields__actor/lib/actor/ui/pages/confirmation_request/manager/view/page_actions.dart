//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: TestTransientFields::Actor

part of actor.ui.pages.confirmation_request.manager.view;

class ConfirmationRequestManagerViewPageActions extends PageActions {
  NavigationState navigation;

  final ManagerStore targetStore;
  final ConfirmationRequestStore ownerStore;
  final ConfirmationRequestManagerViewPageStore pageStore;
  final ConfirmationRequestManagerViewConfig pageConfig;

  ConfirmationRequestManagerViewPageActions(this.navigation, this.targetStore, this.ownerStore, this.pageStore, this.pageConfig);

  List<Widget> getActions(BuildContext context) {
    List<Widget> list = [];

    list.add(JudoAppBarButton(
      loadingState: pageStore.refreshActionLoadingState,
      label: AppLocalizations.of(context).lookUpValue(context, 'Refresh'),
      icon: Icon(getIconByString('refresh')),
      disabled: pageStore.pageState.disabledByLoading || false,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        await pageStore.refreshManager(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
      },
    ));
    list.add(JudoAppBarButton(
      loadingState: pageStore.deleteActionLoadingState,
      label: AppLocalizations.of(context).lookUpValue(context, 'Delete'),
      icon: Icon(getIconByString('delete_forever')),
      disabled: pageStore.pageState.disabledByLoading || false || !targetStore.internal__deletable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        await pageStore.deleteManager(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
        navigation.close(targetStore);
      },
    ));
    list.add(JudoAppBarButton(
      label: AppLocalizations.of(context).lookUpValue(context, 'Edit'),
      icon: Icon(getIconByString('edit')),
      disabled: pageStore.pageState.disabledByLoading || false || !targetStore.internal__updatable,
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      onPressed: () async {
        ManagerStore cloned = ManagerStore();
        cloned.updateWith(targetStore);
        var ret =
            await navigation.open(Routes.confirmationRequestManagerUpdatePage, arguments: ConfirmationRequestManagerUpdatePageArguments(targetStore: cloned));
        if (ret != null) {
          targetStore.updateWith(cloned);
          var updated = await pageStore.updateManager(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
          if (updated != null) {
            targetStore.updateWith(updated);
          }
        }
      },
    ));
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
