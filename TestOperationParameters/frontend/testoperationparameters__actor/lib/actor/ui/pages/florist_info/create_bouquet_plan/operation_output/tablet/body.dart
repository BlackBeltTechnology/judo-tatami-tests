//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: tablet

part of actor.ui.pages.florist_info.create_bouquet_plan.operation_output;

Widget getFloristInfoCreateBouquetPlanOperationOutputTabletPage(BuildContext context, BouquetPlanStore targetStore,
    FloristInfoCreateBouquetPlanOperationOutputPageStore pageStore, FloristInfoCreateBouquetPlanOperationOutputConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          JudoColumn(
            col: 8.0,
            row: 15.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                col: 8.0,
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
                    col: 6.0,
                  ),
                ],
              ),
              JudoColumn(
                col: 8.0,
                row: 14.0,
                children: [
                  JudoColumn(
                    col: 8.0,
                    row: 14.0,
                    children: [
                      JudoRow(
                        col: 8.0,
                        row: 1.0,
                        children: [
                          JudoSpacer(
                            col: 2.0,
                          ),
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Wrapper Colour'),
                                    icon: Icon(getIconByString('palette')),
                                    initialValue: targetStore.wrapperColour,
                                  )),
                          JudoSpacer(
                            col: 2.0,
                          ),
                        ],
                      ),
                      JudoColumn(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        col: 8.0,
                        row: 13.0,
                        children: [
                          JudoLabel(
                            col: 8.0,
                            label: AppLocalizations.of(context).lookUpValue(context, 'RELATIONS'),
                          ),
                          JudoRow(
                            mainAxisAlignment: MainAxisAlignment.start,
                            col: 8.0,
                            row: 12.0,
                            children: [
                              JudoColumn(
                                mainAxisAlignment: MainAxisAlignment.center,
                                col: 8.0,
                                row: 12.0,
                                children: [
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 8.0,
                                    row: 2.0,
                                    children: [
                                      JudoColumn(
                                        col: 3.0,
                                        row: 2.0,
                                        children: [
                                          JudoLabel(
                                            col: 3.0,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Roses Label'),
                                          ),
                                          JudoText(
                                            col: 3.0,
                                            text: AppLocalizations.of(context).lookUpValue(context, 'MANY DERIVED AGGREGATION'),
                                          ),
                                        ],
                                      ),
                                      JudoSpacer(
                                        col: 5.0,
                                        row: 2.0,
                                      ),
                                    ],
                                  ),
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 8.0,
                                    row: 4.0,
                                    children: [
                                      JudoColumn(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        col: 8.0,
                                        row: 4.0,
                                        children: [
                                          JudoLabel(
                                            col: 8.0,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Roses'),
                                            icon: Icon(getIconByString('flare')),
                                            iconMargin: 4.0,
                                          ),

                                          // AGGREGATION TABLE

                                          Observer(builder: (_) {
                                            var dataInfo = TestOperationParametersFloristInfoCreateBouquetPlanOutputRosesTabletTable(context, disabled: false);
                                            return JudoTable(
                                              key: UniqueKey(),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              col: 8.0,
                                              row: 3.0 - 1,
                                              dataInfo: dataInfo,
                                              rowList: pageStore.rosesTablePagingList,
                                              sortAscending: pageStore.rosesSortAsc,
                                              sortColumnIndex: pageStore.rosesSortColumnIndex,
                                              sortInitially: true,
                                              onSort: (int columnIndex, bool asc) {
                                                pageStore.rosesSetSort(
                                                    context,
                                                    dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                    columnIndex,
                                                    asc,
                                                    FloristInfoCreateBouquetPlanOperationOutputPageStoreSortComparator.getRosesSortComparator(columnIndex, asc),
                                                    targetStore);
                                              },
                                              navigateToViewPageAction: pageConfig.rosesTableConfig.rowClickNavigate
                                                  ? (element) async {
                                                      if (element != null) {
                                                        await navigation.open(Routes.bouquetPlanRosesViewPage,
                                                            arguments: BouquetPlanRosesViewPageArguments(ownerStore: targetStore, targetStore: element));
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
                                                      pageStore.rosesTableItemsRangeEnd != 0
                                                          ? '${pageStore.rosesTableItemsRangeStart} - ${pageStore.rosesTableItemsRangeEnd}'
                                                          : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                      style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                    ),
                                                  ),
                                                ),
                                                Observer(
                                                  builder: (_) => Padding(
                                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                    child: ElevatedButton(
                                                      onPressed: pageStore.rosesTablePreviousEnable
                                                          ? () async {
                                                              pageStore.rosesTablePreviousPage();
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
                                                      onPressed: pageStore.rosesTableNextEnable
                                                          ? () async {
                                                              pageStore.rosesTableNextPage();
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
                                    col: 8.0,
                                    row: 2.0,
                                    children: [
                                      JudoColumn(
                                        col: 3.0,
                                        row: 2.0,
                                        children: [
                                          JudoLabel(
                                            col: 3.0,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Flowers Label'),
                                          ),
                                          JudoText(
                                            col: 3.0,
                                            text: AppLocalizations.of(context).lookUpValue(context, 'MANY TRANSIENT AGGREGATION'),
                                          ),
                                        ],
                                      ),
                                      JudoSpacer(
                                        col: 5.0,
                                        row: 2.0,
                                      ),
                                    ],
                                  ),
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 8.0,
                                    row: 4.0,
                                    children: [
                                      JudoColumn(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        col: 8.0,
                                        row: 4.0,
                                        children: [
                                          JudoLabel(
                                            col: 8.0,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Flowers'),
                                            icon: Icon(getIconByString('local_florist')),
                                            iconMargin: 4.0,
                                          ),

                                          // AGGREGATION TABLE

                                          Observer(builder: (_) {
                                            var dataInfo =
                                                TestOperationParametersFloristInfoCreateBouquetPlanOutputFlowersTabletTable(context, disabled: false);
                                            return JudoTable(
                                              key: UniqueKey(),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              col: 8.0,
                                              row: 3.0 - 1,
                                              dataInfo: dataInfo,
                                              rowList: pageStore.flowersTablePagingList,
                                              sortAscending: pageStore.flowersSortAsc,
                                              sortColumnIndex: pageStore.flowersSortColumnIndex,
                                              sortInitially: true,
                                              onSort: (int columnIndex, bool asc) {
                                                pageStore.flowersSetSort(
                                                    context,
                                                    dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                    columnIndex,
                                                    asc,
                                                    FloristInfoCreateBouquetPlanOperationOutputPageStoreSortComparator.getFlowersSortComparator(
                                                        columnIndex, asc),
                                                    targetStore);
                                              },
                                              navigateToViewPageAction: pageConfig.flowersTableConfig.rowClickNavigate
                                                  ? (element) async {
                                                      if (element != null) {
                                                        await navigation.open(Routes.bouquetPlanFlowersViewPage,
                                                            arguments: BouquetPlanFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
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
                                                      pageStore.flowersTableItemsRangeEnd != 0
                                                          ? '${pageStore.flowersTableItemsRangeStart} - ${pageStore.flowersTableItemsRangeEnd}'
                                                          : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                      style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                    ),
                                                  ),
                                                ),
                                                Observer(
                                                  builder: (_) => Padding(
                                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                    child: ElevatedButton(
                                                      onPressed: pageStore.flowersTablePreviousEnable
                                                          ? () async {
                                                              pageStore.flowersTablePreviousPage();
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
                                                      onPressed: pageStore.flowersTableNextEnable
                                                          ? () async {
                                                              pageStore.flowersTableNextPage();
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
                    ],
                  ),
                ],
              ),
            ],
          ),
        ]),
      )
    ]),
  );
}
