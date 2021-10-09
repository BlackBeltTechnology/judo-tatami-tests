
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/routes/router.dart'
// Overwrite: true
// Template name: flutter/lib/ui/routes/router.dart.hbs
// Application: TestTransientRange::Actor

import 'package:auto_route/auto_route.dart';
import 'package:auto_route/auto_route_annotations.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

const List<AutoRoute> bookmarkableRoutes = [
    CustomRoute(
        path: '/testtransientrange-actor-windows-table',
        page: ActorWindowsTablePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testtransientrange-actor-windows-view/:id',
        page: ActorWindowsViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
];

const List<AutoRoute> otherRoutes = [
    CustomRoute(
        initial: true,
        path: '/',
        page: ActorDashboardPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testtransientrange-actor-windows-create',
        page: ActorWindowsCreatePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testtransientrange-actor-windows-edit',
        page: ActorWindowsUpdatePage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testtransientrange-wallshelf-fruits-view',
        page: WallShelfFruitsViewPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
    CustomRoute(
        path: '/testtransientrange-window-decorate-input',
        page: WindowDecorateOperationInputPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
        guards: [AuthGuard],
    ),
];

const List<AutoRoute> genericRoutes = [
    CustomRoute(
        page: TestTransientRangeActorSettingsPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),
    CustomRoute(
        page: TestTransientRangeActorErrorPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),
    CustomRoute(
        page: TestTransientRangeActorBlankPage,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),
];

const List<AutoRoute> allRoutes = [...bookmarkableRoutes, ...otherRoutes, ...genericRoutes];

@MaterialAutoRouter(preferRelativeImports: true, routes: allRoutes)
class $Router {}
