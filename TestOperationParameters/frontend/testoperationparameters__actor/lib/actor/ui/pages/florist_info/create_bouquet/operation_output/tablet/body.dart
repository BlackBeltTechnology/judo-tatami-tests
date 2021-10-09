//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: tablet

part of actor.ui.pages.florist_info.create_bouquet.operation_output;

Widget getFloristInfoCreateBouquetOperationOutputTabletPage(BuildContext context, BouquetStore targetStore,
    FloristInfoCreateBouquetOperationOutputPageStore pageStore, FloristInfoCreateBouquetOperationOutputConfig pageConfig) {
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
            row: 18.0,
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
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 8.0,
                row: 17.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 8.0,
                    row: 17.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Pretty'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.pretty,
                              readOnly: true,
                            ),
                          ),
                          JudoSpacer(
                            col: 4.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 16.0,
                        children: [
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            col: 8.0,
                            row: 16.0,
                            children: [
                              JudoLabel(
                                col: 8.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'RELATIONS'),
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 8.0,
                                row: 15.0,
                                children: [
                                  JudoColumn(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    col: 8.0,
                                    row: 15.0,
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Decoration Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED COMPOSITION'),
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
                                        row: 1.0,
                                        children: [
                                          // COMPOSITION LINK

                                          Observer(builder: (_) {
                                            return JudoLink(
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Decoration'),
                                              icon: Icon(getIconByString('gesture')),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              readOnly: true,
                                              col: 8.0,
                                              formatter: (element) {
                                                if (element == null) return '';
                                                var ret = '';
                                                if (element.name != null) {
                                                  if (ret.length > 0) ret = ret + ' - ';
                                                  ret = ret + (element.name != null ? element.name.toString() : '');
                                                }
                                                return ret;
                                              },
                                              data: targetStore.decoration,
                                              actions: [
                                                targetStore.decoration != null
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.visibility,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                var response = await navigation.open(Routes.bouquetDecorationViewPage,
                                                                    arguments: BouquetDecorationViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.decoration));
                                                              })
                                                    : null,
                                              ],
                                            );
                                          }),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Origin Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED ASSOCIATION'),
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
                                        row: 1.0,
                                        children: [
                                          Observer(
                                              builder: (_) => JudoButton(
                                                    col: 8.0,
                                                    disabled: pageStore.pageState.disabledByLoading || false,
                                                    onPressed: () async {
                                                      await navigation.open(Routes.bouquetOriginTablePage,
                                                          arguments: BouquetOriginTablePageArguments(ownerStore: targetStore));
                                                    },
                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Origin'),
                                                    icon: Icon(getIconByString('nature_people')),
                                                  )),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY DERIVED ASSOCIATION'),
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
                                        row: 1.0,
                                        children: [
                                          Observer(
                                              builder: (_) => JudoButton(
                                                    col: 8.0,
                                                    disabled: pageStore.pageState.disabledByLoading || false,
                                                    onPressed: () async {
                                                      await navigation.open(Routes.bouquetRedFlowersTablePage,
                                                          arguments: BouquetRedFlowersTablePageArguments(ownerStore: targetStore));
                                                    },
                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers'),
                                                    icon: Icon(getIconByString('flare')),
                                                  )),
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
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED COMPOSITION'),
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

                                              // COMPOSITION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo =
                                                    TestOperationParametersFloristInfoCreateBouquetOutputFlowersTabletTable(context, disabled: false);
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
                                                        FloristInfoCreateBouquetOperationOutputPageStoreSortComparator.getFlowersSortComparator(
                                                            columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.flowersTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.bouquetFlowersViewPage,
                                                                arguments: BouquetFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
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
            ],
          ),
        ]),
      )
    ]),
  );
}
