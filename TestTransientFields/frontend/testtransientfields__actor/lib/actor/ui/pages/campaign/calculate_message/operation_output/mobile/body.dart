//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.campaign.calculate_message.operation_output;

Widget getCampaignCalculateMessageOperationOutputMobilePage(BuildContext context, MessageStore targetStore,
    CampaignCalculateMessageOperationOutputPageStore pageStore, CampaignCalculateMessageOperationOutputConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 4.0,
          row: 28.0,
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
              row: 27.0,
              children: [
                JudoColumn(
                  mainAxisAlignment: MainAxisAlignment.center,
                  col: 4.0,
                  row: 27.0,
                  children: [
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                            builder: (_) => JudoInputText(
                                  key: UniqueKey(),
                                  col: 3.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Message'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.message,
                                  readOnly: true,
                                )),
                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                            builder: (_) => JudoNumericInput(
                                  key: UniqueKey(),
                                  col: 3.0,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Costs'),
                                  icon: Icon(getIconByString('dialpad')),
                                  initialValue: targetStore.costs?.toString(),
                                  readOnly: true,
                                )),
                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                            builder: (_) => JudoNumericInput(
                                  key: UniqueKey(),
                                  col: 3.0,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Number Of Users'),
                                  icon: Icon(getIconByString('dialpad')),
                                  initialValue: targetStore.numberOfUsers?.toString(),
                                  readOnly: true,
                                )),
                        JudoSpacer(
                          col: 1.0,
                        ),
                      ],
                    ),
                    JudoRow(
                      mainAxisAlignment: MainAxisAlignment.start,
                      col: 4.0,
                      row: 1.0,
                      children: [
                        Observer(
                          builder: (_) => JudoDateInput(
                            key: UniqueKey(),
                            col: 3.0,
                            initialDate: targetStore.effectiveDate,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Effective Date'),
                            icon: Icon(getIconByString('calendar_today')),
                            readOnly: true,
                          ),
                        ),
                        JudoSpacer(
                          col: 1.0,
                        ),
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
                                        var response = await navigation.open(Routes.messageManagerViewPage,
                                            arguments: MessageManagerViewPageArguments(ownerStore: targetStore, targetStore: targetStore.manager));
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
                      row: 11.0,
                      children: [
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 4.0,
                          row: 11.0,
                          children: [
                            JudoLabel(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Assistants'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsCampaignCalculateMessageOutputAssistantsMobileTable(context, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.assistantsTablePagingList,
                                sortAscending: pageStore.assistantsSortAsc,
                                sortColumnIndex: pageStore.assistantsSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.assistantsSetSort(
                                      context,
                                      dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                      columnIndex,
                                      asc,
                                      CampaignCalculateMessageOperationOutputPageStoreSortComparator.getAssistantsSortComparator(columnIndex, asc),
                                      targetStore);
                                },
                                navigateToViewPageAction: pageConfig.assistantsTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.messageAssistantsViewPage,
                                              arguments: MessageAssistantsViewPageArguments(ownerStore: targetStore, targetStore: element));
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
                                        pageStore.assistantsTableItemsRangeEnd != 0
                                            ? '${pageStore.assistantsTableItemsRangeStart} - ${pageStore.assistantsTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.assistantsTablePreviousEnable
                                            ? () async {
                                                pageStore.assistantsTablePreviousPage();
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
                                        onPressed: pageStore.assistantsTableNextEnable
                                            ? () async {
                                                pageStore.assistantsTableNextPage();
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
                      mainAxisAlignment: MainAxisAlignment.start,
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
                              label: AppLocalizations.of(context).lookUpValue(context, 'All Managers'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsCampaignCalculateMessageOutputAllManagersMobileTable(context, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 4.0,
                                row: 10.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.allManagersTablePagingList,
                                sortAscending: pageStore.allManagersSortAsc,
                                sortColumnIndex: pageStore.allManagersSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.allManagersSetSort(
                                      context,
                                      dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                      columnIndex,
                                      asc,
                                      CampaignCalculateMessageOperationOutputPageStoreSortComparator.getAllManagersSortComparator(columnIndex, asc),
                                      targetStore);
                                },
                                navigateToViewPageAction: pageConfig.allManagersTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.messageAllManagersViewPage,
                                              arguments: MessageAllManagersViewPageArguments(ownerStore: targetStore, targetStore: element));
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
                                        pageStore.allManagersTableItemsRangeEnd != 0
                                            ? '${pageStore.allManagersTableItemsRangeStart} - ${pageStore.allManagersTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.allManagersTablePreviousEnable
                                            ? () async {
                                                pageStore.allManagersTablePreviousPage();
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
                                        onPressed: pageStore.allManagersTableNextEnable
                                            ? () async {
                                                pageStore.allManagersTableNextPage();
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
