//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: tablet

part of actor.ui.pages.actor.rooms.view;

Widget getActorRoomsViewTabletPage(BuildContext context, RoomInfoStore targetStore, ActorRoomsViewPageStore pageStore, ActorRoomsViewConfig pageConfig) {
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
                                key: UniqueKey(),
                                col: 8.0,
                                maxLength: 255 ?? 250,
                                readOnly: true,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Welcome'),
                                icon: Icon(getIconByString('text_fields')),
                                initialValue: targetStore.welcome,
                              )),
                      JudoRow(
                        col: 8.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Feedback Allowed'),
                              initialValue: targetStore.feedbackAllowed,
                              readOnly: true,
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
                              label: AppLocalizations.of(context).lookUpValue(context, 'Update Doors'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.updateDoors,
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
                                                        key: UniqueKey(),
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        readOnly: true,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        inCard: true,
                                                        initialValue: targetStore.name,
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
                                                        key: UniqueKey(),
                                                        col: 4.0,
                                                        inCard: true,
                                                        readOnly: true,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Area'),
                                                        icon: Icon(getIconByString('dialpad')),
                                                        initialValue: targetStore.area?.toString(),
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
                                                  key: UniqueKey(),
                                                  col: 4.0,
                                                  readOnly: true,
                                                  use24HourFormat: true,
                                                  initialDate: targetStore.built,
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Built'),
                                                  icon: Icon(getIconByString('calendar_today')),
                                                  inCard: true,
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
                                                  disabled: !((targetStore?.feedbackAllowed) ?? false),
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'cozy'),
                                                  icon: Icon(getIconByString('check_box')),
                                                  initialValue: targetStore.cozy,
                                                  readOnly: true,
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
                                                        key: UniqueKey(),
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        disabled: !((targetStore?.cozy) ?? false),
                                                        readOnly: true,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Happy Feedback'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        inCard: true,
                                                        initialValue: targetStore.happyFeedback,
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
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Front Door'),
                                                  icon: Icon(getIconByString('table_rows')),
                                                  inCard: true,
                                                  disabled: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false),
                                                  readOnly: true,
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
                                                  actions: [
                                                    targetStore.frontDoor != null
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.visibility,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    var response = await navigation.open(Routes.roomInfoFrontDoorViewPage,
                                                                        arguments: RoomInfoFrontDoorViewPageArguments(
                                                                            ownerStore: targetStore, targetStore: targetStore.frontDoor));
                                                                    if (response != null) {
                                                                      pageStore
                                                                          .refreshRoomInfo(targetStore)
                                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                    }
                                                                  })
                                                        : null,
                                                    (targetStore.frontDoor != null && targetStore.frontDoor.internal__updatable)
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.edit,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    pageStore.pageState.disabledByLoading = true;
                                                                    DoorInfoStore cloned = DoorInfoStore.clone(targetStore.frontDoor);
                                                                    var res = await navigation.open(Routes.roomInfoFrontDoorUpdatePage,
                                                                        arguments: RoomInfoFrontDoorUpdatePageArguments(targetStore: cloned));
                                                                    if (res != null) {
                                                                      await pageStore
                                                                          .updateFrontDoorDoorInfo(cloned, targetStore)
                                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                    }
                                                                    pageStore.pageState.disabledByLoading = false;
                                                                  })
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Colours'),
                                                icon: Icon(getIconByString('table_rows')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestReadOnlyActorRoomsViewColoursTabletTable(context, disabled: false);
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
                                                        ActorRoomsViewPageStoreSortComparator.getColoursSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  tableActions: {
                                                    0: JudoMenuItemData(
                                                        value: 0,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Create'),
                                                        icon: Icon(getIconByString('note_add')),
                                                        onSelected: () async {
                                                          var created = await navigation.open(Routes.roomInfoColoursCreatePage,
                                                              arguments: RoomInfoColoursCreatePageArguments(ownerStore: targetStore));
                                                          if (created != null) {
                                                            pageStore
                                                                .createColours(targetStore, created)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }),
                                                  },
                                                  navigateToViewPageAction: pageConfig.coloursTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.roomInfoColoursViewPage,
                                                                arguments: RoomInfoColoursViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshRoomInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }
                                                      : null,
                                                  navigateToEditPageAction: (element) async {
                                                    pageStore.pageState.disabledByLoading = true;
                                                    ColourInfoStore cloned = ColourInfoStore.clone(element);
                                                    var res = await navigation.open(Routes.roomInfoColoursUpdatePage,
                                                        arguments: RoomInfoColoursUpdatePageArguments(targetStore: cloned));
                                                    if (res != null) {
                                                      await pageStore
                                                          .updateColoursColourInfo(cloned, targetStore)
                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                    }
                                                    pageStore.pageState.disabledByLoading = false;
                                                  },
                                                  deleteAction: (element) async {
                                                    pageStore
                                                        .deleteColoursColourInfo(element, targetStore)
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
                                                        key: UniqueKey(),
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        readOnly: true,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Style'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        initialValue: targetStore.style,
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
                                                  key: UniqueKey(),
                                                  col: 4.0,
                                                  readOnly: true,
                                                  initialDate: targetStore.furnished,
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Furnished'),
                                                  icon: Icon(getIconByString('calendar_today')),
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
                                                  disabled: !((targetStore?.feedbackAllowed) ?? false),
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'uncomfy'),
                                                  icon: Icon(getIconByString('check_box')),
                                                  initialValue: targetStore.uncomfy,
                                                  readOnly: true,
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
                                                        key: UniqueKey(),
                                                        col: 4.0,
                                                        maxLength: 255 ?? 250,
                                                        disabled: !((targetStore?.uncomfy) ?? false),
                                                        readOnly: true,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Sad Feedback'),
                                                        icon: Icon(getIconByString('text_fields')),
                                                        initialValue: targetStore.sadFeedback,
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
                                                  label: AppLocalizations.of(context).lookUpValue(context, 'Back Door'),
                                                  icon: Icon(getIconByString('table_rows')),
                                                  disabled: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false),
                                                  readOnly: true,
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
                                                  actions: [
                                                    targetStore.backDoor != null
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.visibility,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    var response = await navigation.open(Routes.roomInfoBackDoorViewPage,
                                                                        arguments: RoomInfoBackDoorViewPageArguments(
                                                                            ownerStore: targetStore, targetStore: targetStore.backDoor));
                                                                    if (response != null) {
                                                                      pageStore
                                                                          .refreshRoomInfo(targetStore)
                                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                    }
                                                                  })
                                                        : null,
                                                    targetStore.internal__updatable && targetStore.backDoor == null
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.note_add,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    var created = await navigation.open(Routes.roomInfoBackDoorCreatePage,
                                                                        arguments: RoomInfoBackDoorCreatePageArguments(ownerStore: targetStore));
                                                                    if (created != null) {
                                                                      pageStore
                                                                          .createBackDoor(targetStore, created)
                                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                    }
                                                                  })
                                                        : null,
                                                    (targetStore.backDoor != null && targetStore.backDoor.internal__updatable)
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.edit,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    pageStore.pageState.disabledByLoading = true;
                                                                    DoorInfoStore cloned = DoorInfoStore.clone(targetStore.backDoor);
                                                                    var res = await navigation.open(Routes.roomInfoBackDoorUpdatePage,
                                                                        arguments: RoomInfoBackDoorUpdatePageArguments(targetStore: cloned));
                                                                    if (res != null) {
                                                                      await pageStore
                                                                          .updateBackDoorDoorInfo(cloned, targetStore)
                                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                    }
                                                                    pageStore.pageState.disabledByLoading = false;
                                                                  })
                                                        : null,
                                                    (targetStore.backDoor != null && targetStore.backDoor.internal__deletable)
                                                        ? IconButton(
                                                            icon: Icon(
                                                              Icons.delete_forever,
                                                            ),
                                                            onPressed: pageStore.pageState.disabledByLoading || !((targetStore?.updateDoors) ?? false)
                                                                ? null
                                                                : () async {
                                                                    pageStore
                                                                        .deleteBackDoorDoorInfo(targetStore.backDoor, targetStore)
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
                                                var dataInfo = TestReadOnlyActorRoomsViewFurnituresTabletTable(context, disabled: false);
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
                                                        ActorRoomsViewPageStoreSortComparator.getFurnituresSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  tableActions: {
                                                    0: JudoMenuItemData(
                                                        value: 0,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Create'),
                                                        icon: Icon(getIconByString('note_add')),
                                                        onSelected: () async {
                                                          var created = await navigation.open(Routes.roomInfoFurnituresCreatePage,
                                                              arguments: RoomInfoFurnituresCreatePageArguments(ownerStore: targetStore));
                                                          if (created != null) {
                                                            pageStore
                                                                .createFurnitures(targetStore, created)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }),
                                                  },
                                                  navigateToViewPageAction: pageConfig.furnituresTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.roomInfoFurnituresViewPage,
                                                                arguments: RoomInfoFurnituresViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshRoomInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }
                                                      : null,
                                                  navigateToEditPageAction: (element) async {
                                                    pageStore.pageState.disabledByLoading = true;
                                                    FurnitureInfoStore cloned = FurnitureInfoStore.clone(element);
                                                    var res = await navigation.open(Routes.roomInfoFurnituresUpdatePage,
                                                        arguments: RoomInfoFurnituresUpdatePageArguments(targetStore: cloned));
                                                    if (res != null) {
                                                      await pageStore
                                                          .updateFurnituresFurnitureInfo(cloned, targetStore)
                                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                    }
                                                    pageStore.pageState.disabledByLoading = false;
                                                  },
                                                  deleteAction: (element) async {
                                                    pageStore
                                                        .deleteFurnituresFurnitureInfo(element, targetStore)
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
                                                                    key: UniqueKey(),
                                                                    col: 4.0,
                                                                    maxLength: 255 ?? 250,
                                                                    readOnly: true,
                                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Goodbye'),
                                                                    icon: Icon(getIconByString('text_fields')),
                                                                    inCard: true,
                                                                    initialValue: targetStore.goodbye,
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
