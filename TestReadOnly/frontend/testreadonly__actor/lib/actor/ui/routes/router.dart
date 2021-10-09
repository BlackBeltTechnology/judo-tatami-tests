//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/routes/router.dart'
// Overwrite: true
// Template name: flutter/lib/ui/routes/router.dart.hbs
// Application: TestReadOnly::Actor

import 'package:auto_route/auto_route.dart';
import 'package:auto_route/auto_route_annotations.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

const List<AutoRoute> bookmarkableRoutes = [
  CustomRoute(
    path: '/testreadonly-actor-colours-table',
    page: ActorColoursTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-colours-view/:id',
    page: ActorColoursViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-doors-table',
    page: ActorDoorsTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-doors-view/:id',
    page: ActorDoorsViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-rooms-table',
    page: ActorRoomsTablePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-rooms-view/:id',
    page: ActorRoomsViewPage,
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
    path: '/testreadonly-actor-colours-create',
    page: ActorColoursCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-colours-edit',
    page: ActorColoursUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-doors-create',
    page: ActorDoorsCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-doors-edit',
    page: ActorDoorsUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-rooms-create',
    page: ActorRoomsCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-actor-rooms-edit',
    page: ActorRoomsUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-colourinfo-doorinfo-view',
    page: ColourInfoDoorInfoViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-backdoor-create',
    page: RoomInfoBackDoorCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-backdoor-edit',
    page: RoomInfoBackDoorUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-backdoor-view',
    page: RoomInfoBackDoorViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-colours-create',
    page: RoomInfoColoursCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-colours-edit',
    page: RoomInfoColoursUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-colours-view',
    page: RoomInfoColoursViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-frontdoor-edit',
    page: RoomInfoFrontDoorUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-frontdoor-view',
    page: RoomInfoFrontDoorViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-furnitures-create',
    page: RoomInfoFurnituresCreatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-furnitures-edit',
    page: RoomInfoFurnituresUpdatePage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
  CustomRoute(
    path: '/testreadonly-roominfo-furnitures-view',
    page: RoomInfoFurnituresViewPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    guards: [AuthGuard],
  ),
];

const List<AutoRoute> genericRoutes = [
  CustomRoute(
    page: TestReadOnlyActorSettingsPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
  CustomRoute(
    page: TestReadOnlyActorErrorPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
  CustomRoute(
    page: TestReadOnlyActorBlankPage,
    transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
  ),
];

const List<AutoRoute> allRoutes = [...bookmarkableRoutes, ...otherRoutes, ...genericRoutes];

@MaterialAutoRouter(preferRelativeImports: true, routes: allRoutes)
class $Router {}
