//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_actor.dashboard;

typedef TestTestActorDashboardPageBackAction = Future<void> Function({
  NavigationState navigation,
  TestTestActorDashboardPageStore pageStore,
});

typedef TestTestActorDashboardPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  TestTestActorDashboardPageStore pageStore,
});
