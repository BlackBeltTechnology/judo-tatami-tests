//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_actor.tests.update;

Widget getTestTestActorTestsUpdateMobilePage(BuildContext context, TestTestFormTOStore targetStore, TestTestActorTestsUpdatePageStore pageStore,
    TestTestActorTestsUpdateConfig pageConfig, Map inputWidgetKeyMap) {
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
            row: 21.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 21.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 21.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 1.0,
                        children: [
                          Observer(
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['booleanAttribute'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Boolean Attribute'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.booleanAttribute,
                              onChanged: (value) {
                                targetStore.setBooleanAttribute(value);
                                if (pageConfig.postBooleanAttributeChanged != null) {
                                  pageConfig.postBooleanAttributeChanged(targetStore.booleanAttribute, pageStore: pageStore, targetStore: targetStore);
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
                            builder: (_) => JudoDateInput(
                              key: inputWidgetKeyMap['dateAttribute'],
                              errorMessage: pageStore.validationAttributeErrorMessageMap['dateAttribute'].message,
                              col: 4.0,

                              initialDate: targetStore.dateAttribute,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Date Attribute'),

                              icon: Icon(getIconByString('calendar_today')),
                              readOnly: false,

                              onChanged: (value) {
                                targetStore.setDateAttribute(value);
                                if (pageConfig.postDateAttributeChanged != null) {
                                  pageConfig.postDateAttributeChanged(targetStore.dateAttribute, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
                              firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                              lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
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
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['timeStampEnabler'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Time Stamp Enabler'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.timeStampEnabler,
                              readOnly: true,
                              onChanged: (value) {
                                targetStore.setTimeStampEnabler(value);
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
                              builder: (_) => JudoNumericInput(
                                    key: inputWidgetKeyMap['integerAttribute'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['integerAttribute'].message,
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Integer Attribute'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.integerAttribute?.toString(),
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setIntegerAttribute(int.tryParse(value)),
                                    onBlur: () {
                                      if (pageConfig.postIntegerAttributeChanged != null) {
                                        pageConfig.postIntegerAttributeChanged(targetStore.integerAttribute, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['stringAttribute'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['stringAttribute'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'String Attribute'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.stringAttribute,
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setStringAttribute(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postStringAttributeChanged != null) {
                                        pageConfig.postStringAttributeChanged(targetStore.stringAttribute, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['testAttribute'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['testAttribute'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Test Attribute'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.testAttribute,
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setTestAttribute(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postTestAttributeChanged != null) {
                                        pageConfig.postTestAttributeChanged(targetStore.testAttribute, pageStore: pageStore, targetStore: targetStore);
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
                                    key: inputWidgetKeyMap['textAttribute'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['textAttribute'].message,
                                    col: 4.0,
                                    maxLength: 250 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Text Attribute'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.textAttribute,
                                    readOnly: false,
                                    onChanged: (value) => targetStore.setTextAttribute(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postTextAttributeChanged != null) {
                                        pageConfig.postTextAttributeChanged(targetStore.textAttribute, pageStore: pageStore, targetStore: targetStore);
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
                            builder: (_) => JudoDateTimeInput(
                              key: inputWidgetKeyMap['timestampAttribute'],
                              errorMessage: pageStore.validationAttributeErrorMessageMap['timestampAttribute'].message,
                              col: 4.0,

                              use24HourFormat: true,
                              initialDate: targetStore.timestampAttribute,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Timestamp Attribute'),
                              icon: Icon(getIconByString('schedule')),

                              onChanged: (value) {
                                targetStore.setTimestampAttribute(value);
                                if (pageConfig.postTimestampAttributeChanged != null) {
                                  pageConfig.postTimestampAttributeChanged(targetStore.timestampAttribute, pageStore: pageStore, targetStore: targetStore);
                                }
                              },
                              firstDate: DateTime(DateTime.now().year - 5), // TODO: revisit this line
                              lastDate: DateTime(DateTime.now().year + 5), // TODO: revisit this line
                              readOnly: false,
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
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              errorMessage: pageStore.validationAttributeErrorMessageMap['integerEnabler'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Integer Enabler'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.integerEnabler,
                              readOnly: true,
                              onChanged: (value) {
                                targetStore.setIntegerEnabler(value);
                              },
                            ),
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 4.0,
                        row: 8.0,
                        children: [
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            col: 4.0,
                            row: 8.0,
                            children: [
                              JudoLabel(
                                col: 4.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Multiple Others'),
                                icon: Icon(getIconByString('table_rows')),
                                iconMargin: 4.0,
                              ),

                              // COMPOSITION TABLE

                              Observer(builder: (_) {
                                var dataInfo = FormsTestTestTestActorTestsEditMultipleOthersMobileTable(context, disabled: true);
                                return JudoTable(
                                  key: UniqueKey(),
                                  disabled: true,
                                  col: 4.0,
                                  row: 7.0 - 1,
                                  dataInfo: dataInfo,
                                  rowList: pageStore.multipleOthersTablePagingList,
                                  sortAscending: pageStore.multipleOthersSortAsc,
                                  sortColumnIndex: pageStore.multipleOthersSortColumnIndex,
                                  sortInitially: true,
                                  onSort: (int columnIndex, bool asc) {
                                    pageStore.multipleOthersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                        TestTestActorTestsUpdatePageStoreSortComparator.getMultipleOthersSortComparator(columnIndex, asc), targetStore);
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
                                          pageStore.multipleOthersTableItemsRangeEnd != 0
                                              ? '${pageStore.multipleOthersTableItemsRangeStart} - ${pageStore.multipleOthersTableItemsRangeEnd}'
                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                        ),
                                      ),
                                    ),
                                    Observer(
                                      builder: (_) => Padding(
                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                        child: ElevatedButton(
                                          onPressed: pageStore.multipleOthersTablePreviousEnable
                                              ? () async {
                                                  pageStore.multipleOthersTablePreviousPage();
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
                                          onPressed: pageStore.multipleOthersTableNextEnable
                                              ? () async {
                                                  pageStore.multipleOthersTableNextPage();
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
                        row: 1.0,
                        children: [
                          // COMPOSITION LINK

                          Observer(builder: (_) {
                            return JudoLink(
                              errorMessage: pageStore.validationAttributeErrorMessageMap['oneOther'].message,
                              label: AppLocalizations.of(context).lookUpValue(context, 'One Other'),
                              icon: Icon(getIconByString('table_rows')),
                              disabled: true,
                              readOnly: false,
                              col: 4.0,
                              formatter: (element) {
                                if (element == null) return '';
                                var ret = '';
                                if (element.attr1 != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.attr1 != null ? element.attr1.toString() : '');
                                }
                                if (element.attr2 != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.attr2 != null ? element.attr2.toString() : '');
                                }
                                return ret;
                              },
                              data: targetStore.oneOther,
                              actions: [],
                            );
                          }),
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Multiple Other Assoc TO'),
                                    icon: Icon(getIconByString('table_rows')),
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
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || true || targetStore.oneOtherAssocTO == null,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'One Other Assoc TO'),
                                    icon: Icon(getIconByString('table_rows')),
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
                                    loadingState: pageStore.actionLoadingState,
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Toljad neki'),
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
