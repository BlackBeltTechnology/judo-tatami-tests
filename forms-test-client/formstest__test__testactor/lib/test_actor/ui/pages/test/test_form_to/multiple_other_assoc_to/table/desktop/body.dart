//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: desktop

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

Widget getTestTestFormTOMultipleOtherAssocTOTableDesktopPage(BuildContext context, TestTestFormTOStore ownerStore,
    TestTestFormTOMultipleOtherAssocTOTablePageStore pageStore, TestTestFormTOMultipleOtherAssocTOTableConfig pageConfig) {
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
              row: 12.0 + pageStore.getPlusRowSize,
              children: [
                Observer(
                  builder: (_) => JudoColumn(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    col: 12.0,
                    row: 12.0 + pageStore.getPlusRowSize,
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
                              () => pageStore.getMultipleOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message)),
                              pageStore.filtersHorizontalOrientation,
                              pageStore.pageState),
                        ),
                      ),
                      // ignore: missing_return
                      Observer(builder: (_) {
                        switch (pageStore.testFormTOMultipleOtherAssocTOStoreFuture.status) {
                          case FutureStatus.pending:
                            return JudoLoadingProgress();
                          case FutureStatus.rejected:
                            return Container();
                          case FutureStatus.fulfilled:
                            var dataInfo = FormsTestTestTestFormTOMultipleOtherAssocTOTableTableDesktopTable(context, disabled: false);
                            return JudoTable(
                              key: UniqueKey(),
                              disabled: pageStore.pageState.disabledByLoading,
                              col: 12.0,
                              row: 12.0 - 1,
                              dataInfo: dataInfo,
                              rowList: ownerStore.multipleOtherAssocTO,
                              sortAscending: pageStore.multipleOtherAssocTOSortAsc,
                              sortColumnIndex: pageStore.multipleOtherAssocTOSortColumnIndex,
                              onSort: (int columnIndex, bool asc) {
                                pageStore.multipleOtherAssocTOSetSort(
                                  ownerStore,
                                  context,
                                  dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                  columnIndex,
                                  asc,
                                );
                              },
                              navigateToViewPageAction: pageConfig.multipleOtherAssocTOTableConfig.rowClickNavigate
                                  ? (element) async {
                                      if (element != null) {
                                        await navigation.open(Routes.testTestFormTOMultipleOtherAssocTOViewPage,
                                            arguments: TestTestFormTOMultipleOtherAssocTOViewPageArguments(ownerStore: ownerStore, targetStore: element));
                                        pageStore
                                            .getMultipleOtherAssocTO(ownerStore)
                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }
                                  : null,
                              navigateToEditPageAction: (element) async {
                                TestOtherAssocTOStore cloned = TestOtherAssocTOStore.clone(element);
                                var res = await navigation.open(Routes.testTestFormTOMultipleOtherAssocTOUpdatePage,
                                    arguments: TestTestFormTOMultipleOtherAssocTOUpdatePageArguments(targetStore: cloned));
                                if (res != null) {
                                  await pageStore
                                      .updateOtherAssocTO(ownerStore, cloned)
                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                }
                              },
                              deleteAction: (element) async {
                                pageStore.deleteOtherAssocTO(element, ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                              },
                              removeAction: ownerStore.internal__updatable ? (element) => pageStore.removeMultipleOtherAssocTO(ownerStore, element) : null,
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
                                  ownerStore.multipleOtherAssocTO.length != 0
                                      ? '${pageStore.pageTableItemsRangeStart} - ${pageStore.pageTableItemsRangeStart - 1 + ownerStore.multipleOtherAssocTO.length}'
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
                                          await pageStore.getMultipleOtherAssocTO(ownerStore, isNext: false);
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
                                          await pageStore.getMultipleOtherAssocTO(ownerStore, isNext: true);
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
    ]),
  );
}
