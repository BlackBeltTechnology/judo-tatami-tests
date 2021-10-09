//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOperationParameters::Actor
// Container: mobile

part of actor.ui.pages.actor.gardens.update;

Widget getActorGardensUpdateMobilePage(
    BuildContext context, GardenInfoStore targetStore, ActorGardensUpdatePageStore pageStore, ActorGardensUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
                        ],
                      ),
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
                                              errorMessage: pageStore.validationAttributeErrorMessageMap['lawn'].message,
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Lawn'),
                                              icon: Icon(getIconByString('grass')),
                                              disabled: pageStore.pageState.disabledByLoading,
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
                                              setAction: targetStore.internal__updatable
                                                  ? () async {
                                                      var selected = await judoSelectActorGardensUpdateLawnDialog(
                                                        context: context,
                                                        ownerStore: targetStore,
                                                        pageStore: pageStore,
                                                        pageConfig: pageConfig,
                                                      );

                                                      if (selected != null) {
                                                        pageStore
                                                            .setLawn(targetStore, selected)
                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                      }
                                                    }
                                                  : null,
                                              actions: [
                                                (targetStore.internal__updatable && targetStore.lawn != null)
                                                    ? IconButton(
                                                        icon: Icon(
                                                          Icons.link_off,
                                                        ),
                                                        onPressed: pageStore.pageState.disabledByLoading
                                                            ? null
                                                            : () async {
                                                                pageStore
                                                                    .unsetLawn(targetStore)
                                                                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                              },
                                                      )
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
                                                    disabled: pageStore.pageState.disabledByLoading || true || targetStore.firstWorkingEquipment == null,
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
                                                var dataInfo = TestOperationParametersActorGardensEditWorkingEquipmentMobileTable(context, disabled: false);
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
                                                        ActorGardensUpdatePageStoreSortComparator.getWorkingEquipmentSortComparator(columnIndex, asc),
                                                        targetStore);
                                                  },
                                                  tableActions: {
                                                    0: JudoMenuItemData(
                                                        value: 0,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
                                                        icon: Icon(getIconByString('link')),
                                                        onSelected: () async {
                                                          var selected = await judoSelectActorGardensUpdateWorkingEquipmentDialog(
                                                            context: context,
                                                            ownerStore: targetStore,
                                                            pageStore: pageStore,
                                                            pageConfig: pageConfig,
                                                          );

                                                          if (selected != null) {
                                                            pageStore
                                                                .setWorkingEquipment(targetStore, selected)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }),
                                                    1: JudoMenuItemData(
                                                        value: 1,
                                                        label: AppLocalizations.of(context).lookUpValue(context, 'Add'),
                                                        icon: Icon(getIconByString('add_link')),
                                                        onSelected: () async {
                                                          var selected = await judoSelectActorGardensUpdateWorkingEquipmentDialog(
                                                            context: context,
                                                            ownerStore: targetStore,
                                                            pageStore: pageStore,
                                                            pageConfig: pageConfig,
                                                            dialogTypeAdder: true,
                                                          );

                                                          if (selected != null) {
                                                            pageStore
                                                                .addWorkingEquipment(targetStore, selected)
                                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                          }
                                                        }),
                                                  },
                                                  removeAction: targetStore.internal__updatable
                                                      ? (element) {
                                                          pageStore.removeWorkingEquipment(targetStore, element);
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
                                                    disabled: pageStore.pageState.disabledByLoading || true,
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
                                                    disabled: pageStore.pageState.disabledByLoading || true || targetStore.extraGnome == null,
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
                                              errorMessage: pageStore.validationAttributeErrorMessageMap['welcomeFlower'].message,
                                              label: AppLocalizations.of(context).lookUpValue(context, 'Welcome Flower'),
                                              icon: Icon(getIconByString('filter_vintage')),
                                              disabled: true,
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
                                                var dataInfo = TestOperationParametersActorGardensEditDelicateFlowersMobileTable(context, disabled: true);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: true,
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
                                                        ActorGardensUpdatePageStoreSortComparator.getDelicateFlowersSortComparator(columnIndex, asc),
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
                                                    disabled: pageStore.pageState.disabledByLoading || true || targetStore.oneDaisy == null,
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
                                                var dataInfo = TestOperationParametersActorGardensEditDaisiesMobileTable(context, disabled: true);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: true,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.daisiesTablePagingList,
                                                  sortAscending: pageStore.daisiesSortAsc,
                                                  sortColumnIndex: pageStore.daisiesSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.daisiesSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorGardensUpdatePageStoreSortComparator.getDaisiesSortComparator(columnIndex, asc), targetStore);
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
                                                var dataInfo = TestOperationParametersActorGardensEditRedFlowersMobileTable(context, disabled: true);
                                                return JudoTable(
                                                  key: UniqueKey(),
                                                  disabled: true,
                                                  col: 4.0,
                                                  row: 3.0 - 1,
                                                  dataInfo: dataInfo,
                                                  rowList: pageStore.redFlowersTablePagingList,
                                                  sortAscending: pageStore.redFlowersSortAsc,
                                                  sortColumnIndex: pageStore.redFlowersSortColumnIndex,
                                                  sortInitially: true,
                                                  onSort: (int columnIndex, bool asc) {
                                                    pageStore.redFlowersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorGardensUpdatePageStoreSortComparator.getRedFlowersSortComparator(columnIndex, asc), targetStore);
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
                                                var dataInfo = TestOperationParametersActorGardensEditFlowersMobileTable(context, disabled: true);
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
                                                    pageStore.flowersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                                        ActorGardensUpdatePageStoreSortComparator.getFlowersSortComparator(columnIndex, asc), targetStore);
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
