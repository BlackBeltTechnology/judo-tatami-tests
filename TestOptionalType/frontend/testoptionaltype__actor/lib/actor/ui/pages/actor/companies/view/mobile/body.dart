//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOptionalType::Actor
// Container: mobile

part of actor.ui.pages.actor.companies.view;

Widget getActorCompaniesViewMobilePage(
    BuildContext context, CompanyInfoStore targetStore, ActorCompaniesViewPageStore pageStore, ActorCompaniesViewConfig pageConfig) {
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
                                var dataInfo = TestOptionalTypeActorCompaniesViewBankAccountsMobileTable(context, disabled: false);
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
                                        ActorCompaniesViewPageStoreSortComparator.getBankAccountsSortComparator(columnIndex, asc), targetStore);
                                  },
                                  navigateToViewPageAction: pageConfig.bankAccountsTableConfig.rowClickNavigate
                                      ? (element) async {
                                          if (element != null) {
                                            await navigation.open(Routes.companyInfoBankAccountsViewPage,
                                                arguments: CompanyInfoBankAccountsViewPageArguments(ownerStore: targetStore, targetStore: element));
                                            pageStore
                                                .refreshCompanyInfo(targetStore)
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
                          // AGGREGATION LINK

                          Observer(builder: (_) {
                            return JudoLink(
                              label: AppLocalizations.of(context).lookUpValue(context, 'Main Account'),
                              icon: Icon(getIconByString('table_rows')),
                              disabled: pageStore.pageState.disabledByLoading,
                              readOnly: true,
                              col: 4.0,
                              formatter: (element) {
                                if (element == null) return '';
                                var ret = '';
                                if (element.credit != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.credit != null ? element.credit.toString() : '');
                                }
                                if (element.number != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.number != null ? element.number.toString() : '');
                                }
                                if (element.withdrawal != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.withdrawal != null ? element.withdrawal.toString() : '');
                                }
                                if (element.deposit != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.deposit != null ? element.deposit.toString() : '');
                                }
                                if (element.balance != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.balance != null ? element.balance.toString() : '');
                                }
                                if (element.bankName != null) {
                                  if (ret.length > 0) ret = ret + ' - ';
                                  ret = ret + (element.bankName != null ? element.bankName.toString() : '');
                                }
                                return ret;
                              },
                              data: targetStore.mainAccount,
                              actions: [
                                targetStore.mainAccount != null
                                    ? IconButton(
                                        icon: Icon(
                                          Icons.visibility,
                                        ),
                                        onPressed: pageStore.pageState.disabledByLoading
                                            ? null
                                            : () async {
                                                var response = await navigation.open(Routes.companyInfoMainAccountViewPage,
                                                    arguments:
                                                        CompanyInfoMainAccountViewPageArguments(ownerStore: targetStore, targetStore: targetStore.mainAccount));
                                                if (response != null) {
                                                  pageStore
                                                      .refreshCompanyInfo(targetStore)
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
                              builder: (_) => JudoInputText(
                                    key: UniqueKey(),
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    readOnly: true,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name And Reg Number'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.nameAndRegNumber,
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
