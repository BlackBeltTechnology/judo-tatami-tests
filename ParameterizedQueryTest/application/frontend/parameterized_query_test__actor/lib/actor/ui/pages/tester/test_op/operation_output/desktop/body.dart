//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForPageContainers(#application)
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: desktop

part of actor.ui.pages.tester.test_op.operation_output;

Widget getTesterTestOpOperationOutputDesktopPage(
    BuildContext context, QueryResultStore targetStore, TesterTestOpOperationOutputPageStore pageStore, TesterTestOpOperationOutputConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();
  final messageHandler = locator<MessageHandler>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: FocusTraversalGroup(
          policy: OrderedTraversalPolicy(),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            JudoColumn(
              col: 12.0,
              row: 25.0,
              children: [
                JudoRow(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  col: 12.0,
                  row: 1.0,
                  children: [
                    Observer(
                        builder: (_) => JudoButton(
                              col: 2.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Ok'),
                              icon: Icon(getIconByString('check')),
                              order: 1,
                              disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
                              onPressed: () {
                                if (pageConfig.backAction != null) {
                                  pageConfig.backAction(navigation: navigation, pageStore: pageStore);
                                } else {
                                  navigation.close();
                                }
                              },
                            )),
                    JudoSpacer(
                      col: 10.0,
                    ),
                  ],
                ),
                JudoColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  col: 12.0,
                  row: 24.0,
                  children: [
                    JudoColumn(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      col: 12.0,
                      row: 24.0,
                      children: [
                        JudoRow(
                          col: 12.0,
                          row: 1.0,
                          children: [
                            Observer(
                                builder: (_) => JudoInputText(
                                      key: UniqueKey(),
                                      order: 2,
                                      col: 4.0,
                                      maxLength: 255 ?? 250,
                                      readOnly: true,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'Attribute'),
                                      icon: Icon(getIconByString('text_fields')),
                                      initialValue: targetStore.attribute,
                                    )),
                            JudoSpacer(
                              col: 8.0,
                            ),
                          ],
                        ),
                        JudoRow(
                          col: 12.0,
                          row: 1.0,
                          children: [
                            Observer(
                                builder: (_) => JudoInputText(
                                      key: UniqueKey(),
                                      order: 3,
                                      col: 4.0,
                                      maxLength: 255 ?? 250,
                                      readOnly: true,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'StaticAttribute'),
                                      icon: Icon(getIconByString('text_fields')),
                                      initialValue: targetStore.staticAttribute,
                                    )),
                            JudoSpacer(
                              col: 8.0,
                            ),
                          ],
                        ),
                        JudoRow(
                          col: 12.0,
                          row: 1.0,
                          children: [
                            Observer(
                                builder: (_) => JudoInputText(
                                      key: UniqueKey(),
                                      order: 4,
                                      col: 4.0,
                                      maxLength: 255 ?? 250,
                                      readOnly: true,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'MappedAttribute'),
                                      icon: Icon(getIconByString('text_fields')),
                                      initialValue: targetStore.mappedAttribute,
                                    )),
                            JudoSpacer(
                              col: 8.0,
                            ),
                          ],
                        ),
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 12.0,
                          row: 7.0,
                          children: [
                            JudoLabel(
                              col: 12.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'QueryContainers'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo =
                                  ParameterizedQueryTestTesterTestOpOutputQueryContainersDesktopTable(context, pageStore, pageConfig, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                order: 5,
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 12.0,
                                row: 6.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.queryContainersTablePagingList,
                                sortAscending: pageStore.queryContainersSortAsc,
                                sortColumnIndex: pageStore.queryContainersSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.queryContainersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex), columnIndex, asc,
                                      TableUtility.getSortComparator(columnIndex, asc, dataInfo), targetStore);
                                },
                                navigateToViewPageAction: pageConfig.queryContainersTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.queryResultQueryContainersViewPage,
                                              arguments: QueryResultQueryContainersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                        }
                                      }
                                    : null,
                                rowActionList: [],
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
                                        pageStore.queryContainersTableItemsRangeEnd != 0
                                            ? '${pageStore.queryContainersTableItemsRangeStart} - ${pageStore.queryContainersTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.queryContainersTablePreviousEnable
                                            ? () async {
                                                pageStore.queryContainersTablePreviousPage();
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
                                        onPressed: pageStore.queryContainersTableNextEnable
                                            ? () async {
                                                pageStore.queryContainersTableNextPage();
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
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 12.0,
                          row: 7.0,
                          children: [
                            JudoLabel(
                              col: 12.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'StaticQueryContainers'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo =
                                  ParameterizedQueryTestTesterTestOpOutputStaticQueryContainersDesktopTable(context, pageStore, pageConfig, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                order: 6,
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 12.0,
                                row: 6.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.staticQueryContainersTablePagingList,
                                sortAscending: pageStore.staticQueryContainersSortAsc,
                                sortColumnIndex: pageStore.staticQueryContainersSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.staticQueryContainersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex), columnIndex, asc,
                                      TableUtility.getSortComparator(columnIndex, asc, dataInfo), targetStore);
                                },
                                navigateToViewPageAction: pageConfig.staticQueryContainersTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.queryResultStaticQueryContainersViewPage,
                                              arguments: QueryResultStaticQueryContainersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                        }
                                      }
                                    : null,
                                rowActionList: [],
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
                                        pageStore.staticQueryContainersTableItemsRangeEnd != 0
                                            ? '${pageStore.staticQueryContainersTableItemsRangeStart} - ${pageStore.staticQueryContainersTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.staticQueryContainersTablePreviousEnable
                                            ? () async {
                                                pageStore.staticQueryContainersTablePreviousPage();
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
                                        onPressed: pageStore.staticQueryContainersTableNextEnable
                                            ? () async {
                                                pageStore.staticQueryContainersTableNextPage();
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
                        JudoColumn(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          col: 12.0,
                          row: 7.0,
                          children: [
                            JudoLabel(
                              col: 12.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'MappedQueryContainers'),
                              icon: Icon(getIconByString('table_rows')),
                              iconMargin: 4.0,
                            ),

                            // AGGREGATION TABLE

                            Observer(builder: (_) {
                              var dataInfo =
                                  ParameterizedQueryTestTesterTestOpOutputMappedQueryContainersDesktopTable(context, pageStore, pageConfig, disabled: false);
                              return JudoTable(
                                key: UniqueKey(),
                                order: 7,
                                disabled: pageStore.pageState.disabledByLoading,
                                col: 12.0,
                                row: 6.0 - 1,
                                dataInfo: dataInfo,
                                rowList: pageStore.mappedQueryContainersTablePagingList,
                                sortAscending: pageStore.mappedQueryContainersSortAsc,
                                sortColumnIndex: pageStore.mappedQueryContainersSortColumnIndex,
                                sortInitially: true,
                                onSort: (int columnIndex, bool asc) {
                                  pageStore.mappedQueryContainersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex), columnIndex, asc,
                                      TableUtility.getSortComparator(columnIndex, asc, dataInfo), targetStore);
                                },
                                navigateToViewPageAction: pageConfig.mappedQueryContainersTableConfig.rowClickNavigate
                                    ? (element) async {
                                        if (element != null) {
                                          await navigation.open(Routes.queryResultMappedQueryContainersViewPage,
                                              arguments: QueryResultMappedQueryContainersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                        }
                                      }
                                    : null,
                                rowActionList: [],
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
                                        pageStore.mappedQueryContainersTableItemsRangeEnd != 0
                                            ? '${pageStore.mappedQueryContainersTableItemsRangeStart} - ${pageStore.mappedQueryContainersTableItemsRangeEnd}'
                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                        style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                      ),
                                    ),
                                  ),
                                  Observer(
                                    builder: (_) => Padding(
                                      padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                      child: ElevatedButton(
                                        onPressed: pageStore.mappedQueryContainersTablePreviousEnable
                                            ? () async {
                                                pageStore.mappedQueryContainersTablePreviousPage();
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
                                        onPressed: pageStore.mappedQueryContainersTableNextEnable
                                            ? () async {
                                                pageStore.mappedQueryContainersTableNextPage();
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
          ]),
        ),
      )
    ]),
  );
}
