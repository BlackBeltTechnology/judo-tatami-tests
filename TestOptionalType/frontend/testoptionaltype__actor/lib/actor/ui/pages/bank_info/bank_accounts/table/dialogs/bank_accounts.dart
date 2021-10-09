//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestOptionalType::Actor
// Page: TestOptionalType::BankInfo.bankAccounts#Table
// Table: Table

part of actor.ui.pages.bank_info.bank_accounts.table;

class BankInfoBankAccountsTableDialogStore extends _BankInfoBankAccountsTableDialogStore with _$BankInfoBankAccountsTableDialogStore {}

abstract class _BankInfoBankAccountsTableDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'credit', attributeLabel: 'credit', filterType: FilterType.boolean),
    FilterStore(attributeName: 'number', attributeLabel: 'number', filterType: FilterType.string),
    FilterStore(attributeName: 'withdrawal', attributeLabel: 'withdrawal', filterType: FilterType.numeric),
    FilterStore(attributeName: 'deposit', attributeLabel: 'deposit', filterType: FilterType.numeric),
    FilterStore(attributeName: 'balance', attributeLabel: 'balance', filterType: FilterType.numeric),
    FilterStore(attributeName: 'bankName', attributeLabel: 'bankName', filterType: FilterType.string),
  ];

  String mask = '{credit,number,withdrawal,deposit,balance,bankName}';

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

Future<List<BankAccountInfoStore>> judoSelectBankInfoBankAccountsTableDialog(
    {@required BuildContext context,
    BankInfoBankAccountsTablePageStore pageStore,
    BankInfoStore ownerStore,
    bool dialogTypeAdder = false,
    BankInfoBankAccountsTableConfig pageConfig}) async {
  var dialogHelperStore = BankInfoBankAccountsTableDialogStore();
  dialogHelperStore.numberOfColumns = 6;
  dialogHelperStore.numberOfColumnsAfterFilterHorizontal = pageConfig.bankAccountsTableConfig.numberOfColumnsAfterFilterHorizontalInDialog;
  if (pageConfig.bankAccountsTableConfig.defaultOpenedFilters.isNotEmpty) {
    dialogHelperStore.availableFilterList.addAll(pageConfig.bankAccountsTableConfig.defaultOpenedFilters);
    setFiltersLocalizedLabel(context, dialogHelperStore.availableFilterList);
  }
  if (pageConfig.bankAccountsTableConfig.selectableFilters.isNotEmpty) {
    dialogHelperStore.selectableFilters.clear();
    dialogHelperStore.selectableFilters.addAll(pageConfig.bankAccountsTableConfig.selectableFilters);
  }

  pageStore
      .getRangeForBankAccounts(
        ownerStore,
        queryLimit: dialogHelperStore.tableQueryLimit,
        mask: dialogHelperStore.mask,
      )
      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));

  ObservableList<BankAccountInfoStore> selected = ObservableList.of(ownerStore.bankAccounts);
  List<BankAccountInfoStore> alreadyAddedItems = List.of(selected);

  var tableHelperStore = TableHelperStore(selected, (BankAccountInfoStore value) => value?.internal__identifier);

  return await showDialog<List<BankAccountInfoStore>>(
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
                                    .getRangeForBankAccounts(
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
                                .getRangeForBankAccounts(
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
                      switch (pageStore.bankInfoBankAccountsStoreRangeFuture.status) {
                        case FutureStatus.pending:
                          return JudoLoadingProgress();
                        case FutureStatus.rejected:
                          return Container();
                        case FutureStatus.fulfilled:
                          var dataInfo = BankInfoBankAccountsTableDialogTable(context, disabled: false);
                          return JudoSelectorTable(
                            key: UniqueKey(),
                            alignment: Alignment.center,
                            disabled: false,
                            collectionSelector: true,
                            col: 1,
                            row: 12.0 - 1 >= 6 ? 12.0 - 1 : 6,
                            dataInfo: dataInfo,
                            sortAscending: pageStore.bankAccountsSortAscRange,
                            sortColumnIndex: pageStore.bankAccountsSortColumnIndexRange,
                            onSort: (int columnIndex, bool asc) {
                              pageStore.bankAccountsSetSortRange(
                                ownerStore,
                                context,
                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                columnIndex,
                                asc,
                                filterStoreList: dialogHelperStore.availableFilterList,
                                mask: dialogHelperStore.mask,
                              );
                            },
                            rowList: pageStore.bankAccountsStoreRangeList,
                            dialogTypeAdder: dialogTypeAdder,
                            alreadyAddedItemsComparator: (BankAccountInfoStore element) =>
                                alreadyAddedItems.firstWhere((selected) => tableHelperStore.getId(element) == tableHelperStore.getId(selected),
                                    orElse: () => null) !=
                                null,
                            multiSelectAction: (BankAccountInfoStore element) => tableHelperStore.selectRow(element),
                            singleSelectAction: (BankAccountInfoStore element) => tableHelperStore.singleSelectRow(element),
                            multiSelectedComparator: (BankAccountInfoStore element) =>
                                tableHelperStore.selected
                                    .firstWhere((selected) => tableHelperStore.getId(element) == tableHelperStore.getId(selected), orElse: () => null) !=
                                null,
                            singleSelectedComparator: (BankAccountInfoStore element) =>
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
                            pageStore.bankAccountsTableForRangeItemsRangeEnd != 0
                                ? '${pageStore.bankAccountsTableForRangeItemsRangeStart} - ${pageStore.bankAccountsTableForRangeItemsRangeEnd}'
                                : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                          ),
                        ),
                      ),
                      Observer(
                        builder: (_) => Padding(
                          padding: JudoComponentCustomizer.get().getDefaultPadding(),
                          child: ElevatedButton(
                            onPressed: pageStore.previousButtonEnableForBankAccountsRange
                                ? () async {
                                    await pageStore
                                        .getRangeForBankAccounts(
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
                            onPressed: pageStore.nextButtonEnableForBankAccountsRange
                                ? () async {
                                    await pageStore
                                        .getRangeForBankAccounts(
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
                        List<BankAccountInfoStore> result;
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
