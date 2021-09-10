//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.campaign.submit_request.operation_output;

Widget getCampaignSubmitRequestOperationOutputMobilePage(BuildContext context, ConfirmationRequestStore targetStore,
    CampaignSubmitRequestOperationOutputPageStore pageStore, CampaignSubmitRequestOperationOutputConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 4.0,
          row: 5.0,
          children: [
            JudoRow(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              col: 4.0,
              row: 1.0,
              children: [
                Observer(
                    builder: (_) => JudoButton(
                          col: 2.0,
                          disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
                          onPressed: () {
                            if (pageConfig.backAction != null) {
                              pageConfig.backAction(navigation: navigation, pageStore: pageStore);
                            } else {
                              navigation.close();
                            }
                          },
                          label: AppLocalizations.of(context).lookUpValue(context, 'Ok'),
                          icon: Icon(getIconByString('check')),
                        )),
                JudoSpacer(
                  col: 2.0,
                ),
              ],
            ),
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
                            readOnly: false,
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
                                      })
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
                            readOnly: false,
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
