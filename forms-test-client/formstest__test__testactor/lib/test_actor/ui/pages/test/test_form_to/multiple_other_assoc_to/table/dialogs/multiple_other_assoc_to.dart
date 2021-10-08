//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: FormsTest::test::TestActor
// Page: FormsTest::test::TestFormTO.multipleOtherAssocTO#Table
// Table: Table

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

class TestTestFormTOMultipleOtherAssocTOTableDialogStore extends _TestTestFormTOMultipleOtherAssocTOTableDialogStore
    with _$TestTestFormTOMultipleOtherAssocTOTableDialogStore {}

abstract class _TestTestFormTOMultipleOtherAssocTOTableDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'attributeeeeee', attributeLabel: 'attributeeeeee', filterType: FilterType.string),
    FilterStore(attributeName: 'integeeeeer', attributeLabel: 'integeeeeer', filterType: FilterType.numeric),
  ];

  String mask = '{attributeeeeee,integeeeeer}';

  int tableQueryLimit = (12.0 - 2).round() < 5 ? 5 : (12.0 - 2).round();

  @computed
  double get getInputWidgetsHeight => availableFilterList.length * JudoComponentCustomizer.get().getLineHeight();

  @computed
  bool get searchButtonEnabled => availableFilterList.isNotEmpty;

  @observable
  ObservableList<FilterStore> availableFilterList = <FilterStore>[].asObservable();

  @action
  void addNewFilter(FilterStore newFilterStore) => availableFilterList.add(FilterStore.clone(newFilterStore));

  @observable
  int numberOfColumns = 0;

  @observable
  int numberOfColumnsAfterFilterHorizontal = 0;

  @computed
  double get filterWidgetsColumnHeight {
    if (isFilterWidgetsBreakable(numberOfColumns, numberOfColumnsAfterFilterHorizontal)) {
      if (availableFilterList.length % 2 == 0) {
        return availableFilterList.length / 2;
      } else {
        return ((availableFilterList.length / 2).truncate() + 1).toDouble();
      }
    } else {
      return availableFilterList.length.toDouble();
    }
  }
}

