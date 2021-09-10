//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.campaign.confirmation_requests.view;

Widget getCampaignConfirmationRequestsViewMobilePage(BuildContext context, ConfirmationRequestStore targetStore, CampaignStore ownerStore,
    CampaignConfirmationRequestsViewPageStore pageStore, CampaignConfirmationRequestsViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 4.0,
          row: 4.0,
          children: [
            JudoRow(
              mainAxisAlignment: MainAxisAlignment.start,
              col: 4.0,
              row: 4.0,
              children: [
                JudoColumn(
                  mainAxisAlignment: MainAxisAlignment.center,
                  col: 4.0,
                  row: 4.0,
                  children: [
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                          builder: (_) => JudoDateInput(
                            key: UniqueKey(),
                            col: 4.0,
                            initialDate: targetStore.effectiveDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Effective Date'),
                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: true,
                          ),
                        ),
                      ],
                    ),
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                            builder: (_) => JudoInputText(
                                  key: UniqueKey(),
                                  col: 4.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Comment'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.comment,
                                  readOnly: true,
                                )),
                      ],
                    ),
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        // AGGREGATION LINK

                        Observer(builder: (_) {
                          return JudoLink(
                            label: AppLocalizations.of(context).lookUpValue(context, 'Manager'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: pageStore.pageState.disabledByLoading,
                            readOnly: true,
                            col: 4.0,
                            formatter: (element) {
                              if (element == null) return '';
                              var ret = '';
                              if (element.name != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.name != null ? element.name.toString() : '');
                              }
                              if (element.email != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.email != null ? element.email.toString() : '');
                              }
                              return ret;
                            },
                            data: targetStore.manager,
                            actions: [
                              targetStore.manager != null
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.visibility,
                                      ),
                                      onPressed: () async {
                                        var response = await navigation.open(Routes.confirmationRequestManagerViewPage,
                                            arguments: ConfirmationRequestManagerViewPageArguments(ownerStore: targetStore, targetStore: targetStore.manager));
                                        if (response != null) {
                                          pageStore
                                              .refreshConfirmationRequest(targetStore)
                                              .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                        }
                                      })
                                  : null,
                              targetStore.internal__updatable && targetStore.manager == null
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.note_add,
                                      ),
                                      onPressed: () async {
                                        var created = await navigation.open(Routes.confirmationRequestManagerCreatePage,
                                            arguments: ConfirmationRequestManagerCreatePageArguments(ownerStore: targetStore));
                                        if (created != null) {
                                          pageStore
                                              .createManager(targetStore, created)
                                              .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                        }
                                      })
                                  : null,
                              (targetStore.manager != null && targetStore.manager.internal__updatable)
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.edit,
                                      ),
                                      onPressed: () async {
                                        ManagerStore cloned = ManagerStore.clone(targetStore.manager);
                                        var res = await navigation.open(Routes.confirmationRequestManagerUpdatePage,
                                            arguments: ConfirmationRequestManagerUpdatePageArguments(targetStore: cloned));
                                        if (res != null) {
                                          await pageStore
                                              .updateManagerManager(cloned, targetStore)
                                              .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                        }
                                      })
                                  : null,
                              (targetStore.manager != null && targetStore.manager.internal__deletable)
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.delete_forever,
                                      ),
                                      onPressed: () async {
                                        pageStore
                                            .deleteManagerManager(targetStore.manager, targetStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      },
                                    )
                                  : null,
                            ],
                          );
                        }),
                      ],
                    ),
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        // AGGREGATION LINK

                        Observer(builder: (_) {
                          return JudoLink(
                            label: AppLocalizations.of(context).lookUpValue(context, 'Funding'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: pageStore.pageState.disabledByLoading,
                            readOnly: true,
                            col: 4.0,
                            formatter: (element) {
                              if (element == null) return '';
                              var ret = '';
                              if (element.amount != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.amount != null ? element.amount.toString() : '');
                              }
                              if (element.source_ != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.source_ != null ? element.source_.toString() : '');
                              }
                              return ret;
                            },
                            data: targetStore.funding,
                            actions: [
                              targetStore.funding != null
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.visibility,
                                      ),
                                      onPressed: () async {
                                        var response = await navigation.open(Routes.confirmationRequestFundingViewPage,
                                            arguments: ConfirmationRequestFundingViewPageArguments(ownerStore: targetStore, targetStore: targetStore.funding));
                                      })
                                  : null,
                            ],
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ]),
    )
  ]);
}
