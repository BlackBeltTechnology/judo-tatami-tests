//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForLinks(#application.links)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestOptionalType::Actor
// Page: TestOptionalType::Actor.companies#Create
// Table: mainAccount

part of actor.ui.pages.actor.companies.create;

class ActorCompaniesCreateMainAccountDialogStore extends _ActorCompaniesCreateMainAccountDialogStore with _$ActorCompaniesCreateMainAccountDialogStore {}

abstract class _ActorCompaniesCreateMainAccountDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'credit', attributeLabel: 'credit', filterType: FilterType.boolean),
    FilterStore(attributeName: 'number', attributeLabel: 'number', filterType: FilterType.string),
    FilterStore(attributeName: 'withdrawal', attributeLabel: 'withdrawal', filterType: FilterType.numeric),
    FilterStore(attributeName: 'deposit', attributeLabel: 'deposit', filterType: FilterType.numeric),
    FilterStore(attributeName: 'balance', attributeLabel: 'balance', filterType: FilterType.numeric),
    FilterStore(attributeName: 'bankName', attributeLabel: 'bankName', filterType: FilterType.string),
  ];

  String mask = '{credit,number,withdrawal,deposit,balance,bankName}';

  int tableQueryLimit = (1.0 - 2).round() < 5 ? 5 : (1.0 - 2).round();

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

Future<BankAccountInfoStore> judoSelectActorCompaniesCreateMainAccountDialog(
    {@required BuildContext context,
    ActorCompaniesCreatePageStore pageStore,
    CompanyInfoStore ownerStore,
    bool dialogTypeAdder = false,
    ActorCompaniesCreateConfig pageConfig}) async {
  var dialogHelperStore = ActorCompaniesCreateMainAccountDialogStore();
  dialogHelperStore.numberOfColumns = 6;
  dialogHelperStore.numberOfColumnsAfterFilterHorizontal = pageConfig.mainAccountTableConfig.numberOfColumnsAfterFilterHorizontalInDialog;
  if (pageConfig.mainAccountTableConfig.defaultOpenedFilters.isNotEmpty) {
    dialogHelperStore.availableFilterList.addAll(pageConfig.mainAccountTableConfig.defaultOpenedFilters);
    setFiltersLocalizedLabel(context, dialogHelperStore.availableFilterList);
  }
  if (pageConfig.mainAccountTableConfig.selectableFilters.isNotEmpty) {
    dialogHelperStore.selectableFilters.clear();
    dialogHelperStore.selectableFilters.addAll(pageConfig.mainAccountTableConfig.selectableFilters);
  }

  pageStore
      .getRangeForMainAccount(
        ownerStore,
        queryLimit: dialogHelperStore.tableQueryLimit,
        mask: dialogHelperStore.mask,
      )
      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));

  ObservableList<BankAccountInfoStore> selected = <BankAccountInfoStore>[].asObservable();

  var tableHelperStore = TableHelperStore(selected, (BankAccountInfoStore value) => value?.internal__identifier);
  if (ownerStore.mainAccount != null) {
    tableHelperStore.singleSelected = ownerStore.mainAccount;
  }

  return await showDialog<BankAccountInfoStore>(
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
                                    .getRangeForMainAccount(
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
                                .getRangeForMainAccount(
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
                      switch (pageStore.companyInfoMainAccountStoreRangeFuture.status) {
                        case FutureStatus.pending:
                          return JudoLoadingProgress();
                        case FutureStatus.rejected:
                          return Container();
                        case FutureStatus.fulfilled:
                          var dataInfo = ActorCompaniesCreateMainAccountDialogTable(context, disabled: false);
                          return JudoSelectorTable(
                            key: UniqueKey(),
                            alignment: Alignment.center,
                            disabled: false,
                            collectionSelector: false,
                            col: 1,
                            row: 1.0 - 1 >= 6 ? 1.0 - 1 : 6,
                            dataInfo: dataInfo,
                            sortAscending: pageStore.mainAccountSortAscRange,
                            sortColumnIndex: pageStore.mainAccountSortColumnIndexRange,
                            onSort: (int columnIndex, bool asc) {
                              pageStore.mainAccountSetSortRange(
                                ownerStore,
                                context,
                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                columnIndex,
                                asc,
                                filterStoreList: dialogHelperStore.availableFilterList,
                                mask: dialogHelperStore.mask,
                              );
                            },
                            rowList: pageStore.mainAccountStoreRangeList,
                            dialogTypeAdder: dialogTypeAdder,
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
                            pageStore.mainAccountTableForRangeItemsRangeEnd != 0
                                ? '${pageStore.mainAccountTableForRangeItemsRangeStart} - ${pageStore.mainAccountTableForRangeItemsRangeEnd}'
                                : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                          ),
                        ),
                      ),
                      Observer(
                        builder: (_) => Padding(
                          padding: JudoComponentCustomizer.get().getDefaultPadding(),
                          child: ElevatedButton(
                            onPressed: pageStore.previousButtonEnableForMainAccountRange
                                ? () async {
                                    await pageStore
                                        .getRangeForMainAccount(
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
                            onPressed: pageStore.nextButtonEnableForMainAccountRange
                                ? () async {
                                    await pageStore
                                        .getRangeForMainAccount(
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
                        BankAccountInfoStore result;
                        result = tableHelperStore.singleSelected;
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
