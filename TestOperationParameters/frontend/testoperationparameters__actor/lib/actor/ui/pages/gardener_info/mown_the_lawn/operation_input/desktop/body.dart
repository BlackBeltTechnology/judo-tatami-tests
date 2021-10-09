//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: desktop

part of actor.ui.pages.gardener_info.mown_the_lawn.operation_input;

Widget getGardenerInfoMownTheLawnOperationInputDesktopPage(BuildContext context, LawnStore targetStore,
    GardenerInfoMownTheLawnOperationInputPageStore pageStore, GardenerInfoMownTheLawnOperationInputConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          JudoColumn(
            col: 12.0,
            row: 15.0,
            children: [
              JudoColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                col: 12.0,
                row: 15.0,
                children: [
                  JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 12.0,
                    row: 15.0,
                    children: [
                      JudoRow(
                        col: 12.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            col: 8.0,
                            row: 2.0,
                            children: [
                              JudoLabel(
                                col: 8.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Group'),
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                col: 8.0,
                                row: 1.0,
                                children: [
                                  Observer(
                                      builder: (_) => JudoButton(
                                            loadingState: pageStore.submitLoadingState,
                                            col: 4.0,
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
                                                    navigation
                                                        .close(true); // must send back true to view page to trigger refresh if the operation call is successful
                                                  }
                                                }
                                              }
                                            },
                                            label: AppLocalizations.of(context).lookUpValue(context, 'submit'),
                                            icon: Icon(getIconByString('save')),
                                          )),
                                  Observer(
                                      builder: (_) => JudoButton(
                                            col: 4.0,
                                            disabled: pageStore.pageState.disabledByLoading || navigation.stack.length == 0,
                                            onPressed: () {
                                              if (pageConfig.backAction != null) {
                                                pageConfig.backAction(navigation: navigation, pageStore: pageStore);
                                              } else {
                                                navigation.close();
                                              }
                                            },
                                            label: AppLocalizations.of(context).lookUpValue(context, 'cancel'),
                                            icon: Icon(getIconByString('arrow_back')),
                                          )),
                                ],
                              ),
                            ],
                          ),
                          JudoSpacer(
                            col: 4.0,
                            row: 2.0,
                          ),
                        ],
                      ),
                      Observer(
                        builder: (_) => JudoTab(col: 12.0, row: 13.0, tabContent: [
                          JudoRow(
                            mainAxisAlignment: MainAxisAlignment.start,
                            col: 12.0,
                            row: 12.0,
                            children: [
                              JudoColumn(
                                mainAxisAlignment: MainAxisAlignment.center,
                                col: 12.0,
                                row: 12.0,
                                children: [
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 12.0,
                                    row: 4.0,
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
                                      JudoColumn(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        col: 9.0,
                                        row: 4.0,
                                        children: [
                                          JudoLabel(
                                            col: 9.0,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Flowers'),
                                            icon: Icon(getIconByString('local_florist')),
                                            iconMargin: 4.0,
                                          ),

                                          // COMPOSITION TABLE

                                          Observer(builder: (_) {
                                            var dataInfo = TestOperationParametersGardenerInfoMownTheLawnInputFlowersDesktopTable(context, disabled: true);
                                            return JudoTable(
                                              key: UniqueKey(),
                                              disabled: true,
                                              col: 9.0,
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
                                                    GardenerInfoMownTheLawnOperationInputPageStoreSortComparator.getFlowersSortComparator(columnIndex, asc),
                                                    targetStore);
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
                                    col: 12.0,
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
                                      Observer(
                                          builder: (_) => JudoButton(
                                                col: 9.0,
                                                disabled: pageStore.pageState.disabledByLoading || true,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Red flowers'),
                                                icon: Icon(getIconByString('local_florist')),
                                              )),
                                    ],
                                  ),
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 12.0,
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
                                            text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED COMPOSITION'),
                                          ),
                                        ],
                                      ),

                                      // COMPOSITION LINK

                                      Observer(builder: (_) {
                                        return JudoLink(
                                          errorMessage: pageStore.validationAttributeErrorMessageMap['gnome'].message,
                                          label: AppLocalizations.of(context).lookUpValue(context, 'Gnome'),
                                          icon: Icon(getIconByString('face')),
                                          disabled: true,
                                          readOnly: true,
                                          col: 9.0,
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
                                          actions: [],
                                        );
                                      }),
                                    ],
                                  ),
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 12.0,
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
                                            text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED ASSOCIATION'),
                                          ),
                                        ],
                                      ),
                                      Observer(
                                          builder: (_) => JudoButton(
                                                col: 9.0,
                                                disabled: pageStore.pageState.disabledByLoading || true || targetStore.extraGnome == null,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Extra Gnome'),
                                                icon: Icon(getIconByString('face')),
                                              )),
                                    ],
                                  ),
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 12.0,
                                    row: 2.0,
                                    children: [
                                      JudoColumn(
                                        col: 3.0,
                                        row: 2.0,
                                        children: [
                                          JudoLabel(
                                            col: 3.0,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Neighbours Label'),
                                          ),
                                          JudoText(
                                            col: 3.0,
                                            text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED ASSOCIATION'),
                                          ),
                                        ],
                                      ),
                                      Observer(
                                          builder: (_) => JudoButton(
                                                col: 9.0,
                                                disabled: pageStore.pageState.disabledByLoading || true,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Neighbours'),
                                                icon: Icon(getIconByString('fence')),
                                              )),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            col: 12.0,
                            row: 12.0,
                            children: [
                              JudoColumn(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                col: 12.0,
                                row: 12.0,
                                children: [
                                  JudoRow(
                                    col: 12.0,
                                    row: 1.0,
                                    children: [
                                      Observer(
                                        builder: (_) => JudoDateInput(
                                          key: inputWidgetKeyMap['lastMowingDate'],
                                          errorMessage: pageStore.validationAttributeErrorMessageMap['lastMowingDate'].message,
                                          col: 4.0,
                                          initialDate: targetStore.lastMowingDate,
                                          label: AppLocalizations.of(context).lookUpValue(context, 'Last Mowing Date'),
                                          icon: Icon(getIconByString('calendar_today')),
                                          onChanged: (value) {
                                            targetStore.setLastMowingDate(value);
                                            if (pageConfig.postLastMowingDateChanged != null) {
                                              pageConfig.postLastMowingDateChanged(targetStore.lastMowingDate, pageStore: pageStore, targetStore: targetStore);
                                            }
                                          },
                                        ),
                                      ),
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
                                          builder: (_) => JudoNumericInput(
                                                key: inputWidgetKeyMap['id'],
                                                errorMessage: pageStore.validationAttributeErrorMessageMap['id'].message,
                                                col: 4.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Id'),
                                                icon: Icon(getIconByString('dialpad')),
                                                initialValue: targetStore.id?.toString(),
                                                mandatory: true,
                                                onChanged: (value) => targetStore.setId(int.parse(value)),
                                                onBlur: () {
                                                  if (pageConfig.postIdChanged != null) {
                                                    pageConfig.postIdChanged(targetStore.id, pageStore: pageStore, targetStore: targetStore);
                                                  }
                                                },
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
                                                key: inputWidgetKeyMap['address'],
                                                errorMessage: pageStore.validationAttributeErrorMessageMap['address'].message,
                                                col: 4.0,
                                                maxLength: 255 ?? 250,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Address'),
                                                icon: Icon(getIconByString('spa')),
                                                initialValue: targetStore.address,
                                                onChanged: (value) => targetStore.setAddress(value.toString()),
                                                onBlur: () {
                                                  if (pageConfig.postAddressChanged != null) {
                                                    pageConfig.postAddressChanged(targetStore.address, pageStore: pageStore, targetStore: targetStore);
                                                  }
                                                },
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
                                          builder: (_) => JudoComboBox<TypesPurpose>(
                                                key: inputWidgetKeyMap['purpose'],
                                                errorMessage: pageStore.validationAttributeErrorMessageMap['purpose'].message,
                                                col: 4.0,
                                                icon: Icon(getIconByString('list')),
                                                label: AppLocalizations.of(context).lookUpValue(context, 'purpose'),
                                                items: TypesPurpose.values,
                                                value: targetStore.purpose,
                                                onChanged: (value) {
                                                  targetStore.setPurpose(value);
                                                  if (pageConfig.postPurposeChanged != null) {
                                                    pageConfig.postPurposeChanged(targetStore.purpose, pageStore: pageStore, targetStore: targetStore);
                                                  }
                                                },
                                                dropdownMenuShow: (value) => new DropdownMenuItem<TypesPurpose>(
                                                    value: value,
                                                    child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                              )),
                                      JudoSpacer(
                                        col: 8.0,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ], tabs: [
                          Tab(
                            text: AppLocalizations.of(context).lookUpValue(context, 'RELATIONS'),
                          ),
                          Tab(
                            text: AppLocalizations.of(context).lookUpValue(context, 'ATTRIBUTES'),
                          ),
                        ]),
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
