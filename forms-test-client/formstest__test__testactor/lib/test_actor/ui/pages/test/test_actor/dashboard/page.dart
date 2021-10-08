//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStorePath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page.dart.hbs
// Application: FormsTest::test::TestActor
// Container: default

part of test_actor.ui.pages.test.test_actor.dashboard;

class TestTestActorDashboardPageStore extends _TestTestActorDashboardPageStore with _$TestTestActorDashboardPageStore {}

abstract class _TestTestActorDashboardPageStore with Store {
//OPERATIONS
}

class TestTestActorDashboardPage extends StatefulWidget {
  static const String title = '';

  @override
  State<StatefulWidget> createState() => _TestTestActorDashboardPageState();
}

class _TestTestActorDashboardPageState extends State<TestTestActorDashboardPage> {
  final tableService = locator<TableService>();
  final TestTestActorDashboardPageStore pageStore = TestTestActorDashboardPageStore();
  final TestTestActorDashboardConfig pageConfig = TestTestActorDashboardConfig();
  TestTestActorDashboardPageActions pageActions;

  _TestTestActorDashboardPageState() {
    final navigation = locator<NavigationState>();
  }

  @override
  Widget build(BuildContext context) {
    LayoutBuilder layout = LayoutBuilder(builder: (context, constraints) {
      if (MediaQuery.of(context).size.width >= 0 && MediaQuery.of(context).size.width <= 599) {
        return getTestTestActorDashboardMobilePage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width <= 839) {
        return getTestTestActorDashboardTabletPage(context, pageStore, pageConfig);
      }
      if (MediaQuery.of(context).size.width >= 840 && MediaQuery.of(context).size.width <= 32767) {
        return getTestTestActorDashboardDesktopPage(context, pageStore, pageConfig);
      }
      return getTestTestActorDashboardDesktopPage(context, pageStore, pageConfig);
    });

    return layout;
  }
}
