
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientRange::Actor
// Container: desktop

part of actor.ui.pages.actor.windows.table;


Widget getActorWindowsTableDesktopPage(BuildContext context, ActorWindowsTablePageStore pageStore
        , ActorWindowsTableConfig pageConfig) {
    final navigation = locator<NavigationState>();
    final tabService = locator<TabService>();

    return Scrollbar(
        isAlwaysShown: true,
        child: CustomScrollView(
            slivers: [
                SliverFillRemaining(
                    hasScrollBody: false,
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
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
                                                            children: getInputFilterWidgetsForTablePage(context, pageStore.availableFilterList, pageStore.pageMaxCol, () => pageStore.getWindows().catchError((error) => ErrorHandler.showErrorSnack(context, error.message)), pageStore.filtersHorizontalOrientation, pageStore.pageState),
                                                        ),
                                                    ),
                                                    // ignore: missing_return
                                                    Observer(builder: (_) {
                                                        switch(pageStore.actorWindowsStoreFuture.status){
                                                            case FutureStatus.pending:
                                                                return JudoLoadingProgress();
                                                            case FutureStatus.rejected:
                                                                return Container();
                                                            case FutureStatus.fulfilled:
                                                                var dataInfo = TestTransientRangeActorWindowsTableTableDesktopTable(context, disabled: false);
                                                                return JudoTable(
                                                                    key: UniqueKey(),
                                                                        disabled: pageStore.pageState.disabledByLoading,
                                                                    col: 12.0,
                                                                    row: 12.0 - 1,
                                                                    
                                                                    dataInfo: dataInfo,
                                                                    rowList: pageStore.windowsStoreList.asObservable(),
                                                                        sortAscending: pageStore.windowsSortAsc,
                                                                        sortColumnIndex: pageStore.windowsSortColumnIndex,
                                                                        onSort: (int columnIndex, bool asc) {
                                                                            pageStore.windowsSetSort(
                                                                                context,
                                                                                dataInfo.getColumnFieldByIndex(columnIndex, asc),
                                                                                columnIndex,
                                                                                asc,
                                                                            );
                                                                        },
                                                                            navigateToViewPageAction: pageConfig.windowsTableConfig.rowClickNavigate ? (element) async {
                                                                                if (element != null) {
                                                                                    await navigation.open(Routes.actorWindowsViewPage(id: element.internal__signedIdentifier),
                                                                                        arguments: ActorWindowsViewPageArguments());
                                                                                        pageStore.getWindows()
                                                                                            .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
                                                                            } : null,
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                                            navigateToEditPageAction: (element) async {
                                                                                WindowStore cloned = WindowStore.clone(element);
                                                                                var res = await navigation.open(Routes.actorWindowsUpdatePage,
                                                                                    arguments: ActorWindowsUpdatePageArguments(targetStore: cloned));
                                                                                if (res != null) {
                                                                                    await pageStore.updateWindow(cloned)
                                                                                        .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                                                                }
                                                                            },
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    
                                                                            deleteAction: (element) async {
                                                                                pageStore.deleteWindow(element)
                                                                                    .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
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
                                                                            pageStore.windowsStoreList.length != 0 ?
                                                                            '${pageStore.pageTableItemsRangeStart} - ${pageStore.pageTableItemsRangeStart - 1 + pageStore.windowsStoreList.length }'
                                                                            : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                                                            style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.previousButtonEnable && !pageStore.pageState.disabledByLoading ?
                                                                                () async {
                                                                                    await pageStore.getWindows(isNext: false);
                                                                                } : null,
                                                                            child: Text(AppLocalizations.of(context).lookUpValue(context, 'Previous')),
                                                                        ),
                                                                    ),
                                                                ),
                                                                Observer(
                                                                    builder: (_) => Padding(
                                                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                                                        child: ElevatedButton(
                                                                            onPressed: pageStore.nextButtonEnable && !pageStore.pageState.disabledByLoading ?
                                                                                () async {
                                                                                    await pageStore.getWindows(isNext: true);
                                                                                } : null,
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
                        ]
                    ),
                )
            ]
        ),
    );
}
