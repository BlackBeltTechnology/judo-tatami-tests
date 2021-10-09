
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[!layoutType.original]
// Path expression: #pageBodyPath(#self.owner,#self.layoutType.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_body.dart.hbs
// Application: TestTransientRange::Actor
// Container: desktop

part of actor.ui.pages.actor.dashboard;


Widget getActorDashboardDesktopPage(BuildContext context, ActorDashboardPageStore pageStore
        , ActorDashboardConfig pageConfig) {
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
                            JudoColumn(
                                    col: 12.0,
                                    row: 1.0,
                                    children: [
                                    ],
                                ),
                        ]
                    ),
                )
            ]
        ),
    );
}
