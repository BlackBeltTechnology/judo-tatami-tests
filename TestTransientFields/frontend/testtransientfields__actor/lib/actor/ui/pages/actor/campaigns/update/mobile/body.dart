//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.actor.campaigns.update;

Widget getActorCampaignsUpdateMobilePage(
    BuildContext context, CampaignStore targetStore, ActorCampaignsUpdatePageStore pageStore, ActorCampaignsUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
                                              disabled: pageStore.pageState.disabledByLoading || true,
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
                                              disabled: pageStore.pageState.disabledByLoading || true,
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
                            errorMessage: pageStore.validationAttributeErrorMessageMap['message'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Message'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: true,
                            readOnly: false,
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
                            actions: [],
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
                            key: inputWidgetKeyMap['startDate'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['startDate'].message,
                            col: 3.0,

                            initialDate: targetStore.startDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Start Date'),

                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: false,

                            onChanged: (value) => targetStore.setStartDate(value),
                            firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                            lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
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
                            key: inputWidgetKeyMap['finishDate'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['finishDate'].message,
                            col: 3.0,

                            initialDate: targetStore.finishDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Finish Date'),

                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: false,

                            onChanged: (value) => targetStore.setFinishDate(value),
                            firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                            lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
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
                                  key: inputWidgetKeyMap['title'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['title'].message,
                                  col: 3.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Title'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.title,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setTitle(value.toString()),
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
                                  key: inputWidgetKeyMap['description'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['description'].message,
                                  col: 3.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Description'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.description,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setDescription(value.toString()),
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
                              var dataInfo = TestTransientFieldsActorCampaignsEditConfirmationRequestsMobileTable(context, disabled: true);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: true,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.confirmationRequestsTablePagingList,
                                sortAscending: pageStore.confirmationRequestsSortAsc,
                                sortColumnIndex: pageStore.confirmationRequestsSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.confirmationRequestsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      ActorCampaignsUpdatePageStoreSortComparator.getConfirmationRequestsSortComparator(columnIndex, asc), targetStore);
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
                              var dataInfo = TestTransientFieldsActorCampaignsEditMessagesMobileTable(context, disabled: true);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: true,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.messagesTablePagingList,
                                sortAscending: pageStore.messagesSortAsc,
                                sortColumnIndex: pageStore.messagesSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.messagesSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      ActorCampaignsUpdatePageStoreSortComparator.getMessagesSortComparator(columnIndex, asc), targetStore);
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
                              var dataInfo = TestTransientFieldsActorCampaignsEditFutureRequestsMobileTable(context, disabled: true);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: true,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.futureRequestsTablePagingList,
                                sortAscending: pageStore.futureRequestsSortAsc,
                                sortColumnIndex: pageStore.futureRequestsSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.futureRequestsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      ActorCampaignsUpdatePageStoreSortComparator.getFutureRequestsSortComparator(columnIndex, asc), targetStore);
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
