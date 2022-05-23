//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageActionsPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page_actions.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.actor.dashboard;

class ActorDashboardPageActions extends PageActions {
  NavigationState navigation;
  final messageHandler = locator<MessageHandler>();

  final ActorDashboardPageStore pageStore;
  final ActorDashboardConfig pageConfig;

  ActorDashboardPageActions(this.navigation, this.pageStore, this.pageConfig);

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
