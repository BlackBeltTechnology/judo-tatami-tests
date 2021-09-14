//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.campaign.future_requests.update;

Widget getCampaignFutureRequestsUpdateMobilePage(BuildContext context, ConfirmationRequestStore targetStore, CampaignFutureRequestsUpdatePageStore pageStore,
    CampaignFutureRequestsUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
                            key: inputWidgetKeyMap['effectiveDate'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['effectiveDate'].message,
                            col: 4.0,

                            initialDate: targetStore.effectiveDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Effective Date'),

                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: false,

                            onChanged: (value) => targetStore.setEffectiveDate(value),
                            firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                            lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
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
                                  key: inputWidgetKeyMap['comment'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['comment'].message,
                                  col: 4.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Comment'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.comment,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setComment(value.toString()),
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
                            errorMessage: pageStore.validationAttributeErrorMessageMap['manager'].message,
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
                            setAction: targetStore.internal__updatable
                                ? () async {
                                    var selected = await judoSelectCampaignFutureRequestsUpdateManagerDialog(
                                      context: context,
                                      ownerStore: targetStore,
                                      pageStore: pageStore,
                                      pageConfig: pageConfig,
                                    );

                                    if (selected != null) {
                                      pageStore.setManager(targetStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                    }
                                  }
                                : null,
                            actions: [
                              (targetStore.internal__updatable && targetStore.manager != null)
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.link_off,
                                      ),
                                      onPressed: () async {
                                        pageStore.unsetManager(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                            errorMessage: pageStore.validationAttributeErrorMessageMap['funding'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Funding'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: true,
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
                            actions: [],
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
