//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: desktop

part of test_actor.ui.pages.test.test_actor.tests.table;

Widget getTestTestActorTestsTableDesktopPage(BuildContext context, TestTestActorTestsTablePageStore pageStore, TestTestActorTestsTableConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return CustomScrollView(slivers: [
    SliverFillRemaining(
      hasScrollBody: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Observer(
          builder: (_) => JudoColumn(
            col: 12.0,
            row: 12.0 + pageStore.getPlusRowSize,
            children: [
              Observer(
                builder: (_) => JudoColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  col: 12.0,
                  row: 12.0 + pageStore.getPlusRowSize,
                  children: [
                    // STATIC TABLE

                    Observer(
                      builder: (_) => JudoColumn(
                        col: 1,
                        row: pageStore.getPlusRowSize as double,
                        children: getInputFilterWidgetsForTablePage(
                            context,
                            pageStore.availableFilterList,
                            pageStore.pageMaxCol,
                            () => pageStore.getTests().catchError((error) => ErrorHandler.showErrorSnack(context, error.message)),
                            pageStore.filtersHorizontalOrientation,
                            pageStore.pageState),
                      ),
                    ),
                    // ignore: missing_return
                    Observer(builder: (_) {
                      switch (pageStore.testActorTestsStoreFuture.status) {
                        case FutureStatus.pending:
                          return JudoLoadingProgress();
                        case FutureStatus.rejected:
                          return Container();
                        case FutureStatus.fulfilled:
                          var dataInfo = FormsTestTestTestActorTestsTableTableDesktopTable(context, disabled: false);
                          return JudoTable(
                            key: UniqueKey(),
                            disabled: pageStore.pageState.disabledByLoading,
                            col: 12.0,
                            row: 12.0 - 1,
                            dataInfo: dataInfo,
                            rowList: pageStore.testsStoreList.asObservable(),
                            sortAscending: pageStore.testsSortAsc,
                            sortColumnIndex: pageStore.testsSortColumnIndex,
                            onSort: (int columnIndex, bool asc) {
                              pageStore.testsSetSort(
                                context,
                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                columnIndex,
                                asc,
                              );
                            },
                            navigateToViewPageAction: pageConfig.testsTableConfig.rowClickNavigate
                                ? (element) async {
                                    if (element != null) {
                                      await navigation.open(Routes.testTestActorTestsViewPage(id: element.internal__signedIdentifier),
                                          arguments: TestTestActorTestsViewPageArguments());
                                      pageStore.getTests().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                    }
                                  }
                                : null,
                            navigateToEditPageAction: (element) async {
                              TestTestFormTOStore cloned = TestTestFormTOStore();
                              cloned.updateWith(element);
                              var res = await navigation.open(Routes.testTestActorTestsUpdatePage,
                                  arguments: TestTestActorTestsUpdatePageArguments(targetStore: cloned));
                              if (res != null) {
                                element.updateWith(cloned);
                                var updated =
                                    await pageStore.updateTestFormTO(element).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                if (updated != null) {
                                  element.updateWith(updated);
                                  pageStore.getTests().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                }
                              }
                            },
                            deleteAction: (element) async {
                              pageStore.deleteTestFormTO(element).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                            },
                          );
                      }
                    }),
                    Padding(
                      padding: JudoComponentCustomizer.get().getNavigationButtonBarPadding(),
                      child: Row(
                        children: [
                          Padding(
                            padding: JudoComponentCustomizer.get().getDefaultPadding(),
                            child: Observer(
                              builder: (_) => Text(
                                pageStore.testsStoreList.length != 0
                                    ? '${pageStore.pageTableItemsRangeStart} - ${pageStore.pageTableItemsRangeStart - 1 + pageStore.testsStoreList.length}'
                                    : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                              ),
                            ),
                          ),
                          Observer(
                            builder: (_) => Padding(
                              padding: JudoComponentCustomizer.get().getDefaultPadding(),
                              child: ElevatedButton(
                                onPressed: pageStore.previousButtonEnable && !pageStore.pageState.disabledByLoading
                                    ? () async {
                                        await pageStore.getTests(isNext: false);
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
                                onPressed: pageStore.nextButtonEnable && !pageStore.pageState.disabledByLoading
                                    ? () async {
                                        await pageStore.getTests(isNext: true);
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
            ],
          ),
        ),
      ]),
    )
  ]);
}
