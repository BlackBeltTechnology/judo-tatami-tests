//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.actor.campaigns.view;

Widget getActorCampaignsViewMobilePage(
    BuildContext context, CampaignStore targetStore, ActorCampaignsViewPageStore pageStore, ActorCampaignsViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 4.0,
          row: 40.0,
          children: [
            JudoRow(
              col: 4.0,
              row: 40.0,
              children: [
                JudoColumn(
                  mainAxisAlignment: MainAxisAlignment.center,
                  col: 4.0,
                  row: 40.0,
                  children: [
                    JudoRow(
                      col: 4.0,
                      row: 2.0,
                      children: [
                        JudoRow(
                          col: 4.0,
                          row: 2.0,
                          children: [
                            JudoColumn(
                              mainAxisAlignment: MainAxisAlignment.center,
                              col: 4.0,
                              row: 2.0,
                              children: [
                                JudoRow(
                                  col: 4.0,
                                  row: 1.0,
                                  children: [
                                    Observer(
                                        builder: (_) => JudoButton(
                                              loadingState: pageStore.calculateMessageLoadingState,
                                              col: 4.0,
                                              disabled: pageStore.pageState.disabledByLoading || false,
                                              onPressed: () async {
                                                MessageStore store;
                                                var ret = await navigation.open(Routes.campaignCalculateMessageOperationInputPage, arguments:
                                                    CampaignCalculateMessageOperationInputPageArguments(operationCall:
                                                        (ConfirmationRequestStore input, CampaignCalculateMessageOperationInputPageStore inputPageStore) async {
                                                  bool callSuccessful = true;

                                                  store = await pageStore.testTransientFieldsCampaignCalculateMessage(input, targetStore).catchError((error) {
                                                    ErrorHandler.showErrorSnack(context, error.message,
                                                        validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                                    callSuccessful = false;
                                                  });
                                                  return callSuccessful;
                                                }));

                                                if (store != null) {
                                                  await navigation.open(Routes.campaignCalculateMessageOperationOutputPage,
                                                      arguments: CampaignCalculateMessageOperationOutputPageArguments(targetStore: store));
                                                }

                                                if (ret != null) {
                                                  await pageStore
                                                      .refreshCampaign(targetStore)
                                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                }
                                              },
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Calculate Message'),
                                            )),
                                  ],
                                ),
                                JudoRow(
                                  col: 4.0,
                                  row: 1.0,
                                  children: [
                                    Observer(
                                        builder: (_) => JudoButton(
                                              loadingState: pageStore.submitRequestLoadingState,
                                              col: 4.0,
                                              disabled: pageStore.pageState.disabledByLoading || false,
                                              onPressed: () async {
                                                ConfirmationRequestStore store;
                                                var ret = await navigation.open(Routes.campaignSubmitRequestOperationInputPage, arguments:
                                                    CampaignSubmitRequestOperationInputPageArguments(
                                                        operationCall: (MessageStore input, CampaignSubmitRequestOperationInputPageStore inputPageStore) async {
                                                  bool callSuccessful = true;

                                                  store = await pageStore.testTransientFieldsCampaignSubmitRequest(input, targetStore).catchError((error) {
                                                    ErrorHandler.showErrorSnack(context, error.message,
                                                        validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                                    callSuccessful = false;
                                                  });
                                                  return callSuccessful;
                                                }));

                                                if (store != null) {
                                                  await navigation.open(Routes.campaignSubmitRequestOperationOutputPage,
                                                      arguments: CampaignSubmitRequestOperationOutputPageArguments(targetStore: store));
                                                }

                                                if (ret != null) {
                                                  await pageStore
                                                      .refreshCampaign(targetStore)
                                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                }
                                              },
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Submit Request'),
                                            )),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        // AGGREGATION LINK

                        Observer(builder: (_) {
                          return JudoLink(
                            label: AppLocalizations.of(context).lookUpValue(context, 'Message'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: pageStore.pageState.disabledByLoading,
                            readOnly: true,
                            col: 4.0,
                            formatter: (element) {
                              if (element == null) return '';
                              var ret = '';
                              if (element.message != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.message != null ? element.message.toString() : '');
                              }
                              if (element.numberOfUsers != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.numberOfUsers != null ? element.numberOfUsers.toString() : '');
                              }
                              if (element.effectiveDate != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.effectiveDate != null ? DateFormat('yyyy-MM-dd').format(element.effectiveDate) : '');
                              }
                              if (element.costs != null) {
                                if (ret.length > 0) ret = ret + ' - ';
                                ret = ret + (element.costs != null ? element.costs.toString() : '');
                              }
                              return ret;
                            },
                            data: targetStore.message,
                            actions: [
                              targetStore.message != null
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.visibility,
                                      ),
                                      onPressed: () async {
                                        var response = await navigation.open(Routes.campaignMessageViewPage,
                                            arguments: CampaignMessageViewPageArguments(ownerStore: targetStore, targetStore: targetStore.message));
                                      })
                                  : null,
                            ],
                          );
                        }),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 0.5,
                        ),
                        Observer(
                          builder: (_) => JudoDateInput(
                            key: UniqueKey(),
                            col: 3.0,
                            initialDate: targetStore.startDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Start Date'),
                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: true,
                          ),
                        ),
                        JudoSpacer(
                          col: 0.5,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 0.5,
                        ),
                        Observer(
                          builder: (_) => JudoDateInput(
                            key: UniqueKey(),
                            col: 3.0,
                            initialDate: targetStore.finishDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Finish Date'),
                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: true,
                          ),
                        ),
                        JudoSpacer(
                          col: 0.5,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 0.5,
                        ),
                        Observer(
                            builder: (_) => JudoInputText(
                                  key: UniqueKey(),
                                  col: 3.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Title'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.title,
                                  readOnly: true,
                                )),
                        JudoSpacer(
                          col: 0.5,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 0.5,
                        ),
                        Observer(
                            builder: (_) => JudoInputText(
                                  key: UniqueKey(),
                                  col: 3.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Description'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.description,
                                  readOnly: true,
                                )),
                        JudoSpacer(
                          col: 0.5,
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 11.0,
                      children: [
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 4.0,
                          row: 11.0,
                          children: [
                            JudoLabel(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Confirmation Requests'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsActorCampaignsViewConfirmationRequestsMobileTable(context, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.confirmationRequestsTablePagingList,
                                sortAscending: pageStore.confirmationRequestsSortAsc,
                                sortColumnIndex: pageStore.confirmationRequestsSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.confirmationRequestsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      ActorCampaignsViewPageStoreSortComparator.getConfirmationRequestsSortComparator(columnIndex, asc), targetStore);
                                },
                                navigateToViewPageAction: pageConfig.confirmationRequestsTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.campaignConfirmationRequestsViewPage,
                                              arguments: CampaignConfirmationRequestsViewPageArguments(ownerStore: targetStore, targetStore: element));
                                        }
                                      }
                                    : null,
                              );
                            }),
                            Padding(
                              padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                    child: Observer(
                                      builder: (_) => Text(
                                        pageStore.confirmationRequestsTableItemsRangeEnd != 0
                                            ? '${pageStore.confirmationRequestsTableItemsRangeStart} - ${pageStore.confirmationRequestsTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.confirmationRequestsTablePreviousEnable
                                            ? () async {
                                                pageStore.confirmationRequestsTablePreviousPage();
                                              }
                                            : null,
                                        child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.confirmationRequestsTableNextEnable
                                            ? () async {
                                                pageStore.confirmationRequestsTableNextPage();
                                              }
                                            : null,
                                        child: Text(AppLocalizations.of(context).lookUpValue(context, 'Next')),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 11.0,
                      children: [
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 4.0,
                          row: 11.0,
                          children: [
                            JudoLabel(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Messages'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsActorCampaignsViewMessagesMobileTable(context, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.messagesTablePagingList,
                                sortAscending: pageStore.messagesSortAsc,
                                sortColumnIndex: pageStore.messagesSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.messagesSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      ActorCampaignsViewPageStoreSortComparator.getMessagesSortComparator(columnIndex, asc), targetStore);
                                },
                                navigateToViewPageAction: pageConfig.messagesTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.campaignMessagesViewPage,
                                              arguments: CampaignMessagesViewPageArguments(ownerStore: targetStore, targetStore: element));
                                        }
                                      }
                                    : null,
                              );
                            }),
                            Padding(
                              padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                    child: Observer(
                                      builder: (_) => Text(
                                        pageStore.messagesTableItemsRangeEnd != 0
                                            ? '${pageStore.messagesTableItemsRangeStart} - ${pageStore.messagesTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.messagesTablePreviousEnable
                                            ? () async {
                                                pageStore.messagesTablePreviousPage();
                                              }
                                            : null,
                                        child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.messagesTableNextEnable
                                            ? () async {
                                                pageStore.messagesTableNextPage();
                                              }
                                            : null,
                                        child: Text(AppLocalizations.of(context).lookUpValue(context, 'Next')),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 11.0,
                      children: [
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 4.0,
                          row: 11.0,
                          children: [
                            JudoLabel(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Future Requests'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsActorCampaignsViewFutureRequestsMobileTable(context, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.futureRequestsTablePagingList,
                                sortAscending: pageStore.futureRequestsSortAsc,
                                sortColumnIndex: pageStore.futureRequestsSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.futureRequestsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      ActorCampaignsViewPageStoreSortComparator.getFutureRequestsSortComparator(columnIndex, asc), targetStore);
                                },
                                navigateToViewPageAction: pageConfig.futureRequestsTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.campaignFutureRequestsViewPage,
                                              arguments: CampaignFutureRequestsViewPageArguments(ownerStore: targetStore, targetStore: element));
                                          pageStore.refreshCampaign(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                        }
                                      }
                                    : null,
                                navigateToEditPageAction: (element) async {
                                  ConfirmationRequestStore cloned = ConfirmationRequestStore.clone(element);
                                  var res = await navigation.open(Routes.campaignFutureRequestsUpdatePage,
                                      arguments: CampaignFutureRequestsUpdatePageArguments(targetStore: cloned));
                                  if (res != null) {
                                    await pageStore
                                        .updateFutureRequestsConfirmationRequest(cloned, targetStore)
                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                  }
                                },
                                deleteAction: (element) async {
                                  pageStore
                                      .deleteFutureRequestsConfirmationRequest(element, targetStore)
                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                },
                              );
                            }),
                            Padding(
                              padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                    child: Observer(
                                      builder: (_) => Text(
                                        pageStore.futureRequestsTableItemsRangeEnd != 0
                                            ? '${pageStore.futureRequestsTableItemsRangeStart} - ${pageStore.futureRequestsTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.futureRequestsTablePreviousEnable
                                            ? () async {
                                                pageStore.futureRequestsTablePreviousPage();
                                              }
                                            : null,
                                        child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.futureRequestsTableNextEnable
                                            ? () async {
                                                pageStore.futureRequestsTableNextPage();
                                              }
                                            : null,
                                        child: Text(AppLocalizations.of(context).lookUpValue(context, 'Next')),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
