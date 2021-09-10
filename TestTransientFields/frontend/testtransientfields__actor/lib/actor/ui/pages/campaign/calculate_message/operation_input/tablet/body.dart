//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: tablet

part of actor.ui.pages.campaign.calculate_message.operation_input;

Widget getCampaignCalculateMessageOperationInputTabletPage(BuildContext context, ConfirmationRequestStore targetStore,
    CampaignCalculateMessageOperationInputPageStore pageStore, CampaignCalculateMessageOperationInputConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 8.0,
          row: 5.0,
          children: [
            JudoRow(
              col: 8.0,
              row: 5.0,
              children: [
                JudoColumn(
                  mainAxisAlignment: MainAxisAlignment.center,
                  col: 8.0,
                  row: 5.0,
                  children: [
                    JudoRow(
                      col: 8.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 1.0,
                        ),
                        Observer(
                          builder: (_) => JudoDateInput(
                            key: inputWidgetKeyMap['effectiveDate'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['effectiveDate'].message,
                            col: 6.0,

                            initialDate: targetStore.effectiveDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Effective Date'),

                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: false,

                            onChanged: (value) => targetStore.setEffectiveDate(value),
                            firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                            lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
                          ),
                        ),
                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 8.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 1.0,
                        ),
                        Observer(
                            builder: (_) => JudoInputText(
                                  key: inputWidgetKeyMap['comment'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['comment'].message,
                                  col: 6.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Comment'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.comment,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setComment(value.toString()),
                                )),
                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 8.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 1.0,
                        ),

                        // AGGREGATION LINK

                        Observer(builder: (_) {
                          return JudoLink(
                            errorMessage: pageStore.validationAttributeErrorMessageMap['funding'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Funding'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: true,
                            readOnly: false,
                            col: 6.0,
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

                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 8.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 1.0,
                        ),

                        // AGGREGATION LINK

                        Observer(builder: (_) {
                          return JudoLink(
                            errorMessage: pageStore.validationAttributeErrorMessageMap['manager'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Manager'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: pageStore.pageState.disabledByLoading,
                            readOnly: false,
                            col: 6.0,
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
                                    var selected = await judoSelectCampaignCalculateMessageOperationInputManagerDialog(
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

                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 8.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 1.0,
                        ),
                        Observer(
                            builder: (_) => JudoButton(
                                  loadingState: pageStore.saveLoadingState,
                                  col: 3.0,
                                  disabled: pageStore.pageState.disabledByLoading || false,
                                  onPressed: () async {
                                    if (pageConfig.operationCall != null) {
                                      await pageConfig.operationCall(
                                        navigation: navigation,
                                        targetStore: targetStore,
                                        pageStore: pageStore,
                                      );
                                    } else {
                                      bool success = await pageStore.operationCall(targetStore, pageStore);
                                      if (success) {
                                        if (pageConfig.operationCallSuccess != null) {
                                          await pageConfig.operationCallSuccess(
                                            navigation: navigation,
                                            targetStore: targetStore,
                                            pageStore: pageStore,
                                          );
                                        } else {
                                          navigation.close(true); // must send back true to view page to trigger refresh if the operation call is successful
                                        }
                                      }
                                    }
                                  },
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Save'),
                                  icon: Icon(getIconByString('save')),
                                )),
                        Observer(
                            builder: (_) => JudoButton(
                                  col: 3.0,
                                  disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
                                  onPressed: () {
                                    if (pageConfig.backAction != null) {
                                      pageConfig.backAction(navigation: navigation, pageStore: pageStore);
                                    } else {
                                      navigation.close();
                                    }
                                  },
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Cancel'),
                                  icon: Icon(getIconByString('arrow_back')),
                                )),
                        JudoSpacer(
                          col: 1.0,
                        ),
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
