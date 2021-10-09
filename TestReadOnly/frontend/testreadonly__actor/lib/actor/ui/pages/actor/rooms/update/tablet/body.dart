//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: tablet

part of actor.ui.pages.actor.rooms.update;

Widget getActorRoomsUpdateTabletPage(
    BuildContext context, RoomInfoStore targetStore, ActorRoomsUpdatePageStore pageStore, ActorRoomsUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
            row: 34.285714285714285,
            children: [
              JudoColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                col: 8.0,
                row: 34.285714285714285,
                children: [
                  JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 8.0,
                    row: 34.285714285714285,
                    children: [
                      Observer(
                          builder: (_) => JudoInputText(
                                key: inputWidgetKeyMap['welcome'],
                                errorMessage: pageStore.validationAttributeErrorMessageMap['welcome'].message,
                                col: 8.0,
                                maxLength: 255 ?? 250,
                                readOnly: true,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Welcome'),
                                icon: Icon(getIconByString('text_fields')),
                                initialValue: targetStore.welcome,
                                onChanged: (value) => targetStore.setWelcome(value.toString()),
                              )),
                      JudoRow(
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['feedbackAllowed'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Feedback Allowed'),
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
                            col: 4.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['updateDoors'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Update Doors'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.updateDoors,
                              onChanged: (value) {
                                targetStore.setUpdateDoors(value);
                                if (pageConfig.postUpdateDoorsChanged != null) {
                                  pageConfig.postUpdateDoorsChanged(targetStore.updateDoors, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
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
                        row: 27.142857142857142,
                        children: [
                          JudoColumn(
                            mainAxisAlignment: MainAxisAlignment.center,
                            col: 8.0,
                            row: 27.142857142857142,
                            children: [
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 8.0,
                                row: 14.142857142857142,
                                children: [
                                  JudoColumn(
                                    col: 6.0,
                                    row: 14.0,
                                    card: true,
                                    frameMargin: EdgeInsets.only(top: 4.0, bottom: 4.0, left: 4.0, right: 4.0),
                                    children: [
                                      JudoColumn(
                                        col: 6.0,
                                        row: 14.0,
                                        children: [
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                  builder: (_) => JudoInputText(
                                                        key: inputWidgetKeyMap['name'],
                                                        errorMessage: pageStore.validationAttributeErrorMessageMap['name'].message,
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        inCard: true,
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
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                  builder: (_) => JudoNumericInput(
                                                        key: inputWidgetKeyMap['area'],
                                                        errorMessage: pageStore.validationAttributeErrorMessageMap['area'].message,
                                                        col: 4.0,
                                                        inCard: true,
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
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                builder: (_) => JudoDateTimeInput(
                                                  key: inputWidgetKeyMap['built'],
                                                  errorMessage: pageStore.validationAttributeErrorMessageMap['built'].message,
                                                  col: 4.0,
                                                  use24HourFormat: true,
                                                  initialDate: targetStore.built,
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Built'),
                                                  icon: Icon(getIconByString('calendar_today')),
                                                  inCard: true,
                                                  onChanged: (value) {
                                                    targetStore.setBuilt(value);
                                                    if (pageConfig.postBuiltChanged != null) {
                                                      pageConfig.postBuiltChanged(targetStore.built, pageStore: pageStore, targetStore: targetStore);
                                                    }
                                                  },
                                                ),
                                              ),
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                builder: (_) => JudoSwitch(
                                                  col: 4.0,
                                                  errorMessage: pageStore.validationAttributeErrorMessageMap['cozy'].message,
                                                  disabled: !((targetStore?.feedbackAllowed) ?? false),
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'cozy'),
                                                  icon: Icon(getIconByString('check_box')),
                                                  initialValue: targetStore.cozy,
                                                  onChanged: (value) {
                                                    targetStore.setCozy(value);
                                                    if (pageConfig.postCozyChanged != null) {
                                                      pageConfig.postCozyChanged(targetStore.cozy, pageStore: pageStore, targetStore: targetStore);
                                                    }
                                                  },
                                                ),
                                              ),
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                  builder: (_) => JudoInputText(
                                                        key: inputWidgetKeyMap['happyFeedback'],
                                                        errorMessage: pageStore.validationAttributeErrorMessageMap['happyFeedback'].message,
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        disabled: !((targetStore?.cozy) ?? false),
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Happy Feedback'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        inCard: true,
                                                        initialValue: targetStore.happyFeedback,
                                                        onChanged: (value) => targetStore.setHappyFeedback(value.toString()),
                                                        onBlur: () {
                                                          if (pageConfig.postHappyFeedbackChanged != null) {
                                                            pageConfig.postHappyFeedbackChanged(targetStore.happyFeedback,
                                                                pageStore: pageStore, targetStore: targetStore);
                                                          }
                                                        },
                                                      )),
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),

                                              // AGGREGATION LINK

                                              Observer(builder: (_) {
                                                return JudoLink(
                                                  errorMessage: pageStore.validationAttributeErrorMessageMap['frontDoor'].message,
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Front Door'),
                                                  icon: Icon(getIconByString('table_rows')),
                                                  inCard: true,
                                                  disabled: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false),
                                                  mandatory: true,
                                                  col: 4.0,
                                                  formatter: (element) {
                                                    if (element == null) return '';
                                                    var ret = '';
                                                    if (element.sign != null) {
                                                      if (ret.length > 0) ret = ret + ' - ';
                                                      ret = ret + (element.sign != null ? element.sign.toString() : '');
                                                    }
                                                    return ret;
                                                  },
                                                  data: targetStore.frontDoor,
                                                  setAction: targetStore.internal__updatable
                                                      ? () async {
                                                          var selected = await judoSelectActorRoomsUpdateFrontDoorDialog(
                                                            context: context,
                                                            ownerStore: targetStore,
                                                            pageStore: pageStore,
                                                            pageConfig: pageConfig,
                                                          );

                                                          if (selected != null) {
                                                            pageStore
                                                                .setFrontDoor(targetStore, selected)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }
                                                      : null,
                                                  actions: [],
                                                );
                                              }),

                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoColumn(
                                            crossAxisAlignment: CrossAxisAlignment.stretch,
                                            col: 6.0,
                                            row: 8.0,
                                            children: [
                                              JudoLabel(
                                                col: 6.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Colours'),
                                                icon: Icon(getIconByString('table_rows')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestReadOnlyActorRoomsEditColoursTabletTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 6.0,
                                                  row: 7.0 - 1,
                                                  inCard: true,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.coloursTablePagingList,
                                                  sortAscending: pageStore.coloursSortAsc,
                                                  sortColumnIndex: pageStore.coloursSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.coloursSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorRoomsUpdatePageStoreSortComparator.getColoursSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  tableActions: {
                                                    0: JudoMenuItemData(
                                                        value: 0,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
                                                        icon: Icon(getIconByString('link')),
                                                        onSelected: () async {
                                                          var selected = await judoSelectActorRoomsUpdateColoursDialog(
                                                            context: context,
                                                            ownerStore: targetStore,
                                                            pageStore: pageStore,
                                                            pageConfig: pageConfig,
                                                          );

                                                          if (selected != null) {
                                                            pageStore
                                                                .setColours(targetStore, selected)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }),
                                                    1: JudoMenuItemData(
                                                        value: 1,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Add'),
                                                        icon: Icon(getIconByString('add_link')),
                                                        onSelected: () async {
                                                          var selected = await judoSelectActorRoomsUpdateColoursDialog(
                                                            context: context,
                                                            ownerStore: targetStore,
                                                            pageStore: pageStore,
                                                            pageConfig: pageConfig,
                                                            dialogTypeAdder: true,
                                                          );

                                                          if (selected != null) {
                                                            pageStore
                                                                .addColours(targetStore, selected)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                        ],
                                      ),
                                    ],
                                  ),
                                  JudoSpacer(
                                    col: 2.0,
                                    row: 14.142857142857142,
                                  ),
                                ],
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 8.0,
                                row: 13.0,
                                children: [
                                  JudoColumn(
                                    col: 6.0,
                                    row: 13.0,
                                    children: [
                                      JudoColumn(
                                        col: 6.0,
                                        row: 13.0,
                                        children: [
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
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
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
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
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                builder: (_) => JudoSwitch(
                                                  col: 4.0,
                                                  errorMessage: pageStore.validationAttributeErrorMessageMap['uncomfy'].message,
                                                  disabled: !((targetStore?.feedbackAllowed) ?? false),
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'uncomfy'),
                                                  icon: Icon(getIconByString('check_box')),
                                                  initialValue: targetStore.uncomfy,
                                                  onChanged: (value) {
                                                    targetStore.setUncomfy(value);
                                                    if (pageConfig.postUncomfyChanged != null) {
                                                      pageConfig.postUncomfyChanged(targetStore.uncomfy, pageStore: pageStore, targetStore: targetStore);
                                                    }
                                                  },
                                                ),
                                              ),
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                              Observer(
                                                  builder: (_) => JudoInputText(
                                                        key: inputWidgetKeyMap['sadFeedback'],
                                                        errorMessage: pageStore.validationAttributeErrorMessageMap['sadFeedback'].message,
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        disabled: !((targetStore?.uncomfy) ?? false),
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Sad Feedback'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        initialValue: targetStore.sadFeedback,
                                                        onChanged: (value) => targetStore.setSadFeedback(value.toString()),
                                                        onBlur: () {
                                                          if (pageConfig.postSadFeedbackChanged != null) {
                                                            pageConfig.postSadFeedbackChanged(targetStore.sadFeedback,
                                                                pageStore: pageStore, targetStore: targetStore);
                                                          }
                                                        },
                                                      )),
                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoRow(
                                            col: 6.0,
                                            row: 1.0,
                                            children: [
                                              JudoSpacer(
                                                col: 1.0,
                                              ),

                                              // AGGREGATION LINK

                                              Observer(builder: (_) {
                                                return JudoLink(
                                                  errorMessage: pageStore.validationAttributeErrorMessageMap['backDoor'].message,
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Back Door'),
                                                  icon: Icon(getIconByString('table_rows')),
                                                  disabled: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false),
                                                  col: 4.0,
                                                  formatter: (element) {
                                                    if (element == null) return '';
                                                    var ret = '';
                                                    if (element.sign != null) {
                                                      if (ret.length > 0) ret = ret + ' - ';
                                                      ret = ret + (element.sign != null ? element.sign.toString() : '');
                                                    }
                                                    return ret;
                                                  },
                                                  data: targetStore.backDoor,
                                                  setAction: targetStore.internal__updatable
                                                      ? () async {
                                                          var selected = await judoSelectActorRoomsUpdateBackDoorDialog(
                                                            context: context,
                                                            ownerStore: targetStore,
                                                            pageStore: pageStore,
                                                            pageConfig: pageConfig,
                                                          );

                                                          if (selected != null) {
                                                            pageStore
                                                                .setBackDoor(targetStore, selected)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }
                                                      : null,
                                                  actions: [
                                                    (targetStore.internal__updatable && targetStore.backDoor != null)
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.link_off,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    pageStore
                                                                        .unsetBackDoor(targetStore)
                                                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                  },
                                                          )
                                                        : null,
                                                  ],
                                                );
                                              }),

                                              JudoSpacer(
                                                col: 1.0,
                                              ),
                                            ],
                                          ),
                                          JudoColumn(
                                            crossAxisAlignment: CrossAxisAlignment.stretch,
                                            col: 6.0,
                                            row: 8.0,
                                            children: [
                                              JudoLabel(
                                                col: 6.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Furnitures'),
                                                icon: Icon(getIconByString('table_rows')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestReadOnlyActorRoomsEditFurnituresTabletTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 6.0,
                                                  row: 7.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.furnituresTablePagingList,
                                                  sortAscending: pageStore.furnituresSortAsc,
                                                  sortColumnIndex: pageStore.furnituresSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.furnituresSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorRoomsUpdatePageStoreSortComparator.getFurnituresSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  tableActions: {
                                                    0: JudoMenuItemData(
                                                        value: 0,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
                                                        icon: Icon(getIconByString('link')),
                                                        onSelected: () async {
                                                          var selected = await judoSelectActorRoomsUpdateFurnituresDialog(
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
                                                          var selected = await judoSelectActorRoomsUpdateFurnituresDialog(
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
                                        ],
                                      ),
                                    ],
                                  ),
                                  JudoSpacer(
                                    col: 2.0,
                                    row: 13.0,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      JudoRow(
                        col: 8.0,
                        row: 4.142857142857143,
                        children: [
                          Observer(
                            builder: (_) => JudoTab(
                                col: 4.0,
                                row: 4.142857142857143,
                                tabIndex: tabService.getOrCreateTabStore('TestReadOnly::Actor::TestReadOnly::Actor::rooms_tabBar').tabIndex,
                                setTabIndex: tabService.getOrCreateTabStore('TestReadOnly::Actor::TestReadOnly::Actor::rooms_tabBar').setTabIndex,
                                tabContent: [
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 4.0,
                                    row: 3.1428571428571432,
                                    children: [
                                      JudoColumn(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        col: 4.0,
                                        row: 3.1428571428571432,
                                        children: [
                                          JudoRow(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            col: 4.0,
                                            row: 3.1428571428571432,
                                            children: [
                                              JudoRow(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                col: 4.0,
                                                row: 3.0,
                                                card: true,
                                                frameMargin: EdgeInsets.only(top: 4.0, bottom: 4.0, left: 4.0, right: 4.0),
                                                children: [
                                                  JudoColumn(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    col: 4.0,
                                                    row: 3.0,
                                                    children: [
                                                      JudoRow(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        col: 4.0,
                                                        row: 1.0,
                                                        children: [
                                                          Observer(
                                                              builder: (_) => JudoInputText(
                                                                    key: inputWidgetKeyMap['goodbye'],
                                                                    errorMessage: pageStore.validationAttributeErrorMessageMap['goodbye'].message,
                                                                    col: 4.0,
                                                                    maxLength: 255 ?? 250,
                                                                    readOnly: true,
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Goodbye'),
                                                                    icon: Icon(getIconByString('text_fields')),
                                                                    inCard: true,
                                                                    initialValue: targetStore.goodbye,
                                                                    onChanged: (value) => targetStore.setGoodbye(value.toString()),
                                                                  )),
                                                        ],
                                                      ),
                                                      JudoRow(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        col: 4.0,
                                                        row: 2.0,
                                                        children: [
                                                          JudoText(
                                                            col: 4.0,
                                                            row: 2.0,
                                                            label: AppLocalizations.of(context).lookUpValue(context, 'Message'),
                                                            text: targetStore.message.toString(),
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
                                  JudoRow(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    col: 4.0,
                                    row: 3.1428571428571432,
                                    children: [
                                      JudoColumn(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        col: 4.0,
                                        row: 2.0,
                                        children: [
                                          JudoRow(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            col: 4.0,
                                            row: 2.0,
                                            children: [
                                              JudoText(
                                                col: 4.0,
                                                row: 2.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'More Info'),
                                                text: targetStore.moreInfo.toString(),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                                tabs: [
                                  Tab(
                                    text: AppLocalizations.of(context).lookUpValue(context, 'Goodbye'),
                                  ),
                                  Tab(
                                    text: AppLocalizations.of(context).lookUpValue(context, 'Info'),
                                  ),
                                ]),
                          ),
                          JudoSpacer(
                            col: 4.0,
                            row: 4.142857142857143,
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
