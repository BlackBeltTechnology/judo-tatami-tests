//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: mobile

part of actor.ui.pages.gardener_info.create_garden.operation_input;

Widget getGardenerInfoCreateGardenOperationInputMobilePage(BuildContext context, GardenPlanStore targetStore,
    GardenerInfoCreateGardenOperationInputPageStore pageStore, GardenerInfoCreateGardenOperationInputConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          JudoColumn(
            col: 4.0,
            row: 22.0,
            children: [
              JudoColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                col: 4.0,
                row: 22.0,
                children: [
                  JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 4.0,
                    row: 3.0,
                    children: [
                      JudoLabel(
                        col: 4.0,
                        label: AppLocalizations.of(context).lookUpValue(context, 'Group'),
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 2.0,
                        children: [
                          JudoColumn(
                            mainAxisAlignment: MainAxisAlignment.center,
                            col: 4.0,
                            row: 2.0,
                            children: [
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 1.0,
                                children: [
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
                                            label: AppLocalizations.of(context).lookUpValue(context, 'CANCEL'),
                                            icon: Icon(getIconByString('cancel')),
                                          )),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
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
                                            label: AppLocalizations.of(context).lookUpValue(context, 'SUBMIT'),
                                            icon: Icon(getIconByString('submit')),
                                          )),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Observer(
                    builder: (_) => JudoTab(col: 4.0, row: 19.0, tabContent: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 18.0,
                        children: [
                          JudoColumn(
                            mainAxisAlignment: MainAxisAlignment.center,
                            col: 4.0,
                            row: 18.0,
                            children: [
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 2.0,
                                children: [
                                  JudoColumn(
                                    col: 3.0,
                                    row: 2.0,
                                    children: [
                                      JudoLabel(
                                        col: 3.0,
                                        label: AppLocalizations.of(context).lookUpValue(context, 'All Flowers Label'),
                                      ),
                                      JudoText(
                                        col: 3.0,
                                        text: AppLocalizations.of(context).lookUpValue(context, 'MANY DERIVED AGGREGATION'),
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
                                        label: AppLocalizations.of(context).lookUpValue(context, 'All Flowers'),
                                        icon: Icon(getIconByString('local_florist')),
                                        iconMargin: 4.0,
                                      ),

                                      // AGGREGATION TABLE

                                      Observer(builder: (_) {
                                        var dataInfo = TestOperationParametersGardenerInfoCreateGardenInputAllFlowersMobileTable(context, disabled: true);
                                        return JudoTable(
                                          key: UniqueKey(),
                                          disabled: true,
                                          col: 4.0,
                                          row: 3.0 - 1,
                                          dataInfo: dataInfo,
                                          rowList: pageStore.allFlowersTablePagingList,
                                          sortAscending: pageStore.allFlowersSortAsc,
                                          sortColumnIndex: pageStore.allFlowersSortColumnIndex,
                                          sortInitially: true,
                                          onSort: (int columnIndex, bool asc) {
                                            pageStore.allFlowersSetSort(
                                                context,
                                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                columnIndex,
                                                asc,
                                                GardenerInfoCreateGardenOperationInputPageStoreSortComparator.getAllFlowersSortComparator(columnIndex, asc),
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
                                                  pageStore.allFlowersTableItemsRangeEnd != 0
                                                      ? '${pageStore.allFlowersTableItemsRangeStart} - ${pageStore.allFlowersTableItemsRangeEnd}'
                                                      : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                  style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                ),
                                              ),
                                            ),
                                            Observer(
                                              builder: (_) => Padding(
                                                padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                child: ElevatedButton(
                                                  onPressed: pageStore.allFlowersTablePreviousEnable
                                                      ? () async {
                                                          pageStore.allFlowersTablePreviousPage();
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
                                                  onPressed: pageStore.allFlowersTableNextEnable
                                                      ? () async {
                                                          pageStore.allFlowersTableNextPage();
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
                                row: 2.0,
                                children: [
                                  JudoColumn(
                                    col: 3.0,
                                    row: 2.0,
                                    children: [
                                      JudoLabel(
                                        col: 3.0,
                                        label: AppLocalizations.of(context).lookUpValue(context, 'Any Gnome Label'),
                                      ),
                                      JudoText(
                                        col: 3.0,
                                        text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE DERIVED AGGREGATION'),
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
                                col: 4.0,
                                row: 1.0,
                                children: [
                                  // AGGREGATION LINK

                                  Observer(builder: (_) {
                                    return JudoLink(
                                      errorMessage: pageStore.validationAttributeErrorMessageMap['anyGnome'].message,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'Any Gnome'),
                                      icon: Icon(getIconByString('face')),
                                      disabled: true,
                                      readOnly: true,
                                      col: 4.0,
                                      formatter: (element) {
                                        if (element == null) return '';
                                        var ret = '';
                                        if (element.hatColour != null) {
                                          if (ret.length > 0) ret = ret + ' - ';
                                          ret = ret + (element.hatColour != null ? element.hatColour.toString() : '');
                                        }
                                        return ret;
                                      },
                                      data: targetStore.anyGnome,
                                      actions: [],
                                    );
                                  }),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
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
                                    col: 1.0,
                                    row: 2.0,
                                  ),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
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
                                        label: AppLocalizations.of(context).lookUpValue(context, 'Flowers'),
                                        icon: Icon(getIconByString('filter_vintage')),
                                        iconMargin: 4.0,
                                      ),

                                      // AGGREGATION TABLE

                                      Observer(builder: (_) {
                                        var dataInfo = TestOperationParametersGardenerInfoCreateGardenInputFlowersMobileTable(context, disabled: true);
                                        return JudoTable(
                                          key: UniqueKey(),
                                          disabled: true,
                                          col: 4.0,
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
                                                GardenerInfoCreateGardenOperationInputPageStoreSortComparator.getFlowersSortComparator(columnIndex, asc),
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
                                col: 4.0,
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
                                        text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE TRANSIENT AGGREGATION'),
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
                                col: 4.0,
                                row: 1.0,
                                children: [
                                  // AGGREGATION LINK

                                  Observer(builder: (_) {
                                    return JudoLink(
                                      errorMessage: pageStore.validationAttributeErrorMessageMap['gnome'].message,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'Gnome'),
                                      icon: Icon(getIconByString('face')),
                                      disabled: true,
                                      readOnly: true,
                                      col: 4.0,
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
                            ],
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 18.0,
                        children: [
                          JudoColumn(
                            mainAxisAlignment: MainAxisAlignment.center,
                            col: 4.0,
                            row: 5.0,
                            children: [
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 1.0,
                                children: [
                                  Observer(
                                      builder: (_) => JudoInputText(
                                            key: inputWidgetKeyMap['address'],
                                            errorMessage: pageStore.validationAttributeErrorMessageMap['address'].message,
                                            col: 4.0,
                                            maxLength: 255 ?? 250,
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Address'),
                                            icon: Icon(getIconByString('text_fields')),
                                            initialValue: targetStore.address,
                                            onChanged: (value) => targetStore.setAddress(value.toString()),
                                            onBlur: () {
                                              if (pageConfig.postAddressChanged != null) {
                                                pageConfig.postAddressChanged(targetStore.address, pageStore: pageStore, targetStore: targetStore);
                                              }
                                            },
                                          )),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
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
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 1.0,
                                children: [
                                  Observer(
                                      builder: (_) => JudoComboBox<TypesGardenType>(
                                            key: inputWidgetKeyMap['type'],
                                            errorMessage: pageStore.validationAttributeErrorMessageMap['type'].message,
                                            col: 4.0,
                                            icon: Icon(getIconByString('list')),
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Type'),
                                            items: TypesGardenType.values,
                                            value: targetStore.type,
                                            onChanged: (value) {
                                              targetStore.setType(value);
                                              if (pageConfig.postTypeChanged != null) {
                                                pageConfig.postTypeChanged(targetStore.type, pageStore: pageStore, targetStore: targetStore);
                                              }
                                            },
                                            dropdownMenuShow: (value) => new DropdownMenuItem<TypesGardenType>(
                                                value: value,
                                                child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                          )),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 1.0,
                                children: [
                                  Observer(
                                      builder: (_) => JudoComboBox<TypesGardenType>(
                                            key: inputWidgetKeyMap['desiredType'],
                                            errorMessage: pageStore.validationAttributeErrorMessageMap['desiredType'].message,
                                            col: 4.0,
                                            icon: Icon(getIconByString('list')),
                                            label: AppLocalizations.of(context).lookUpValue(context, 'Desired Type'),
                                            items: TypesGardenType.values,
                                            value: targetStore.desiredType,
                                            onChanged: (value) {
                                              targetStore.setDesiredType(value);
                                              if (pageConfig.postDesiredTypeChanged != null) {
                                                pageConfig.postDesiredTypeChanged(targetStore.desiredType, pageStore: pageStore, targetStore: targetStore);
                                              }
                                            },
                                            dropdownMenuShow: (value) => new DropdownMenuItem<TypesGardenType>(
                                                value: value,
                                                child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                          )),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 1.0,
                                children: [
                                  Observer(
                                    builder: (_) => JudoSwitch(
                                      col: 4.0,
                                      errorMessage: pageStore.validationAttributeErrorMessageMap['pretty'].message,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'Pretty'),
                                      icon: Icon(getIconByString('check_box')),
                                      initialValue: targetStore.pretty,
                                      onChanged: (value) {
                                        targetStore.setPretty(value);
                                        if (pageConfig.postPrettyChanged != null) {
                                          pageConfig.postPrettyChanged(targetStore.pretty, pageStore: pageStore, targetStore: targetStore);
                                        }
                                      },
                                    ),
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
        ]),
      )
    ]),
  );
}
