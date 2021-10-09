//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: desktop

part of actor.ui.pages.actor.rooms.create;

Widget getActorRoomsCreateDesktopPage(
    BuildContext context, RoomInfoStore targetStore, ActorRoomsCreatePageStore pageStore, ActorRoomsCreateConfig pageConfig, Map inputWidgetKeyMap) {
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
            row: 16.0,
            children: [
              JudoColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                col: 12.0,
                row: 16.0,
                children: [
                  JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 12.0,
                    row: 16.0,
                    children: [
                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: inputWidgetKeyMap['name'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['name'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.name,
                                    mandatory: true,
                                    onChanged: (value) => targetStore.setName(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postNameChanged != null) {
                                        pageConfig.postNameChanged(targetStore.name, pageStore: pageStore, targetStore: targetStore);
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
                              builder: (_) => JudoNumericInput(
                                    key: inputWidgetKeyMap['area'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['area'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Area'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.area?.toString(),
                                    mandatory: true,
                                    onChanged: (value) => targetStore.setArea(double.parse(value)),
                                    onBlur: () {
                                      if (pageConfig.postAreaChanged != null) {
                                        pageConfig.postAreaChanged(targetStore.area, pageStore: pageStore, targetStore: targetStore);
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
                            builder: (_) => JudoDateTimeInput(
                              key: inputWidgetKeyMap['built'],
                              errorMessage: pageStore.validationAttributeErrorMessageMap['built'].message,
                              col: 4.0,
                              use24HourFormat: true,
                              initialDate: targetStore.built,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Built'),
                              icon: Icon(getIconByString('calendar_today')),
                              onChanged: (value) {
                                targetStore.setBuilt(value);
                                if (pageConfig.postBuiltChanged != null) {
                                  pageConfig.postBuiltChanged(targetStore.built, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
                            ),
                          ),
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),

                      JudoColumn(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        col: 12.0,
                        row: 4.0,
                        children: [
                          JudoLabel(
                            col: 12.0,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Colours'),
                            icon: Icon(getIconByString('table_rows')),
                            iconMargin: 4.0,
                          ),

                          // AGGREGATION TABLE

                          Observer(builder: (_) {
                            var dataInfo = TestReadOnlyActorRoomsCreateColoursDesktopTable(context, disabled: false);
                            return JudoTable(
                              key: UniqueKey(),
                              disabled: pageStore.pageState.disabledByLoading,
                              col: 12.0,
                              row: 3.0 - 1,
                              dataInfo: dataInfo,
                              rowList: pageStore.coloursTablePagingList,
                              sortAscending: pageStore.coloursSortAsc,
                              sortColumnIndex: pageStore.coloursSortColumnIndex,
                              sortInitially: true,
                              onSort: (int columnIndex, bool asc) {
                                pageStore.coloursSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                    ActorRoomsCreatePageStoreSortComparator.getColoursSortComparator(columnIndex, asc), targetStore);
                              },
                              tableActions: {
                                0: JudoMenuItemData(
                                    value: 0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
                                    icon: Icon(getIconByString('link')),
                                    onSelected: () async {
                                      var selected = await judoSelectActorRoomsCreateColoursDialog(
                                        context: context,
                                        ownerStore: targetStore,
                                        pageStore: pageStore,
                                        pageConfig: pageConfig,
                                      );

                                      if (selected != null) {
                                        pageStore.setColours(targetStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }),
                                1: JudoMenuItemData(
                                    value: 1,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Add'),
                                    icon: Icon(getIconByString('add_link')),
                                    onSelected: () async {
                                      var selected = await judoSelectActorRoomsCreateColoursDialog(
                                        context: context,
                                        ownerStore: targetStore,
                                        pageStore: pageStore,
                                        pageConfig: pageConfig,
                                        dialogTypeAdder: true,
                                      );

                                      if (selected != null) {
                                        pageStore.addColours(targetStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }),
                              },
                              removeAction: targetStore.internal__updatable
                                  ? (element) {
                                      pageStore.removeColours(targetStore, element);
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
                                      pageStore.coloursTableItemsRangeEnd != 0
                                          ? '${pageStore.coloursTableItemsRangeStart} - ${pageStore.coloursTableItemsRangeEnd}'
                                          : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                      style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                    ),
                                  ),
                                ),
                                Observer(
                                  builder: (_) => Padding(
                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                    child: ElevatedButton(
                                      onPressed: pageStore.coloursTablePreviousEnable
                                          ? () async {
                                              pageStore.coloursTablePreviousPage();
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
                                      onPressed: pageStore.coloursTableNextEnable
                                          ? () async {
                                              pageStore.coloursTableNextPage();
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
                        row: 4.0,
                        children: [
                          JudoLabel(
                            col: 12.0,
                            label: AppLocalizations.of(context).lookUpValue(context, 'Furnitures'),
                            icon: Icon(getIconByString('table_rows')),
                            iconMargin: 4.0,
                          ),

                          // AGGREGATION TABLE

                          Observer(builder: (_) {
                            var dataInfo = TestReadOnlyActorRoomsCreateFurnituresDesktopTable(context, disabled: false);
                            return JudoTable(
                              key: UniqueKey(),
                              disabled: pageStore.pageState.disabledByLoading,
                              col: 12.0,
                              row: 3.0 - 1,
                              dataInfo: dataInfo,
                              rowList: pageStore.furnituresTablePagingList,
                              sortAscending: pageStore.furnituresSortAsc,
                              sortColumnIndex: pageStore.furnituresSortColumnIndex,
                              sortInitially: true,
                              onSort: (int columnIndex, bool asc) {
                                pageStore.furnituresSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                    ActorRoomsCreatePageStoreSortComparator.getFurnituresSortComparator(columnIndex, asc), targetStore);
                              },
                              tableActions: {
                                0: JudoMenuItemData(
                                    value: 0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
                                    icon: Icon(getIconByString('link')),
                                    onSelected: () async {
                                      var selected = await judoSelectActorRoomsCreateFurnituresDialog(
                                        context: context,
                                        ownerStore: targetStore,
                                        pageStore: pageStore,
                                        pageConfig: pageConfig,
                                      );

                                      if (selected != null) {
                                        pageStore
                                            .setFurnitures(targetStore, selected)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }),
                                1: JudoMenuItemData(
                                    value: 1,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Add'),
                                    icon: Icon(getIconByString('add_link')),
                                    onSelected: () async {
                                      var selected = await judoSelectActorRoomsCreateFurnituresDialog(
                                        context: context,
                                        ownerStore: targetStore,
                                        pageStore: pageStore,
                                        pageConfig: pageConfig,
                                        dialogTypeAdder: true,
                                      );

                                      if (selected != null) {
                                        pageStore
                                            .addFurnitures(targetStore, selected)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }),
                              },
                              removeAction: targetStore.internal__updatable
                                  ? (element) {
                                      pageStore.removeFurnitures(targetStore, element);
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
                                      pageStore.furnituresTableItemsRangeEnd != 0
                                          ? '${pageStore.furnituresTableItemsRangeStart} - ${pageStore.furnituresTableItemsRangeEnd}'
                                          : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                      style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                    ),
                                  ),
                                ),
                                Observer(
                                  builder: (_) => Padding(
                                    padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                    child: ElevatedButton(
                                      onPressed: pageStore.furnituresTablePreviousEnable
                                          ? () async {
                                              pageStore.furnituresTablePreviousPage();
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
                                      onPressed: pageStore.furnituresTableNextEnable
                                          ? () async {
                                              pageStore.furnituresTableNextPage();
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

                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoDateInput(
                              key: inputWidgetKeyMap['furnished'],
                              errorMessage: pageStore.validationAttributeErrorMessageMap['furnished'].message,
                              col: 4.0,
                              initialDate: targetStore.furnished,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Furnished'),
                              icon: Icon(getIconByString('calendar_today')),
                              mandatory: true,
                              onChanged: (value) {
                                targetStore.setFurnished(value);
                                if (pageConfig.postFurnishedChanged != null) {
                                  pageConfig.postFurnishedChanged(targetStore.furnished, pageStore: pageStore, targetStore: targetStore);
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
                              builder: (_) => JudoInputText(
                                    key: inputWidgetKeyMap['style'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['style'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Style'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.style,
                                    onChanged: (value) => targetStore.setStyle(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postStyleChanged != null) {
                                        pageConfig.postStyleChanged(targetStore.style, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
                                  )),
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),

                      // AGGREGATION LINK

                      Observer(builder: (_) {
                        return JudoLink(
                          errorMessage: pageStore.validationAttributeErrorMessageMap['frontDoor'].message,
                          label: AppLocalizations.of(context).lookUpValue(context, 'Front Door'),
                          icon: Icon(getIconByString('table_rows')),
                          disabled: pageStore.pageState.disabledByLoading,
                          mandatory: true,
                          col: 12.0,
                          formatter: (element) {
                            if (element == null) return '';
                            var ret = '';
                            if (element.material != null) {
                              if (ret.length > 0) ret = ret + ' - ';
                              ret = ret + (element.material != null ? element.material.toString().split('.').last : '');
                            }
                            if (element.sign != null) {
                              if (ret.length > 0) ret = ret + ' - ';
                              ret = ret + (element.sign != null ? element.sign.toString() : '');
                            }
                            if (element.selectMaterial != null) {
                              if (ret.length > 0) ret = ret + ' - ';
                              ret = ret + (element.selectMaterial != null ? element.selectMaterial.toString() : '');
                            }
                            return ret;
                          },
                          data: targetStore.frontDoor,
                          setAction: targetStore.internal__updatable
                              ? () async {
                                  var selected = await judoSelectActorRoomsCreateFrontDoorDialog(
                                    context: context,
                                    ownerStore: targetStore,
                                    pageStore: pageStore,
                                    pageConfig: pageConfig,
                                  );

                                  if (selected != null) {
                                    pageStore.setFrontDoor(targetStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                  }
                                }
                              : null,
                          actions: [
                            (targetStore.internal__updatable && targetStore.frontDoor != null)
                                ? IconButton(
                                    icon: Icon(
                                      Icons.link_off,
                                    ),
                                    onPressed: pageStore.pageState.disabledByLoading
                                        ? null
                                        : () async {
                                            targetStore.setFrontDoor(null);
                                          },
                                  )
                                : null,
                          ],
                        );
                      }),

                      // AGGREGATION LINK

                      Observer(builder: (_) {
                        return JudoLink(
                          errorMessage: pageStore.validationAttributeErrorMessageMap['backDoor'].message,
                          label: AppLocalizations.of(context).lookUpValue(context, 'Back Door'),
                          icon: Icon(getIconByString('table_rows')),
                          disabled: pageStore.pageState.disabledByLoading,
                          col: 12.0,
                          formatter: (element) {
                            if (element == null) return '';
                            var ret = '';
                            if (element.material != null) {
                              if (ret.length > 0) ret = ret + ' - ';
                              ret = ret + (element.material != null ? element.material.toString().split('.').last : '');
                            }
                            if (element.sign != null) {
                              if (ret.length > 0) ret = ret + ' - ';
                              ret = ret + (element.sign != null ? element.sign.toString() : '');
                            }
                            if (element.selectMaterial != null) {
                              if (ret.length > 0) ret = ret + ' - ';
                              ret = ret + (element.selectMaterial != null ? element.selectMaterial.toString() : '');
                            }
                            return ret;
                          },
                          data: targetStore.backDoor,
                          setAction: targetStore.internal__updatable
                              ? () async {
                                  var selected = await judoSelectActorRoomsCreateBackDoorDialog(
                                    context: context,
                                    ownerStore: targetStore,
                                    pageStore: pageStore,
                                    pageConfig: pageConfig,
                                  );

                                  if (selected != null) {
                                    pageStore.setBackDoor(targetStore, selected).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                  }
                                }
                              : null,
                          actions: [
                            (targetStore.internal__updatable && targetStore.backDoor != null)
                                ? IconButton(
                                    icon: Icon(
                                      Icons.link_off,
                                    ),
                                    onPressed: pageStore.pageState.disabledByLoading
                                        ? null
                                        : () async {
                                            pageStore.unsetBackDoor(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          },
                                  )
                                : null,
                          ],
                        );
                      }),

                      JudoRow(
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['feedbackAllowed'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Feedback Allowed'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.feedbackAllowed,
                              onChanged: (value) {
                                targetStore.setFeedbackAllowed(value);
                                if (pageConfig.postFeedbackAllowedChanged != null) {
                                  pageConfig.postFeedbackAllowedChanged(targetStore.feedbackAllowed, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
                            ),
                          ),
                          JudoSpacer(
                            col: 8.0,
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
