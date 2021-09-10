//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientFields::Actor
// Container: mobile

part of actor.ui.pages.campaign.submit_request.operation_input;

Widget getCampaignSubmitRequestOperationInputMobilePage(BuildContext context, MessageStore targetStore, CampaignSubmitRequestOperationInputPageStore pageStore,
    CampaignSubmitRequestOperationInputConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        JudoColumn(
          col: 4.0,
          row: 15.0,
          children: [
            JudoRow(
              col: 4.0,
              row: 15.0,
              children: [
                JudoColumn(
                  mainAxisAlignment: MainAxisAlignment.center,
                  col: 4.0,
                  row: 15.0,
                  children: [
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 0.5,
                        ),
                        Observer(
                          builder: (_) => JudoDateInput(
                            key: inputWidgetKeyMap['effectiveDate'],
                            errorMessage: pageStore.validationAttributeErrorMessageMap['effectiveDate'].message,
                            col: 3.0,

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
                            builder: (_) => JudoNumericInput(
                                  key: inputWidgetKeyMap['costs'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['costs'].message,
                                  col: 3.0,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Costs'),
                                  icon: Icon(getIconByString('dialpad')),
                                  initialValue: targetStore.costs?.toString(),
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setCosts(double.parse(value)),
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
                                  key: inputWidgetKeyMap['message'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['message'].message,
                                  col: 3.0,
                                  maxLength: 255 ?? 250,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Message'),
                                  icon: Icon(getIconByString('text_fields')),
                                  initialValue: targetStore.message,
                                  readOnly: false,
                                  onChanged: (value) => targetStore.setMessage(value.toString()),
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
                            builder: (_) => JudoNumericInput(
                                  key: inputWidgetKeyMap['numberOfUsers'],
                                  errorMessage: pageStore.validationAttributeErrorMessageMap['numberOfUsers'].message,
                                  col: 3.0,
                                  label: AppLocalizations.of(context).lookUpValue(context, 'Number Of Users'),
                                  icon: Icon(getIconByString('dialpad')),
                                  initialValue: targetStore.numberOfUsers?.toString(),
                                  readOnly: true,
                                  onChanged: (value) => targetStore.setNumberOfUsers(int.parse(value)),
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
                        // AGGREGATION LINK

                        Observer(builder: (_) {
                          return JudoLink(
                            errorMessage: pageStore.validationAttributeErrorMessageMap['manager'].message,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Manager'),
                            icon: Icon(getIconByString('table_rows')),
                            disabled: true,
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
                            actions: [],
                          );
                        }),
                      ],
                    ),
                    JudoRow(
                      col: 4.0,
                      row: 4.0,
                      children: [
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 4.0,
                          row: 4.0,
                          children: [
                            JudoLabel(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Assistants'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsCampaignSubmitRequestInputAssistantsMobileTable(context, disabled: true);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: true,
                                col: 4.0,
                                row: 3.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.assistantsTablePagingList,
                                sortAscending: pageStore.assistantsSortAsc,
                                sortColumnIndex: pageStore.assistantsSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.assistantsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      CampaignSubmitRequestOperationInputPageStoreSortComparator.getAssistantsSortComparator(columnIndex, asc), targetStore);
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
                      col: 4.0,
                      row: 4.0,
                      children: [
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 4.0,
                          row: 4.0,
                          children: [
                            JudoLabel(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'All Managers'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo = TestTransientFieldsCampaignSubmitRequestInputAllManagersMobileTable(context, disabled: true);
                              return JudoTable(
                                key: UniqueKey(),
                                disabled: true,
                                col: 4.0,
                                row: 3.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.allManagersTablePagingList,
                                sortAscending: pageStore.allManagersSortAsc,
                                sortColumnIndex: pageStore.allManagersSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.allManagersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                      CampaignSubmitRequestOperationInputPageStoreSortComparator.getAllManagersSortComparator(columnIndex, asc), targetStore);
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
                    JudoRow(
                      col: 4.0,
                      row: 1.0,
                      children: [
                        JudoSpacer(
                          col: 0.5,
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
                          col: 0.5,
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
