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
    path: '/formstest-test-testactor-otherassoctos-table',
    page: TestTestActorOtherAssocTOsTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-otherassoctos-view/:id',
    page: TestTestActorOtherAssocTOsViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-othertos-table',
    page: TestTestActorOtherTOsTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-othertos-view/:id',
    page: TestTestActorOtherTOsViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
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
    path: '/formstest-test-testactor-otherassoctos-create',
    page: TestTestActorOtherAssocTOsCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-otherassoctos-edit',
    page: TestTestActorOtherAssocTOsUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-othertos-create',
    page: TestTestActorOtherTOsCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testactor-othertos-edit',
    page: TestTestActorOtherTOsUpdatePage,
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
  CustomRoute(
    path: '/formstest-test-testformto-action-input',
    page: TestTestFormTOActionOperationInputPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleotherassocto-create',
    page: TestTestFormTOMultipleOtherAssocTOCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleotherassocto-edit',
    page: TestTestFormTOMultipleOtherAssocTOUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleotherassocto-table',
    page: TestTestFormTOMultipleOtherAssocTOTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleotherassocto-view',
    page: TestTestFormTOMultipleOtherAssocTOViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleothers-create',
    page: TestTestFormTOMultipleOthersCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleothers-edit',
    page: TestTestFormTOMultipleOthersUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-multipleothers-view',
    page: TestTestFormTOMultipleOthersViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneother-create',
    page: TestTestFormTOOneOtherCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneother-edit',
    page: TestTestFormTOOneOtherUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneother-view',
    page: TestTestFormTOOneOtherViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneotherassocto-create',
    page: TestTestFormTOOneOtherAssocTOCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneotherassocto-edit',
    page: TestTestFormTOOneOtherAssocTOUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneotherassocto-table',
    page: TestTestFormTOOneOtherAssocTOTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/formstest-test-testformto-oneotherassocto-view',
    page: TestTestFormTOOneOtherAssocTOViewPage,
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
