//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: mobile

part of test_actor.ui.pages.test.test_actor.tests.view;

Widget getTestTestActorTestsViewMobilePage(
    BuildContext context, TestTestFormTOStore targetStore, TestTestActorTestsViewPageStore pageStore, TestTestActorTestsViewConfig pageConfig) {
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
                              label: AppLocalizations.of(context).lookUpValue(context, 'Boolean Attribute'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.booleanAttribute,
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
                              key: UniqueKey(),
                              col: 4.0,
                              initialDate: targetStore.dateAttribute,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Date Attribute'),
                              icon: Icon(getIconByString('calendar_today')),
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
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Time Stamp Enabler'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.timeStampEnabler,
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
                              builder: (_) => JudoNumericInput(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Integer Attribute'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.integerAttribute?.toString(),
                                    readOnly: true,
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'String Attribute'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.stringAttribute,
                                    readOnly: true,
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Test Attribute'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.testAttribute,
                                    readOnly: true,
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
                                    maxLength: 250 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Text Attribute'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.textAttribute,
                                    readOnly: true,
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
                              key: UniqueKey(),
                              col: 4.0,
                              use24HourFormat: true,
                              initialDate: targetStore.timestampAttribute,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Timestamp Attribute'),
                              icon: Icon(getIconByString('schedule')),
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
                            builder: (_) => JudoSwitch(
                              col: 4.0,
                              label: AppLocalizations.of(context).lookUpValue(context, 'Integer Enabler'),
                              icon: Icon(getIconByString('check_box')),
                              initialValue: targetStore.integerEnabler,
                              readOnly: true,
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
                                var dataInfo = FormsTestTestTestActorTestsViewMultipleOthersMobileTable(context, disabled: false);
                                return JudoTable(
                                  key: UniqueKey(),
                                  disabled: pageStore.pageState.disabledByLoading,
                                  col: 4.0,
                                  row: 7.0 - 1,
                                  dataInfo: dataInfo,
                                  rowList: pageStore.multipleOthersTablePagingList,
                                  sortAscending: pageStore.multipleOthersSortAsc,
                                  sortColumnIndex: pageStore.multipleOthersSortColumnIndex,
                                  sortInitially: true,
                                  onSort: (int columnIndex, bool asc) {
                                    pageStore.multipleOthersSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                        TestTestActorTestsViewPageStoreSortComparator.getMultipleOthersSortComparator(columnIndex, asc), targetStore);
                                  },
                                  tableActions: {
                                    0: JudoMenuItemData(
                                        value: 0,
                                        label: AppLocalizations.of(context).lookUpValue(context, 'Create'),
                                        icon: Icon(getIconByString('note_add')),
                                        onSelected: () async {
                                          var created = await navigation.open(Routes.testTestFormTOMultipleOthersCreatePage,
                                              arguments: TestTestFormTOMultipleOthersCreatePageArguments(ownerStore: targetStore));
                                          if (created != null) {
                                            pageStore
                                                .createMultipleOthers(targetStore, created)
                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        }),
                                  },
                                  navigateToViewPageAction: pageConfig.multipleOthersTableConfig.rowClickNavigate
                                      ? (element) async {
                                          if (element != null) {
                                            await navigation.open(Routes.testTestFormTOMultipleOthersViewPage,
                                                arguments: TestTestFormTOMultipleOthersViewPageArguments(ownerStore: targetStore, targetStore: element));
                                            pageStore.refreshTestFormTO(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        }
                                      : null,
                                  navigateToEditPageAction: (element) async {
                                    pageStore.pageState.disabledByLoading = true;
                                    TestOtherTOStore cloned = TestOtherTOStore.clone(element);
                                    var res = await navigation.open(Routes.testTestFormTOMultipleOthersUpdatePage,
                                        arguments: TestTestFormTOMultipleOthersUpdatePageArguments(targetStore: cloned));
                                    if (res != null) {
                                      await pageStore
                                          .updateMultipleOthersOtherTO(cloned, targetStore)
                                          .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                    }
                                    pageStore.pageState.disabledByLoading = false;
                                  },
                                  deleteAction: (element) async {
                                    pageStore
                                        .deleteMultipleOthersOtherTO(element, targetStore)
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
                              label: AppLocalizations.of(context).lookUpValue(context, 'One Other'),
                              icon: Icon(getIconByString('table_rows')),
                              disabled: pageStore.pageState.disabledByLoading,
                              readOnly: true,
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
                              actions: [
                                targetStore.oneOther != null
                                    ? IconButton(
                                        icon: Icon(
                                          Icons.visibility,
                                        ),
                                        onPressed: () async {
                                          var response = await navigation.open(Routes.testTestFormTOOneOtherViewPage,
                                              arguments: TestTestFormTOOneOtherViewPageArguments(ownerStore: targetStore, targetStore: targetStore.oneOther));
                                          if (response != null) {
                                            pageStore.refreshTestFormTO(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        })
                                    : null,
                                targetStore.internal__updatable && targetStore.oneOther == null
                                    ? IconButton(
                                        icon: Icon(
                                          Icons.note_add,
                                        ),
                                        onPressed: () async {
                                          var created = await navigation.open(Routes.testTestFormTOOneOtherCreatePage,
                                              arguments: TestTestFormTOOneOtherCreatePageArguments(ownerStore: targetStore));
                                          if (created != null) {
                                            pageStore
                                                .createOneOther(targetStore, created)
                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        })
                                    : null,
                                (targetStore.oneOther != null && targetStore.oneOther.internal__updatable)
                                    ? IconButton(
                                        icon: Icon(
                                          Icons.edit,
                                        ),
                                        onPressed: () async {
                                          pageStore.pageState.disabledByLoading = true;
                                          TestOtherTOStore cloned = TestOtherTOStore.clone(targetStore.oneOther);
                                          var res = await navigation.open(Routes.testTestFormTOOneOtherUpdatePage,
                                              arguments: TestTestFormTOOneOtherUpdatePageArguments(targetStore: cloned));
                                          if (res != null) {
                                            await pageStore
                                                .updateOneOtherOtherTO(cloned, targetStore)
                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                          pageStore.pageState.disabledByLoading = false;
                                        })
                                    : null,
                                (targetStore.oneOther != null && targetStore.oneOther.internal__deletable)
                                    ? IconButton(
                                        icon: Icon(
                                          Icons.delete_forever,
                                        ),
                                        onPressed: () async {
                                          pageStore
                                              .deleteOneOtherOtherTO(targetStore.oneOther, targetStore)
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
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoButton(
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      await navigation.open(Routes.testTestFormTOMultipleOtherAssocTOTablePage,
                                          arguments: TestTestFormTOMultipleOtherAssocTOTablePageArguments(ownerStore: targetStore));
                                    },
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
                                    disabled: pageStore.pageState.disabledByLoading || false || targetStore.oneOtherAssocTO == null,
                                    onPressed: () async {
                                      var response = await navigation.open(Routes.testTestFormTOOneOtherAssocTOViewPage,
                                          arguments: TestTestFormTOOneOtherAssocTOViewPageArguments(
                                              ownerStore: targetStore, targetStore: targetStore.oneOtherAssocTO));
                                      if (response != null) {
                                        pageStore.refreshTestFormTO(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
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
                                    disabled: pageStore.pageState.disabledByLoading || false,
                                    onPressed: () async {
                                      var ret = await navigation.open(Routes.testTestFormTOActionOperationInputPage, arguments:
                                          TestTestFormTOActionOperationInputPageArguments(
                                              operationCall: (TestActionInputStore input, TestTestFormTOActionOperationInputPageStore inputPageStore) async {
                                        bool callSuccessful = true;

                                        await pageStore.formsTestTestTestFormTOAction(input, targetStore).catchError((error) {
                                          ErrorHandler.showErrorSnack(context, error.message,
                                              validationAttributeErrorMessageMap: inputPageStore.validationAttributeErrorMessageMap);
                                          callSuccessful = false;
                                        });
                                        return callSuccessful;
                                      }));

                                      if (ret != null) {
                                        await pageStore
                                            .refreshTestFormTO(targetStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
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
