//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestOptionalType::Actor
// Container: desktop

part of actor.ui.pages.bank_account_info.bank.table;

Widget getBankAccountInfoBankTableDesktopPage(
    BuildContext context, BankAccountInfoStore ownerStore, BankAccountInfoBankTablePageStore pageStore, BankAccountInfoBankTableConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Observer(
            builder: (_) => JudoColumn(
              col: 12.0,
              row: 2.0 + pageStore.getPlusRowSize,
              children: [
                Observer(
                  builder: (_) => JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 12.0,
                    row: 2.0 + pageStore.getPlusRowSize,
                    children: [
                      // ASSOCIATION TABLE

                      Observer(
                        builder: (_) => JudoColumn(
                          col: 1,
                          row: pageStore.getPlusRowSize as double,
                          children: getInputFilterWidgetsForTablePage(
                              context,
                              pageStore.availableFilterList,
                              pageStore.pageMaxCol,
                              () => pageStore.getBank(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message)),
                              pageStore.filtersHorizontalOrientation,
                              pageStore.pageState),
                        ),
                      ),
                      // ignore: missing_return
                      Observer(builder: (_) {
                        switch (pageStore.bankAccountInfoBankStoreFuture.status) {
                          case FutureStatus.pending:
                            return JudoLoadingProgress();
                          case FutureStatus.rejected:
                            return Container();
                          case FutureStatus.fulfilled:
                            var dataInfo = TestOptionalTypeBankAccountInfoBankTableTableDesktopTable(context, disabled: false);
                            return JudoTable(
                              key: UniqueKey(),
                              disabled: pageStore.pageState.disabledByLoading,
                              col: 12.0,
                              dataInfo: dataInfo,
                              rowList: [ownerStore.bank].asObservable(),
                              navigateToViewPageAction: pageConfig.bankTableConfig.rowClickNavigate
                                  ? (element) async {
                                      if (element != null) {
                                        await navigation.open(Routes.bankAccountInfoBankViewPage,
                                            arguments: BankAccountInfoBankViewPageArguments(ownerStore: ownerStore, targetStore: element));
                                        pageStore.getBank(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }
                                  : null,
                            );
                        }
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ]),
      )
    ]),
  );
}
