//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: tablet

part of actor.ui.pages.florist_info.decorate_garden.operation_output;

Widget getFloristInfoDecorateGardenOperationOutputTabletPage(BuildContext context, FlowerGardenStore targetStore,
    FloristInfoDecorateGardenOperationOutputPageStore pageStore, FloristInfoDecorateGardenOperationOutputConfig pageConfig) {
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
            row: 33.0,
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
                row: 32.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 8.0,
                    row: 32.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: UniqueKey(),
                                    col: 6.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Address'),
                                    icon: Icon(getIconByString('house')),
                                    initialValue: targetStore.address,
                                  )),
                          JudoSpacer(
                            col: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoDateInput(
                              key: UniqueKey(),
                              col: 6.0,
                              readOnly: true,
                              initialDate: targetStore.lastMowingDate,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Last Mowing Date'),
                              icon: Icon(getIconByString('calendar_today')),
                            ),
                          ),
                          JudoSpacer(
                            col: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoComboBox<TypesGardenType>(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    icon: Icon(getIconByString('list')),
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Type'),
                                    readOnly: true,
                                    items: TypesGardenType.values,
                                    value: targetStore.type,
                                    dropdownMenuShow: (value) => new DropdownMenuItem<TypesGardenType>(
                                        value: value, child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                  )),
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Pretty'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.pretty,
                              readOnly: true,
                            ),
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoNumericInput(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Id'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.id?.toString(),
                                  )),
                          JudoSpacer(
                            col: 4.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 28.0,
                        children: [
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            col: 8.0,
                            row: 28.0,
                            children: [
                              JudoLabel(
                                col: 8.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'RELATIONS'),
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 8.0,
                                row: 27.0,
                                children: [
                                  JudoColumn(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    col: 8.0,
                                    row: 27.0,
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Gnome Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED COMPOSITION - AGGREGATION'),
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
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Gnome'),
                                              icon: Icon(getIconByString('face')),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              readOnly: true,
                                              col: 8.0,
                                              formatter: (element) {
                                                if (element == null) return '';
                                                var ret = '';
                                                if (element.hatColour != null) {
                                                  if (ret.length > 0) ret = ret + ' - ';
                                                  ret = ret + (element.hatColour != null ? element.hatColour.toString() : '');
                                                }
                                                return ret;
                                              },
                                              data: targetStore.gnome,
                                              actions: [
                                                targetStore.gnome != null
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.visibility,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                var response = await navigation.open(Routes.flowerGardenGnomeViewPage,
                                                                    arguments: FlowerGardenGnomeViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.gnome));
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY DERIVED ASSOCIATION - AGGREGATION'),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers'),
                                                icon: Icon(getIconByString('filter_vintage')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo =
                                                    TestOperationParametersFloristInfoDecorateGardenOutputRedFlowersTabletTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 8.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.redFlowersTablePagingList,
                                                  sortAscending: pageStore.redFlowersSortAsc,
                                                  sortColumnIndex: pageStore.redFlowersSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.redFlowersSetSort(
                                                        context,
                                                        dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                        columnIndex,
                                                        asc,
                                                        FloristInfoDecorateGardenOperationOutputPageStoreSortComparator.getRedFlowersSortComparator(
                                                            columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.redFlowersTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.flowerGardenRedFlowersViewPage,
                                                                arguments:
                                                                    FlowerGardenRedFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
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
                                                          pageStore.redFlowersTableItemsRangeEnd != 0
                                                              ? '${pageStore.redFlowersTableItemsRangeStart} - ${pageStore.redFlowersTableItemsRangeEnd}'
                                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                        ),
                                                      ),
                                                    ),
                                                    Observer(
                                                      builder: (_) => Padding(
                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                        child: ElevatedButton(
                                                          onPressed: pageStore.redFlowersTablePreviousEnable
                                                              ? () async {
                                                                  pageStore.redFlowersTablePreviousPage();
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
                                                          onPressed: pageStore.redFlowersTableNextEnable
                                                              ? () async {
                                                                  pageStore.redFlowersTableNextPage();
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Lawn Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED ASSOCIATION - AGGREGATION'),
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
                                          // AGGREGATION LINK

                                          Observer(builder: (_) {
                                            return JudoLink(
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Lawn'),
                                              icon: Icon(getIconByString('spa')),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              readOnly: true,
                                              col: 8.0,
                                              formatter: (element) {
                                                if (element == null) return '';
                                                var ret = '';
                                                if (element.address != null) {
                                                  if (ret.length > 0) ret = ret + ' - ';
                                                  ret = ret + (element.address != null ? element.address.toString() : '');
                                                }
                                                return ret;
                                              },
                                              data: targetStore.lawn,
                                              actions: [
                                                targetStore.lawn != null
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.visibility,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                var response = await navigation.open(Routes.flowerGardenLawnViewPage,
                                                                    arguments: FlowerGardenLawnViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.lawn));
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Extra Gnome Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED ASSOCIATION - AGGREGATION'),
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
                                          // AGGREGATION LINK

                                          Observer(builder: (_) {
                                            return JudoLink(
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Extra Gnome'),
                                              icon: Icon(getIconByString('face')),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              readOnly: true,
                                              col: 8.0,
                                              formatter: (element) {
                                                if (element == null) return '';
                                                var ret = '';
                                                if (element.hatColour != null) {
                                                  if (ret.length > 0) ret = ret + ' - ';
                                                  ret = ret + (element.hatColour != null ? element.hatColour.toString() : '');
                                                }
                                                return ret;
                                              },
                                              data: targetStore.extraGnome,
                                              actions: [
                                                targetStore.extraGnome != null
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.visibility,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                var response = await navigation.open(Routes.flowerGardenExtraGnomeViewPage,
                                                                    arguments: FlowerGardenExtraGnomeViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.extraGnome));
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Equipment Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED ASSOCIATION - AGGREGATION'),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Equipment'),
                                                icon: Icon(getIconByString('content_cut')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo =
                                                    TestOperationParametersFloristInfoDecorateGardenOutputEquipmentTabletTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 8.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.equipmentTablePagingList,
                                                  sortAscending: pageStore.equipmentSortAsc,
                                                  sortColumnIndex: pageStore.equipmentSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.equipmentSetSort(
                                                        context,
                                                        dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                        columnIndex,
                                                        asc,
                                                        FloristInfoDecorateGardenOperationOutputPageStoreSortComparator.getEquipmentSortComparator(
                                                            columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.equipmentTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.flowerGardenEquipmentViewPage,
                                                                arguments:
                                                                    FlowerGardenEquipmentViewPageArguments(ownerStore: targetStore, targetStore: element));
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
                                                          pageStore.equipmentTableItemsRangeEnd != 0
                                                              ? '${pageStore.equipmentTableItemsRangeStart} - ${pageStore.equipmentTableItemsRangeEnd}'
                                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                        ),
                                                      ),
                                                    ),
                                                    Observer(
                                                      builder: (_) => Padding(
                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                        child: ElevatedButton(
                                                          onPressed: pageStore.equipmentTablePreviousEnable
                                                              ? () async {
                                                                  pageStore.equipmentTablePreviousPage();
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
                                                          onPressed: pageStore.equipmentTableNextEnable
                                                              ? () async {
                                                                  pageStore.equipmentTableNextPage();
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
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED COMPOSITION - AGGREGATION'),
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
                                                    TestOperationParametersFloristInfoDecorateGardenOutputFlowersTabletTable(context, disabled: false);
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
                                                        FloristInfoDecorateGardenOperationOutputPageStoreSortComparator.getFlowersSortComparator(
                                                            columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.flowersTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.flowerGardenFlowersViewPage,
                                                                arguments: FlowerGardenFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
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
