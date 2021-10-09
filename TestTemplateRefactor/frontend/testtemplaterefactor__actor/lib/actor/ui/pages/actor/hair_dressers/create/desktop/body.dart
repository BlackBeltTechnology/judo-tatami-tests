//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTemplateRefactor::Actor
// Container: desktop

part of actor.ui.pages.actor.hair_dressers.create;

Widget getActorHairDressersCreateDesktopPage(BuildContext context, HairDresserStore targetStore, ActorHairDressersCreatePageStore pageStore,
    ActorHairDressersCreateConfig pageConfig, Map inputWidgetKeyMap) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          JudoColumn(
            col: 12.0,
            row: 5.0,
            children: [
              JudoRow(
                mainAxisAlignment: MainAxisAlignment.start,
                col: 12.0,
                row: 5.0,
                children: [
                  JudoColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    col: 12.0,
                    row: 5.0,
                    children: [
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 12.0,
                        row: 1.0,
                        children: [
                          Observer(
                              builder: (_) => JudoInputText(
                                    key: inputWidgetKeyMap['name'],
                                    errorMessage: pageStore.validationAttributeErrorMessageMap['name'].message,
                                    col: 4.0,
                                    maxLength: 255 ?? 250,
                                    label: AppLocalizations.of(context).lookUpValue(context, 'Name'),
                                    icon: Icon(getIconByString('text_fields')),
                                    initialValue: targetStore.name,
                                    onChanged: (value) => targetStore.setName(value.toString()),
                                    onBlur: () {
                                      if (pageConfig.postNameChanged != null) {
                                        pageConfig.postNameChanged(targetStore.name, pageStore: pageStore, targetStore: targetStore);
                                      }
                                    },
                                  )),
                          JudoSpacer(
                            col: 8.0,
                          ),
                        ],
                      ),
                      JudoRow(
                        mainAxisAlignment: MainAxisAlignment.start,
                        col: 12.0,
                        row: 4.0,
                        children: [
                          JudoColumn(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            col: 12.0,
                            row: 4.0,
                            children: [
                              JudoLabel(
                                col: 12.0,
                                label: AppLocalizations.of(context).lookUpValue(context, 'Shops'),
                                icon: Icon(getIconByString('table_rows')),
                                iconMargin: 4.0,
                              ),

                              // AGGREGATION TABLE

                              Observer(builder: (_) {
                                var dataInfo = TestTemplateRefactorActorHairDressersCreateShopsDesktopTable(context, disabled: false);
                                return JudoTable(
                                  key: UniqueKey(),
                                  disabled: pageStore.pageState.disabledByLoading,
                                  col: 12.0,
                                  row: 3.0 - 1,
                                  dataInfo: dataInfo,
                                  rowList: pageStore.shopsTablePagingList,
                                  sortAscending: pageStore.shopsSortAsc,
                                  sortColumnIndex: pageStore.shopsSortColumnIndex,
                                  sortInitially: true,
                                  onSort: (int columnIndex, bool asc) {
                                    pageStore.shopsSetSort(context, dataInfo.getColumnFieldByIndex(columnIndex, asc), columnIndex, asc,
                                        ActorHairDressersCreatePageStoreSortComparator.getShopsSortComparator(columnIndex, asc), targetStore);
                                  },
                                  tableActions: {
                                    0: JudoMenuItemData(
                                        value: 0,
                                        label: AppLocalizations.of(context).lookUpValue(context, 'Select'),
                                        icon: Icon(getIconByString('link')),
                                        onSelected: () async {
                                          var selected = await judoSelectActorHairDressersCreateShopsDialog(
                                            context: context,
                                            ownerStore: targetStore,
                                            pageStore: pageStore,
                                            pageConfig: pageConfig,
                                          );

                                          if (selected != null) {
                                            pageStore
                                                .setShops(targetStore, selected)
                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        }),
                                    1: JudoMenuItemData(
                                        value: 1,
                                        label: AppLocalizations.of(context).lookUpValue(context, 'Add'),
                                        icon: Icon(getIconByString('add_link')),
                                        onSelected: () async {
                                          var selected = await judoSelectActorHairDressersCreateShopsDialog(
                                            context: context,
                                            ownerStore: targetStore,
                                            pageStore: pageStore,
                                            pageConfig: pageConfig,
                                            dialogTypeAdder: true,
                                          );

                                          if (selected != null) {
                                            pageStore
                                                .addShops(targetStore, selected)
                                                .catchError((error) => ErrorHandler.showErrorSnack(context, error.message));
                                          }
                                        }),
                                  },
                                  removeAction: targetStore.internal__updatable
                                      ? (element) {
                                          pageStore.removeShops(targetStore, element);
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
                                          pageStore.shopsTableItemsRangeEnd != 0
                                              ? '${pageStore.shopsTableItemsRangeStart} - ${pageStore.shopsTableItemsRangeEnd}'
                                              : AppLocalizations.of(context).lookUpValue(context, 'No results'),
                                          style: JudoComponentCustomizer.get().getRowCounterTextStyle(Theme.of(context)),
                                        ),
                                      ),
                                    ),
                                    Observer(
                                      builder: (_) => Padding(
                                        padding: JudoComponentCustomizer.get().getDefaultPadding(),
                                        child: ElevatedButton(
                                          onPressed: pageStore.shopsTablePreviousEnable
                                              ? () async {
                                                  pageStore.shopsTablePreviousPage();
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
                                          onPressed: pageStore.shopsTableNextEnable
                                              ? () async {
                                                  pageStore.shopsTableNextPage();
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
