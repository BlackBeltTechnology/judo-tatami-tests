//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_actor.dashboard;

class TestTestActorDashboardPageActions extends PageActions {
  NavigationState navigation;

  final TestTestActorDashboardPageStore pageStore;
  final TestTestActorDashboardConfig pageConfig;

  TestTestActorDashboardPageActions(this.navigation, this.pageStore, this.pageConfig);

  List<Widget> getActions(BuildContext context) {
    List<Widget> list = [];

    if (pageConfig.extendActions != null) {
      return pageConfig.extendActions(
        list,
        context: context,
        navigation: navigation,
        pageStore: pageStore,
      );
    }

    return list;
  }
}
