//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/routes/router.dart'
// Overwrite: true
// Template name: flutter/lib/ui/routes/router.dart.hbs
// Application: FormsTest::test::TestActor

import 'package:auto_route/auto_route.dart';
import 'package:auto_route/auto_route_annotations.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

const List<AutoRoute> bookmarkableRoutes = [
  CustomRoute(
    path: '/formstest-test-testactor-tests-table',
    page: TestTestActorTestsTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-tests-view/:id',
    page: TestTestActorTestsViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
];

const List<AutoRoute> otherRoutes = [
  CustomRoute(
    initial: true,
    path: '/',
    page: TestTestActorDashboardPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-tests-create',
    page: TestTestActorTestsCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-tests-edit',
    page: TestTestActorTestsUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
];

const List<AutoRoute> genericRoutes = [
  CustomRoute(
    page: FormsTestTestTestActorSettingsPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
  CustomRoute(
    page: FormsTestTestTestActorErrorPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
  CustomRoute(
    page: FormsTestTestTestActorBlankPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
];

const List<AutoRoute> allRoutes = [...bookmarkableRoutes, ...otherRoutes, ...genericRoutes];

@MaterialAutoRouter(preferRelativeImports: true, routes: allRoutes)
class $Router {}
