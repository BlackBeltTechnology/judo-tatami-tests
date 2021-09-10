//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForLinks(#application.links)
// Path expression: #dialogPath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/select_dialog.dart.hbs
// Application: TestTransientFields::Actor
// Page: TestTransientFields::Campaign.calculateMessage#Input
// Table: manager

part of actor.ui.pages.campaign.calculate_message.operation_input;

class CampaignCalculateMessageOperationInputManagerDialogStore extends _CampaignCalculateMessageOperationInputManagerDialogStore
    with _$CampaignCalculateMessageOperationInputManagerDialogStore {}

abstract class _CampaignCalculateMessageOperationInputManagerDialogStore with Store {
  final List<FilterStore> selectableFilters = [
    FilterStore(attributeName: 'name', attributeLabel: 'Name', filterType: FilterType.string),
    FilterStore(attributeName: 'email', attributeLabel: 'Email', filterType: FilterType.string),
  ];

  // String mask = '{name,email}';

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

Future<ManagerStore> judoSelectCampaignCalculateMessageOperationInputManagerDialog(
    {@required BuildContext context,
    CampaignCalculateMessageOperationInputPageStore pageStore,
    ConfirmationRequestStore ownerStore,
    bool dialogTypeAdder = false,
    CampaignCalculateMessageOperationInputConfig pageConfig}) async {
  var dialogHelperStore = CampaignCalculateMessageOperationInputManagerDialogStore();
  dialogHelperStore.numberOfColumns = 2;
  dialogHelperStore.numberOfColumnsAfterFilterHorizontal = pageConfig.managerTableConfig.numberOfColumnsAfterFilterHorizontalInDialog;
  if (pageConfig.managerTableConfig.defaultOpenedFilters.isNotEmpty) {
    dialogHelperStore.availableFilterList.addAll(pageConfig.managerTableConfig.defaultOpenedFilters);
    setFiltersLocalizedLabel(context, dialogHelperStore.availableFilterList);
  }
  if (pageConfig.managerTableConfig.selectableFilters.isNotEmpty) {
    dialogHelperStore.selectableFilters.clear();
    dialogHelperStore.selectableFilters.addAll(pageConfig.managerTableConfig.selectableFilters);
  }

  pageStore
      .getRangeForManager(
        ownerStore,
        queryLimit: dialogHelperStore.tableQueryLimit,
        // mask: dialogHelperStore.mask,
      )
      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));

  ObservableList<ManagerStore> selected = <ManagerStore>[].asObservable();

  var tableHelperStore = TableHelperStore(selected, (ManagerStore value) => value?.internal__identifier);
  if (ownerStore.manager != null) {
    tableHelperStore.singleSelected = ownerStore.manager;
  }

  return await showDialog<ManagerStore>(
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
                                    .getRangeForManager(
                                      ownerStore,
                                      queryLimit: dialogHelperStore.tableQueryLimit,
                                      filterStoreList: dialogHelperStore.availableFilterList,
                                      // mask: dialogHelperStore.mask,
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
                                .getRangeForManager(
                                  ownerStore,
                                  queryLimit: dialogHelperStore.tableQueryLimit,
                                  filterStoreList: dialogHelperStore.availableFilterList,
                                  // mask: dialogHelperStore.mask,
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
                      switch (pageStore.confirmationRequestManagerStoreRangeFuture.status) {
                        case FutureStatus.pending:
                          return JudoLoadingProgress();
                        case FutureStatus.rejected:
                          return Container();
                        case FutureStatus.fulfilled:
                          var dataInfo = CampaignCalculateMessageOperationInputManagerDialogTable(context, disabled: false);
                          return JudoSelectorTable(
                            key: UniqueKey(),
                            alignment: Alignment.center,
                            disabled: false,
                            collectionSelector: false,
                            col: 1,
                            row: 1.0 - 1 >= 6 ? 1.0 - 1 : 6,
                            dataInfo: dataInfo,
                            sortAscending: pageStore.managerSortAscRange,
                            sortColumnIndex: pageStore.managerSortColumnIndexRange,
                            onSort: (int columnIndex, bool asc) {
                              pageStore.managerSetSortRange(
                                ownerStore,
                                context,
                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                columnIndex,
                                asc,
                                filterStoreList: dialogHelperStore.availableFilterList,
                                // mask: dialogHelperStore.mask,
                              );
                            },
                            rowList: pageStore.managerStoreRangeList,
                            dialogTypeAdder: dialogTypeAdder,
                            multiSelectAction: (ManagerStore element) => tableHelperStore.selectRow(element),
                            singleSelectAction: (ManagerStore element) => tableHelperStore.singleSelectRow(element),
                            multiSelectedComparator: (ManagerStore element) =>
                                tableHelperStore.selected
                                    .firstWhere((selected) => tableHelperStore.getId(element) == tableHelperStore.getId(selected), orElse: () => null) !=
                                null,
                            singleSelectedComparator: (ManagerStore element) =>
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
                            pageStore.managerTableForRangeItemsRangeEnd != 0
                                ? '${pageStore.managerTableForRangeItemsRangeStart} - ${pageStore.managerTableForRangeItemsRangeEnd}'
                                : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                          ),
                        ),
                      ),
                      Observer(
                        builder: (_) => Padding(
                          padding: JudoComponentCustomizer.get().getDefaultPadding(),
                          child: ElevatedButton(
                            onPressed: pageStore.previousButtonEnableForManagerRange
                                ? () async {
                                    await pageStore
                                        .getRangeForManager(
                                          ownerStore,
                                          queryLimit: dialogHelperStore.tableQueryLimit,
                                          filterStoreList: dialogHelperStore.availableFilterList,
                                          // mask: dialogHelperStore.mask,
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
                            onPressed: pageStore.nextButtonEnableForManagerRange
                                ? () async {
                                    await pageStore
                                        .getRangeForManager(
                                          ownerStore,
                                          queryLimit: dialogHelperStore.tableQueryLimit,
                                          filterStoreList: dialogHelperStore.availableFilterList,
                                          // mask: dialogHelperStore.mask,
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
                        ManagerStore result;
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