Future<List<TestOtherAssocTOStore>> judoSelectTestTestFormTOMultipleOtherAssocTOTableDialog(
    {@required BuildContext context,
    TestTestFormTOMultipleOtherAssocTOTablePageStore pageStore,
    TestTestFormTOStore ownerStore,
    bool dialogTypeAdder = false,
    TestTestFormTOMultipleOtherAssocTOTableConfig pageConfig}) async {
  var dialogHelperStore = TestTestFormTOMultipleOtherAssocTOTableDialogStore();
  dialogHelperStore.numberOfColumns = 2;
  dialogHelperStore.numberOfColumnsAfterFilterHorizontal = pageConfig.multipleOtherAssocTOTableConfig.numberOfColumnsAfterFilterHorizontalInDialog;
  if (pageConfig.multipleOtherAssocTOTableConfig.defaultOpenedFilters.isNotEmpty) {
    dialogHelperStore.availableFilterList.addAll(pageConfig.multipleOtherAssocTOTableConfig.defaultOpenedFilters);
    setFiltersLocalizedLabel(context, dialogHelperStore.availableFilterList);
  }
  if (pageConfig.multipleOtherAssocTOTableConfig.selectableFilters.isNotEmpty) {
    dialogHelperStore.selectableFilters.clear();
    dialogHelperStore.selectableFilters.addAll(pageConfig.multipleOtherAssocTOTableConfig.selectableFilters);
  }

  pageStore
      .getRangeForMultipleOtherAssocTO(
        ownerStore,
        queryLimit: dialogHelperStore.tableQueryLimit,
        mask: dialogHelperStore.mask,
      )
      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));

  ObservableList<TestOtherAssocTOStore> selected = ObservableList.of(ownerStore.multipleOtherAssocTO);
  List<TestOtherAssocTOStore> alreadyAddedItems = List.of(selected);

  var tableHelperStore = TableHelperStore(selected, (TestOtherAssocTOStore value) => value?.internal__identifier);

  return await showDialog<List<TestOtherAssocTOStore>>(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: SingleChildScrollView(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).requestFocus(new FocusNode()),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    JudoPopupButton(
                      col: 1,
                      alignment: Alignment.center,
                      icon: Icon(Icons.add),
                      label: AppLocalizations.of(context).lookUpValue(context, 'Add Filter'),
                      items: Map<FilterStore, JudoMenuItemData>.fromIterable(dialogHelperStore.selectableFilters,
                          key: (item) => item,
                          value: (item) => JudoMenuItemData(
                              value: item,
                              label: AppLocalizations.of(context).lookUpValue(context, item.attributeLabel),
                              onSelected: () {
                                item.setWidgetLabel(context);
                                dialogHelperStore.addNewFilter(item);
                              })),
                    ),
                    Observer(
                      builder: (_) => dialogHelperStore.searchButtonEnabled
                          ? JudoButton(
                              col: 1,
                              alignment: Alignment.center,
                              icon: Icon(Icons.search),
                              label: AppLocalizations.of(context).lookUpValue(context, 'Search'),
                              onPressed: () async {
                                pageStore
                                    .getRangeForMultipleOtherAssocTO(
                                      ownerStore,
                                      queryLimit: dialogHelperStore.tableQueryLimit,
                                      filterStoreList: dialogHelperStore.availableFilterList,
                                      mask: dialogHelperStore.mask,
                                    )
                                    .catchError((error) => ErrorHandler.showErrorSnack(context, error));
                              },
                            )
                          : JudoSpacer(col: 1),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Observer(
                      builder: (_) => JudoColumn(
                        col: 1,
                        row: dialogHelperStore.filterWidgetsColumnHeight,
                        children: getInputFilterWidgetsForDialog(
                            context,
                            dialogHelperStore.availableFilterList,
                            () => pageStore
                                .getRangeForMultipleOtherAssocTO(
                                  ownerStore,
                                  queryLimit: dialogHelperStore.tableQueryLimit,
                                  filterStoreList: dialogHelperStore.availableFilterList,
                                  mask: dialogHelperStore.mask,
                                )
                                .catchError((error) => ErrorHandler.showErrorSnack(context, error)),
                            dialogHelperStore.numberOfColumns,
                            dialogHelperStore.numberOfColumnsAfterFilterHorizontal,
                            pageStore.pageState),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    // ignore: missing_return
                    Observer(builder: (_) {
                      switch (pageStore.testFormTOMultipleOtherAssocTOStoreRangeFuture.status) {
                        case FutureStatus.pending:
                          return JudoLoadingProgress();
                        case FutureStatus.rejected:
                          return Container();
                        case FutureStatus.fulfilled:
                          var dataInfo = TestTestFormTOMultipleOtherAssocTOTableDialogTable(context, disabled: false);
                          return JudoSelectorTable(
                            key: UniqueKey(),
                            alignment: Alignment.center,
                            disabled: false,
                            collectionSelector: true,
                            col: 1,
                            row: 12.0 - 1 >= 6 ? 12.0 - 1 : 6,
                            dataInfo: dataInfo,
                            sortAscending: pageStore.multipleOtherAssocTOSortAscRange,
                            sortColumnIndex: pageStore.multipleOtherAssocTOSortColumnIndexRange,
                            onSort: (int columnIndex, bool asc) {
                              pageStore.multipleOtherAssocTOSetSortRange(
                                ownerStore,
                                context,
                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                columnIndex,
                                asc,
                                filterStoreList: dialogHelperStore.availableFilterList,
                                mask: dialogHelperStore.mask,
                              );
                            },
                            rowList: pageStore.multipleOtherAssocTOStoreRangeList,
                            dialogTypeAdder: dialogTypeAdder,
                            alreadyAddedItemsComparator: (TestOtherAssocTOStore element) =>
                                alreadyAddedItems.firstWhere((selected) => tableHelperStore.getId(element) == tableHelperStore.getId(selected),
                                    orElse: () => null) !=
                                null,
                            multiSelectAction: (TestOtherAssocTOStore element) => tableHelperStore.selectRow(element),
                            singleSelectAction: (TestOtherAssocTOStore element) => tableHelperStore.singleSelectRow(element),
                            multiSelectedComparator: (TestOtherAssocTOStore element) =>
                                tableHelperStore.selected
                                    .firstWhere((selected) => tableHelperStore.getId(element) == tableHelperStore.getId(selected), orElse: () => null) !=
                                null,
                            singleSelectedComparator: (TestOtherAssocTOStore element) =>
                                tableHelperStore.getId(tableHelperStore.singleSelected) == tableHelperStore.getId(element),
                          );
                      }
                    }),
                  ],
                ),
                Padding(
                  padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                  child: Row(
                    children: [
                      Padding(
                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                        child: Observer(
                          builder: (_) => Text(
                            pageStore.multipleOtherAssocTOTableForRangeItemsRangeEnd != 0
                                ? '${pageStore.multipleOtherAssocTOTableForRangeItemsRangeStart} - ${pageStore.multipleOtherAssocTOTableForRangeItemsRangeEnd}'
                                : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                          ),
                        ),
                      ),
                      Observer(
                        builder: (_) => Padding(
                          padding: JudoComponentCustomizer.get().getDefaultPadding(),
                          child: ElevatedButton(
                            onPressed: pageStore.previousButtonEnableForMultipleOtherAssocTORange
                                ? () async {
                                    await pageStore
                                        .getRangeForMultipleOtherAssocTO(
                                          ownerStore,
                                          queryLimit: dialogHelperStore.tableQueryLimit,
                                          filterStoreList: dialogHelperStore.availableFilterList,
                                          mask: dialogHelperStore.mask,
                                          isNext: false,
                                        )
                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                            onPressed: pageStore.nextButtonEnableForMultipleOtherAssocTORange
                                ? () async {
                                    await pageStore
                                        .getRangeForMultipleOtherAssocTO(
                                          ownerStore,
                                          queryLimit: dialogHelperStore.tableQueryLimit,
                                          filterStoreList: dialogHelperStore.availableFilterList,
                                          mask: dialogHelperStore.mask,
                                          isNext: true,
                                        )
                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Observer(
              builder: (_) => ElevatedButton(
                child: Text(AppLocalizations.of(context).lookUpValue(context, 'Select')),
                onPressed: tableHelperStore.selectButtonEnabled
                    ? () {
                        List<TestOtherAssocTOStore> result;
                        if (dialogTypeAdder) {
                          result = selected
                              .where((element) =>
                                  alreadyAddedItems.firstWhere((selected) => tableHelperStore.getId(element) == tableHelperStore.getId(selected),
                                      orElse: () => null) ==
                                  null)
                              .toList();
                        } else {
                          result = selected;
                        }
                        Navigator.of(context).pop(result);
                      }
                    : null,
              ),
            ),
          ),
        ],
      );
    },
  );
}
