//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForPageContainers(#application)
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Container: desktop

part of actor.ui.pages.query_result.mapped_query_containers.view;

Widget getQueryResultMappedQueryContainersViewDesktopPage(BuildContext context, MappedQueryContainerStore targetStore, QueryResultStore ownerStore,
    QueryResultMappedQueryContainersViewPageStore pageStore, QueryResultMappedQueryContainersViewConfig pageConfig) {
  final navigation = locator<NavigationState>();
  final tabService = locator<TabService>();
  final messageHandler = locator<MessageHandler>();

  return Scrollbar(
    isAlwaysShown: true,
    child: CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: FocusTraversalGroup(
          policy: OrderedTraversalPolicy(),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            JudoColumn(
              col: 12.0,
              row: 1.0,
              children: [
                JudoColumn(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  col: 12.0,
                  row: 1.0,
                  children: [
                    JudoColumn(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      col: 12.0,
                      row: 1.0,
                      children: [
                        JudoRow(
                          col: 12.0,
                          row: 1.0,
                          children: [
                            Observer(
                                builder: (_) => JudoInputText(
                                      key: UniqueKey(),
                                      order: 1,
                                      col: 4.0,
                                      maxLength: 255 ?? 250,
                                      readOnly: true,
                                      label: AppLocalizations.of(context).lookUpValue(context, 'Attribute'),
                                      icon: Icon(getIconByString('text_fields')),
                                      initialValue: targetStore.attribute,
                                    )),
                            JudoSpacer(
                              col: 8.0,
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
        ),
      )
    ]),
  );
}
