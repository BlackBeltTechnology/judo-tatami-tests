//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOptionalType::Actor
// Container: mobile

part of actor.ui.pages.actor.e_companies.view;

Widget getActorECompaniesViewMobilePage(
    BuildContext context, CompanyStore targetStore, ActorECompaniesViewPageStore pageStore, ActorECompaniesViewConfig pageConfig) {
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
            row: 9.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 4.0,
                row: 9.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 4.0,
                    row: 9.0,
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
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.name,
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
                              builder: (_) => JudoButton(
                                    col: 4.0,
                                    disabled: pageStore.pageState.disabledByLoading || false || targetStore.mainBankAccount == null,
                                    onPressed: () async {
                                      var response = await navigation.open(Routes.companyMainBankAccountViewPage,
                                          arguments:
                                              CompanyMainBankAccountViewPageArguments(ownerStore: targetStore, targetStore: targetStore.mainBankAccount));
                                      if (response != null) {
                                        pageStore.refreshCompany(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    },
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Main Bank Account'),
                                    icon: Icon(getIconByString('table_rows')),
                                  )),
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
                                label: AppLocalizations.of(context).lookUpValue(context, 'Bank Accounts'),
                                icon: Icon(getIconByString('table_rows')),
                                iconMargin: 4.0,
                              ),

                              // COMPOSITION TABLE

                              Observer(builder: (_) {
                                var dataInfo = TestOptionalTypeActorECompaniesViewBankAccountsMobileTable(context, disabled: false);
                                return JudoTable(
                                  key: UniqueKey(),
                                  disabled: pageStore.pageState.disabledByLoading,
                                  col: 4.0,
                                  row: 3.0 - 1,
                                  dataInfo: dataInfo,
                                  rowList: pageStore.bankAccountsTablePagingList,
                                  sortAscending: pageStore.bankAccountsSortAsc,
                                  sortColumnIndex: pageStore.bankAccountsSortColumnIndex,
                                  sortInitially: true,
                                  onSort: (int columnIndex, bool asc) {
                                    pageStore.bankAccountsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                        ActorECompaniesViewPageStoreSortComparator.getBankAccountsSortComparator(columnIndex, asc), targetStore);
                                  },
                                  navigateToViewPageAction: pageConfig.bankAccountsTableConfig.rowClickNavigate
                                      ? (element) async {
                                          if (element != null) {
                                            await navigation.open(Routes.companyBankAccountsViewPage,
                                                arguments: CompanyBankAccountsViewPageArguments(ownerStore: targetStore, targetStore: element));
                                            pageStore.refreshCompany(targetStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                          pageStore.bankAccountsTableItemsRangeEnd != 0
                                              ? '${pageStore.bankAccountsTableItemsRangeStart} - ${pageStore.bankAccountsTableItemsRangeEnd}'
                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                        ),
                                      ),
                                    ),
                                    Observer(
                                      builder: (_) => Padding(
                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                        child: ElevatedButton(
                                          onPressed: pageStore.bankAccountsTablePreviousEnable
                                              ? () async {
                                                  pageStore.bankAccountsTablePreviousPage();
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
                                          onPressed: pageStore.bankAccountsTableNextEnable
                                              ? () async {
                                                  pageStore.bankAccountsTableNextPage();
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
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name And Address'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.nameAndAddress,
                                  )),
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
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Reg Number'),
                                    icon: Icon(getIconByString('dialpad')),
                                    initialValue: targetStore.regNumber?.toString(),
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
