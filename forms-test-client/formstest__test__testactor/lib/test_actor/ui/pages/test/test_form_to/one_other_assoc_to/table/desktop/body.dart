//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: FormsTest::test::TestActor
// Container: desktop

part of test_actor.ui.pages.test.test_form_to.one_other_assoc_to.table;

Widget getTestTestFormTOOneOtherAssocTOTableDesktopPage(BuildContext context, TestTestFormTOStore ownerStore,
    TestTestFormTOOneOtherAssocTOTablePageStore pageStore, TestTestFormTOOneOtherAssocTOTableConfig pageConfig) {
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
                              () => pageStore.getOneOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message)),
                              pageStore.filtersHorizontalOrientation,
                              pageStore.pageState),
                        ),
                      ),
                      // ignore: missing_return
                      Observer(builder: (_) {
                        switch (pageStore.testFormTOOneOtherAssocTOStoreFuture.status) {
                          case FutureStatus.pending:
                            return JudoLoadingProgress();
                          case FutureStatus.rejected:
                            return Container();
                          case FutureStatus.fulfilled:
                            var dataInfo = FormsTestTestTestFormTOOneOtherAssocTOTableTableDesktopTable(context, disabled: false);
                            return JudoTable(
                              key: UniqueKey(),
                              disabled: pageStore.pageState.disabledByLoading,
                              col: 12.0,
                              dataInfo: dataInfo,
                              rowList: [ownerStore.oneOtherAssocTO].asObservable(),
                              navigateToViewPageAction: pageConfig.oneOtherAssocTOTableConfig.rowClickNavigate
                                  ? (element) async {
                                      if (element != null) {
                                        await navigation.open(Routes.testTestFormTOOneOtherAssocTOViewPage,
                                            arguments: TestTestFormTOOneOtherAssocTOViewPageArguments(ownerStore: ownerStore, targetStore: element));
                                        pageStore.getOneOtherAssocTO(ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }
                                  : null,
                              navigateToEditPageAction: (element) async {
                                TestOtherAssocTOStore cloned = TestOtherAssocTOStore.clone(element);
                                var res = await navigation.open(Routes.testTestFormTOOneOtherAssocTOUpdatePage,
                                    arguments: TestTestFormTOOneOtherAssocTOUpdatePageArguments(targetStore: cloned));
                                if (res != null) {
                                  await pageStore
                                      .updateOtherAssocTO(ownerStore, cloned)
                                      .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                }
                              },
                              deleteAction: (element) async {
                                pageStore.deleteOtherAssocTO(element, ownerStore).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                              },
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
