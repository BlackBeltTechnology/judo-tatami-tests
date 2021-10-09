//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestReadOnly::Actor
// Container: desktop

part of actor.ui.pages.actor.doors.table;

Widget getActorDoorsTableDesktopPage(BuildContext context, ActorDoorsTablePageStore pageStore, ActorDoorsTableConfig pageConfig) {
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
                      // STATIC TABLE

                      Observer(
                        builder: (_) => JudoColumn(
                          col: 1,
                          row: pageStore.getPlusRowSize as double,
                          children: getInputFilterWidgetsForTablePage(
                              context,
                              pageStore.availableFilterList,
                              pageStore.pageMaxCol,
                              () => pageStore.getDoors().catchError((error) => ErrorHandler.showErrorSnack(context, error.message)),
                              pageStore.filtersHorizontalOrientation,
                              pageStore.pageState),
                        ),
                      ),
                      // ignore: missing_return
                      Observer(builder: (_) {
                        switch (pageStore.actorDoorsStoreFuture.status) {
                          case FutureStatus.pending:
                            return JudoLoadingProgress();
                          case FutureStatus.rejected:
                            return Container();
                          case FutureStatus.fulfilled:
                            var dataInfo = TestReadOnlyActorDoorsTableTableDesktopTable(context, disabled: false);
                            return JudoTable(
                              key: UniqueKey(),
                              disabled: pageStore.pageState.disabledByLoading,
                              col: 12.0,
                              row: 12.0 - 1,
                              dataInfo: dataInfo,
                              rowList: pageStore.doorsStoreList.asObservable(),
                              sortAscending: pageStore.doorsSortAsc,
                              sortColumnIndex: pageStore.doorsSortColumnIndex,
                              onSort: (int columnIndex, bool asc) {
                                pageStore.doorsSetSort(
                                  context,
                                  dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                  columnIndex,
                                  asc,
                                );
                              },
                              navigateToViewPageAction: pageConfig.doorsTableConfig.rowClickNavigate
                                  ? (element) async {
                                      if (element != null) {
                                        await navigation.open(Routes.actorDoorsViewPage(id: element.internal__signedIdentifier),
                                            arguments: ActorDoorsViewPageArguments());
                                        pageStore.getDoors().catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                      }
                                    }
                                  : null,
                              navigateToEditPageAction: (element) async {
                                DoorInfoStore cloned = DoorInfoStore.clone(element);
                                var res = await navigation.open(Routes.actorDoorsUpdatePage, arguments: ActorDoorsUpdatePageArguments(targetStore: cloned));
                                if (res != null) {
                                  await pageStore.updateDoorInfo(cloned).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                }
                              },
                              deleteAction: (element) async {
                                pageStore.deleteDoorInfo(element).catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                  pageStore.doorsStoreList.length != 0
                                      ? '${pageStore.pageTableItemsRangeStart} - ${pageStore.pageTableItemsRangeStart - 1 + pageStore.doorsStoreList.length}'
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
                                          await pageStore.getDoors(isNext: false);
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
                                          await pageStore.getDoors(isNext: true);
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
