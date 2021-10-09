//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: tablet

part of actor.ui.pages.flower_garden.lawn.view;

Widget getFlowerGardenLawnViewTabletPage(
    BuildContext context, LawnStore targetStore, FlowerGardenStore ownerStore, FlowerGardenLawnViewPageStore pageStore, FlowerGardenLawnViewConfig pageConfig) {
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
            row: 21.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 8.0,
                row: 21.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 8.0,
                    row: 21.0,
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
                                    icon: Icon(getIconByString('text_fields')),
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
                              builder: (_) => JudoComboBox<TypesPurpose>(
                                    key: UniqueKey(),
                                    col: 6.0,
                                    icon: Icon(getIconByString('list')),
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Purpose'),
                                    readOnly: true,
                                    items: TypesPurpose.values,
                                    value: targetStore.purpose,
                                    dropdownMenuShow: (value) => new DropdownMenuItem<TypesPurpose>(
                                        value: value, child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                  )),
                          JudoSpacer(
                            col: 2.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 8.0,
                        row: 2.0,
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
                          JudoColumn(
                            col: 3.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 3.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field'),
                              ),
                              JudoText(
                                col: 3.0,
                                text: AppLocalizations.of(context).lookUpValue(context, 'DERIVED ASSOCIATION MANY'),
                              ),
                            ],
                          ),
                          JudoSpacer(
                            col: 1.0,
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
                                      await navigation.open(Routes.lawnRedFlowersTablePage,
                                          arguments: LawnRedFlowersTablePageArguments(ownerStore: targetStore));
                                    },
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers'),
                                    icon: Icon(getIconByString('table_rows')),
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
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field 2'),
                              ),
                              JudoText(
                                col: 3.0,
                                text: AppLocalizations.of(context).lookUpValue(context, 'STORED ASSOCIATION MANY'),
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
                                      await navigation.open(Routes.lawnNeighboursTablePage,
                                          arguments: LawnNeighboursTablePageArguments(ownerStore: targetStore));
                                    },
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Neighbours'),
                                    icon: Icon(getIconByString('table_rows')),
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
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field 3'),
                              ),
                              JudoText(
                                col: 3.0,
                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE COMPOSITION SINGLE'),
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
                              icon: Icon(getIconByString('table_rows')),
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
                                                var response = await navigation.open(Routes.lawnGnomeViewPage,
                                                    arguments: LawnGnomeViewPageArguments(ownerStore: targetStore, targetStore: targetStore.gnome));
                                                if (response != null) {
                                                  pageStore.refreshLawn(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                }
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
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field 4'),
                              ),
                              JudoText(
                                col: 3.0,
                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY COMPOSITION MANY'),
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
                                var dataInfo = TestOperationParametersFlowerGardenLawnViewFlowersTabletTable(context, disabled: false);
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
                                    pageStore.flowersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                        FlowerGardenLawnViewPageStoreSortComparator.getFlowersSortComparator(columnIndex, asc), targetStore);
                                  },
                                  tableActions: {
                                    0: JudoMenuItemData(
                                        value: 0,
                                        label: AppLocalizations.of(context).lookUpValue(context, 'Create'),
                                        icon: Icon(getIconByString('note_add')),
                                        onSelected: () async {
                                          var created = await navigation.open(Routes.lawnFlowersCreatePage,
                                              arguments: LawnFlowersCreatePageArguments(ownerStore: targetStore));
                                          if (created != null) {
                                            pageStore
                                                .createFlowers(targetStore, created)
                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        }),
                                  },
                                  navigateToViewPageAction: pageConfig.flowersTableConfig.rowClickNavigate
                                      ? (element) async {
                                          if (element != null) {
                                            await navigation.open(Routes.lawnFlowersViewPage,
                                                arguments: LawnFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                            pageStore.refreshLawn(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        }
                                      : null,
                                  navigateToEditPageAction: (element) async {
                                    pageStore.pageState.disabledByLoading = true;
                                    FlowerStore cloned = FlowerStore.clone(element);
                                    var res =
                                        await navigation.open(Routes.lawnFlowersUpdatePage, arguments: LawnFlowersUpdatePageArguments(targetStore: cloned));
                                    if (res != null) {
                                      await pageStore
                                          .updateFlowersFlower(cloned, targetStore)
                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                    }
                                    pageStore.pageState.disabledByLoading = false;
                                  },
                                  deleteAction: (element) async {
                                    pageStore
                                        .deleteFlowersFlower(element, targetStore)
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
                                label: AppLocalizations.of(context).lookUpValue(context, 'Text Field 5'),
                              ),
                              JudoText(
                                col: 3.0,
                                text: AppLocalizations.of(context).lookUpValue(context, 'STORED ASSOCIATION SINGLE'),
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
                                    disabled: pageStore.pageState.disabledByLoading || false || targetStore.extraGnome == null,
                                    onPressed: () async {
                                      var response = await navigation.open(Routes.lawnExtraGnomeViewPage,
                                          arguments: LawnExtraGnomeViewPageArguments(ownerStore: targetStore, targetStore: targetStore.extraGnome));
                                      if (response != null) {
                                        pageStore.refreshLawn(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Extra Gnome'),
                                    icon: Icon(getIconByString('table_rows')),
                                  )),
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
