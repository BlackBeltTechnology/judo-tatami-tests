//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: mobile

part of actor.ui.pages.actor.gardens.view;

Widget getActorGardensViewMobilePage(
    BuildContext context, GardenInfoStore targetStore, ActorGardensViewPageStore pageStore, ActorGardensViewConfig pageConfig) {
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
            row: 58.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 58.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 58.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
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
                        ],
                      ),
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Address'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.address,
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
                        col: 4.0,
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
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoDateInput(
                              key: UniqueKey(),
                              col: 4.0,
                              readOnly: true,
                              initialDate: targetStore.lastMowingDate,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Last Mowing Date'),
                              icon: Icon(getIconByString('calendar_today')),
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
                                    key: UniqueKey(),
                                    col: 4.0,
                                    icon: Icon(getIconByString('list')),
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Desired Type'),
                                    readOnly: true,
                                    items: TypesGardenType.values,
                                    value: targetStore.desiredType,
                                    dropdownMenuShow: (value) => new DropdownMenuItem<TypesGardenType>(
                                        value: value, child: new Text(AppLocalizations.of(context).lookUpValue(context, value.toString().split('.').last))),
                                  )),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 52.0,
                        children: [
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            col: 4.0,
                            row: 52.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'RELATIONS'),
                              ),
                              JudoRow(
                                mainAxisAlignment: MainAxisAlignment.start,
                                col: 4.0,
                                row: 51.0,
                                children: [
                                  JudoColumn(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    col: 4.0,
                                    row: 51.0,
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Lawn Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED ASSOCIATION - AGGREGATION'),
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
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Lawn'),
                                              icon: Icon(getIconByString('grass')),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              readOnly: true,
                                              col: 4.0,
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
                                                                var response = await navigation.open(Routes.gardenInfoLawnViewPage,
                                                                    arguments: GardenInfoLawnViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.lawn));
                                                                if (response != null) {
                                                                  pageStore
                                                                      .refreshGardenInfo(targetStore)
                                                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                        col: 4.0,
                                        row: 2.0,
                                        children: [
                                          JudoColumn(
                                            col: 3.0,
                                            row: 2.0,
                                            children: [
                                              JudoLabel(
                                                col: 3.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'First Working Equipment Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE DERIVED ASSOCIATION - ASSOCIATION'),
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
                                          Observer(
                                              builder: (_) => JudoButton(
                                                    col: 4.0,
                                                    disabled: pageStore.pageState.disabledByLoading || false || targetStore.firstWorkingEquipment == null,
                                                    onPressed: () async {
                                                      var response = await navigation.open(Routes.gardenInfoFirstWorkingEquipmentViewPage,
                                                          arguments: GardenInfoFirstWorkingEquipmentViewPageArguments(
                                                              ownerStore: targetStore, targetStore: targetStore.firstWorkingEquipment));
                                                      if (response != null) {
                                                        pageStore
                                                            .refreshGardenInfo(targetStore)
                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                      }
                                                    },
                                                    label: AppLocalizations.of(context).lookUpValue(context, 'First Working Equipment'),
                                                    icon: Icon(getIconByString('content_cut')),
                                                  )),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Working Equipment Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED ASSOCIATION - AGGREGATION'),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Working Equipment'),
                                                icon: Icon(getIconByString('content_cut')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestOperationParametersActorGardensViewWorkingEquipmentMobileTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.workingEquipmentTablePagingList,
                                                  sortAscending: pageStore.workingEquipmentSortAsc,
                                                  sortColumnIndex: pageStore.workingEquipmentSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.workingEquipmentSetSort(
                                                        context,
                                                        dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                        columnIndex,
                                                        asc,
                                                        ActorGardensViewPageStoreSortComparator.getWorkingEquipmentSortComparator(columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.workingEquipmentTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.gardenInfoWorkingEquipmentViewPage,
                                                                arguments:
                                                                    GardenInfoWorkingEquipmentViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshGardenInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                                          pageStore.workingEquipmentTableItemsRangeEnd != 0
                                                              ? '${pageStore.workingEquipmentTableItemsRangeStart} - ${pageStore.workingEquipmentTableItemsRangeEnd}'
                                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                        ),
                                                      ),
                                                    ),
                                                    Observer(
                                                      builder: (_) => Padding(
                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                        child: ElevatedButton(
                                                          onPressed: pageStore.workingEquipmentTablePreviousEnable
                                                              ? () async {
                                                                  pageStore.workingEquipmentTablePreviousPage();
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
                                                          onPressed: pageStore.workingEquipmentTableNextEnable
                                                              ? () async {
                                                                  pageStore.workingEquipmentTableNextPage();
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Equipment Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED ASSOCIATION - ASSOCIATION'),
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
                                          Observer(
                                              builder: (_) => JudoButton(
                                                    col: 4.0,
                                                    disabled: pageStore.pageState.disabledByLoading || false,
                                                    onPressed: () async {
                                                      await navigation.open(Routes.gardenInfoEquipmentTablePage,
                                                          arguments: GardenInfoEquipmentTablePageArguments(ownerStore: targetStore));
                                                    },
                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Equipment'),
                                                    icon: Icon(getIconByString('content_cut')),
                                                  )),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Extra Gnome Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED ASSOCIATION - ASSOCIATION'),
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
                                          Observer(
                                              builder: (_) => JudoButton(
                                                    col: 4.0,
                                                    disabled: pageStore.pageState.disabledByLoading || false || targetStore.extraGnome == null,
                                                    onPressed: () async {
                                                      var response = await navigation.open(Routes.gardenInfoExtraGnomeViewPage,
                                                          arguments: GardenInfoExtraGnomeViewPageArguments(
                                                              ownerStore: targetStore, targetStore: targetStore.extraGnome));
                                                      if (response != null) {
                                                        pageStore
                                                            .refreshGardenInfo(targetStore)
                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                      }
                                                    },
                                                    label: AppLocalizations.of(context).lookUpValue(context, 'Extra Gnome'),
                                                    icon: Icon(getIconByString('face')),
                                                  )),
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
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE STORED COMPOSITION - AGGREGATION'),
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
                                          // COMPOSITION LINK

                                          Observer(builder: (_) {
                                            return JudoLink(
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Gnome'),
                                              icon: Icon(getIconByString('face')),
                                              disabled: pageStore.pageState.disabledByLoading,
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
                                              actions: [
                                                targetStore.gnome != null
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.visibility,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                var response = await navigation.open(Routes.gardenInfoGnomeViewPage,
                                                                    arguments: GardenInfoGnomeViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.gnome));
                                                                if (response != null) {
                                                                  pageStore
                                                                      .refreshGardenInfo(targetStore)
                                                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                        col: 4.0,
                                        row: 2.0,
                                        children: [
                                          JudoColumn(
                                            col: 3.0,
                                            row: 2.0,
                                            children: [
                                              JudoLabel(
                                                col: 3.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Welcome Flower Label'),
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
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Welcome Flower'),
                                              icon: Icon(getIconByString('filter_vintage')),
                                              disabled: pageStore.pageState.disabledByLoading,
                                              readOnly: true,
                                              col: 4.0,
                                              formatter: (element) {
                                                if (element == null) return '';
                                                var ret = '';
                                                if (element.type != null) {
                                                  if (ret.length > 0) ret = ret + ' - ';
                                                  ret = ret + (element.type != null ? element.type.toString().split('.').last : '');
                                                }
                                                return ret;
                                              },
                                              data: targetStore.welcomeFlower,
                                              actions: [
                                                targetStore.welcomeFlower != null
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.visibility,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                var response = await navigation.open(Routes.gardenInfoWelcomeFlowerViewPage,
                                                                    arguments: GardenInfoWelcomeFlowerViewPageArguments(
                                                                        ownerStore: targetStore, targetStore: targetStore.welcomeFlower));
                                                                if (response != null) {
                                                                  pageStore
                                                                      .refreshGardenInfo(targetStore)
                                                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                        col: 4.0,
                                        row: 2.0,
                                        children: [
                                          JudoColumn(
                                            col: 3.0,
                                            row: 2.0,
                                            children: [
                                              JudoLabel(
                                                col: 3.0,
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Delicate Flowers Label'),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Delicate Flowers'),
                                                icon: Icon(getIconByString('flare')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestOperationParametersActorGardensViewDelicateFlowersMobileTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.delicateFlowersTablePagingList,
                                                  sortAscending: pageStore.delicateFlowersSortAsc,
                                                  sortColumnIndex: pageStore.delicateFlowersSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.delicateFlowersSetSort(
                                                        context,
                                                        dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                        columnIndex,
                                                        asc,
                                                        ActorGardensViewPageStoreSortComparator.getDelicateFlowersSortComparator(columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.delicateFlowersTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.gardenInfoDelicateFlowersViewPage,
                                                                arguments:
                                                                    GardenInfoDelicateFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshGardenInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                                          pageStore.delicateFlowersTableItemsRangeEnd != 0
                                                              ? '${pageStore.delicateFlowersTableItemsRangeStart} - ${pageStore.delicateFlowersTableItemsRangeEnd}'
                                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                        ),
                                                      ),
                                                    ),
                                                    Observer(
                                                      builder: (_) => Padding(
                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                        child: ElevatedButton(
                                                          onPressed: pageStore.delicateFlowersTablePreviousEnable
                                                              ? () async {
                                                                  pageStore.delicateFlowersTablePreviousPage();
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
                                                          onPressed: pageStore.delicateFlowersTableNextEnable
                                                              ? () async {
                                                                  pageStore.delicateFlowersTableNextPage();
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'One Daisy Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'SINGLE DERIVED ASSOCIATION'),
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
                                          Observer(
                                              builder: (_) => JudoButton(
                                                    col: 4.0,
                                                    disabled: pageStore.pageState.disabledByLoading || false || targetStore.oneDaisy == null,
                                                    onPressed: () async {
                                                      var response = await navigation.open(Routes.gardenInfoOneDaisyViewPage,
                                                          arguments:
                                                              GardenInfoOneDaisyViewPageArguments(ownerStore: targetStore, targetStore: targetStore.oneDaisy));
                                                      if (response != null) {
                                                        pageStore
                                                            .refreshGardenInfo(targetStore)
                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                      }
                                                    },
                                                    label: AppLocalizations.of(context).lookUpValue(context, 'One Daisy'),
                                                    icon: Icon(getIconByString('filter_vintage')),
                                                  )),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Daisies Label'),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Daisies'),
                                                icon: Icon(getIconByString('filter_vintage')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestOperationParametersActorGardensViewDaisiesMobileTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.daisiesTablePagingList,
                                                  sortAscending: pageStore.daisiesSortAsc,
                                                  sortColumnIndex: pageStore.daisiesSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.daisiesSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorGardensViewPageStoreSortComparator.getDaisiesSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.daisiesTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.gardenInfoDaisiesViewPage,
                                                                arguments: GardenInfoDaisiesViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshGardenInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                                          pageStore.daisiesTableItemsRangeEnd != 0
                                                              ? '${pageStore.daisiesTableItemsRangeStart} - ${pageStore.daisiesTableItemsRangeEnd}'
                                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                        ),
                                                      ),
                                                    ),
                                                    Observer(
                                                      builder: (_) => Padding(
                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                        child: ElevatedButton(
                                                          onPressed: pageStore.daisiesTablePreviousEnable
                                                              ? () async {
                                                                  pageStore.daisiesTablePreviousPage();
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
                                                          onPressed: pageStore.daisiesTableNextEnable
                                                              ? () async {
                                                                  pageStore.daisiesTableNextPage();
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers Label'),
                                              ),
                                              JudoText(
                                                col: 3.0,
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY DERIVED ASSOCIATION - AGGREGATION'),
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
                                                label: AppLocalizations.of(context).lookUpValue(context, 'Red Flowers'),
                                                icon: Icon(getIconByString('local_florist')),
                                                iconMargin: 4.0,
                                              ),

                                              // AGGREGATION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestOperationParametersActorGardensViewRedFlowersMobileTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.redFlowersTablePagingList,
                                                  sortAscending: pageStore.redFlowersSortAsc,
                                                  sortColumnIndex: pageStore.redFlowersSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.redFlowersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorGardensViewPageStoreSortComparator.getRedFlowersSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.redFlowersTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.gardenInfoRedFlowersViewPage,
                                                                arguments:
                                                                    GardenInfoRedFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshGardenInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                                text: AppLocalizations.of(context).lookUpValue(context, 'MANY STORED COMPOSITION - AGGREGATION'),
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
                                                icon: Icon(getIconByString('local_florist')),
                                                iconMargin: 4.0,
                                              ),

                                              // COMPOSITION TABLE

                                              Observer(builder: (_) {
                                                var dataInfo = TestOperationParametersActorGardensViewFlowersMobileTable(context, disabled: false);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: pageStore.pageState.disabledByLoading,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.flowersTablePagingList,
                                                  sortAscending: pageStore.flowersSortAsc,
                                                  sortColumnIndex: pageStore.flowersSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.flowersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorGardensViewPageStoreSortComparator.getFlowersSortComparator(columnIndex, asc), targetStore);
                                                  },
                                                  navigateToViewPageAction: pageConfig.flowersTableConfig.rowClickNavigate
                                                      ? (element) async {
                                                          if (element != null) {
                                                            await navigation.open(Routes.gardenInfoFlowersViewPage,
                                                                arguments: GardenInfoFlowersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                                            pageStore
                                                                .refreshGardenInfo(targetStore)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
