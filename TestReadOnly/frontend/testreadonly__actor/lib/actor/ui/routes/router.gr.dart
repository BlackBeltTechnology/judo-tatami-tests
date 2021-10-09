// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../store/package.dart';
import '../guards/auth_guard.dart';
import '../pages/package.dart';

class Routes {
  static const String actorColoursTablePage = '/testreadonly-actor-colours-table';
  static const String _actorColoursViewPage = '/testreadonly-actor-colours-view/:id';
  static String actorColoursViewPage({@required dynamic id}) => '/testreadonly-actor-colours-view/$id';
  static const String actorDoorsTablePage = '/testreadonly-actor-doors-table';
  static const String _actorDoorsViewPage = '/testreadonly-actor-doors-view/:id';
  static String actorDoorsViewPage({@required dynamic id}) => '/testreadonly-actor-doors-view/$id';
  static const String actorRoomsTablePage = '/testreadonly-actor-rooms-table';
  static const String _actorRoomsViewPage = '/testreadonly-actor-rooms-view/:id';
  static String actorRoomsViewPage({@required dynamic id}) => '/testreadonly-actor-rooms-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorColoursCreatePage = '/testreadonly-actor-colours-create';
  static const String actorColoursUpdatePage = '/testreadonly-actor-colours-edit';
  static const String actorDoorsCreatePage = '/testreadonly-actor-doors-create';
  static const String actorDoorsUpdatePage = '/testreadonly-actor-doors-edit';
  static const String actorRoomsCreatePage = '/testreadonly-actor-rooms-create';
  static const String actorRoomsUpdatePage = '/testreadonly-actor-rooms-edit';
  static const String colourInfoDoorInfoViewPage = '/testreadonly-colourinfo-doorinfo-view';
  static const String roomInfoBackDoorCreatePage = '/testreadonly-roominfo-backdoor-create';
  static const String roomInfoBackDoorUpdatePage = '/testreadonly-roominfo-backdoor-edit';
  static const String roomInfoBackDoorViewPage = '/testreadonly-roominfo-backdoor-view';
  static const String roomInfoColoursCreatePage = '/testreadonly-roominfo-colours-create';
  static const String roomInfoColoursUpdatePage = '/testreadonly-roominfo-colours-edit';
  static const String roomInfoColoursViewPage = '/testreadonly-roominfo-colours-view';
  static const String roomInfoFrontDoorUpdatePage = '/testreadonly-roominfo-frontdoor-edit';
  static const String roomInfoFrontDoorViewPage = '/testreadonly-roominfo-frontdoor-view';
  static const String roomInfoFurnituresCreatePage = '/testreadonly-roominfo-furnitures-create';
  static const String roomInfoFurnituresUpdatePage = '/testreadonly-roominfo-furnitures-edit';
  static const String roomInfoFurnituresViewPage = '/testreadonly-roominfo-furnitures-view';
  static const String testReadOnlyActorSettingsPage = '/test-read-only-actor-settings-page';
  static const String testReadOnlyActorErrorPage = '/test-read-only-actor-error-page';
  static const String testReadOnlyActorBlankPage = '/test-read-only-actor-blank-page';
  static const all = <String>{
    actorColoursTablePage,
    _actorColoursViewPage,
    actorDoorsTablePage,
    _actorDoorsViewPage,
    actorRoomsTablePage,
    _actorRoomsViewPage,
    actorDashboardPage,
    actorColoursCreatePage,
    actorColoursUpdatePage,
    actorDoorsCreatePage,
    actorDoorsUpdatePage,
    actorRoomsCreatePage,
    actorRoomsUpdatePage,
    colourInfoDoorInfoViewPage,
    roomInfoBackDoorCreatePage,
    roomInfoBackDoorUpdatePage,
    roomInfoBackDoorViewPage,
    roomInfoColoursCreatePage,
    roomInfoColoursUpdatePage,
    roomInfoColoursViewPage,
    roomInfoFrontDoorUpdatePage,
    roomInfoFrontDoorViewPage,
    roomInfoFurnituresCreatePage,
    roomInfoFurnituresUpdatePage,
    roomInfoFurnituresViewPage,
    testReadOnlyActorSettingsPage,
    testReadOnlyActorErrorPage,
    testReadOnlyActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorColoursTablePage, page: ActorColoursTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorColoursViewPage, page: ActorColoursViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDoorsTablePage, page: ActorDoorsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorDoorsViewPage, page: ActorDoorsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorRoomsTablePage, page: ActorRoomsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorRoomsViewPage, page: ActorRoomsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorColoursCreatePage, page: ActorColoursCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorColoursUpdatePage, page: ActorColoursUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorDoorsCreatePage, page: ActorDoorsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorDoorsUpdatePage, page: ActorDoorsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorRoomsCreatePage, page: ActorRoomsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorRoomsUpdatePage, page: ActorRoomsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.colourInfoDoorInfoViewPage, page: ColourInfoDoorInfoViewPage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoBackDoorCreatePage, page: RoomInfoBackDoorCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoBackDoorUpdatePage, page: RoomInfoBackDoorUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoBackDoorViewPage, page: RoomInfoBackDoorViewPage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoColoursCreatePage, page: RoomInfoColoursCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoColoursUpdatePage, page: RoomInfoColoursUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoColoursViewPage, page: RoomInfoColoursViewPage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoFrontDoorUpdatePage, page: RoomInfoFrontDoorUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoFrontDoorViewPage, page: RoomInfoFrontDoorViewPage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoFurnituresCreatePage, page: RoomInfoFurnituresCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoFurnituresUpdatePage, page: RoomInfoFurnituresUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.roomInfoFurnituresViewPage, page: RoomInfoFurnituresViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testReadOnlyActorSettingsPage, page: TestReadOnlyActorSettingsPage),
    RouteDef(Routes.testReadOnlyActorErrorPage, page: TestReadOnlyActorErrorPage),
    RouteDef(Routes.testReadOnlyActorBlankPage, page: TestReadOnlyActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorColoursTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorColoursTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorColoursViewPage: (data) {
      final args = data.getArgs<ActorColoursViewPageArguments>(
        orElse: () => ActorColoursViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorColoursViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDoorsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDoorsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDoorsViewPage: (data) {
      final args = data.getArgs<ActorDoorsViewPageArguments>(
        orElse: () => ActorDoorsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDoorsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorRoomsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorRoomsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorRoomsViewPage: (data) {
      final args = data.getArgs<ActorRoomsViewPageArguments>(
        orElse: () => ActorRoomsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorRoomsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDashboardPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDashboardPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorColoursCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorColoursCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorColoursUpdatePage: (data) {
      final args = data.getArgs<ActorColoursUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorColoursUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDoorsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorDoorsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorDoorsUpdatePage: (data) {
      final args = data.getArgs<ActorDoorsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorDoorsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorRoomsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorRoomsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorRoomsUpdatePage: (data) {
      final args = data.getArgs<ActorRoomsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorRoomsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ColourInfoDoorInfoViewPage: (data) {
      final args = data.getArgs<ColourInfoDoorInfoViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ColourInfoDoorInfoViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoBackDoorCreatePage: (data) {
      final args = data.getArgs<RoomInfoBackDoorCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoBackDoorCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoBackDoorUpdatePage: (data) {
      final args = data.getArgs<RoomInfoBackDoorUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoBackDoorUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoBackDoorViewPage: (data) {
      final args = data.getArgs<RoomInfoBackDoorViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoBackDoorViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoColoursCreatePage: (data) {
      final args = data.getArgs<RoomInfoColoursCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoColoursCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoColoursUpdatePage: (data) {
      final args = data.getArgs<RoomInfoColoursUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoColoursUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoColoursViewPage: (data) {
      final args = data.getArgs<RoomInfoColoursViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoColoursViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoFrontDoorUpdatePage: (data) {
      final args = data.getArgs<RoomInfoFrontDoorUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoFrontDoorUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoFrontDoorViewPage: (data) {
      final args = data.getArgs<RoomInfoFrontDoorViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoFrontDoorViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoFurnituresCreatePage: (data) {
      final args = data.getArgs<RoomInfoFurnituresCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoFurnituresCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoFurnituresUpdatePage: (data) {
      final args = data.getArgs<RoomInfoFurnituresUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoFurnituresUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    RoomInfoFurnituresViewPage: (data) {
      final args = data.getArgs<RoomInfoFurnituresViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => RoomInfoFurnituresViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestReadOnlyActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestReadOnlyActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestReadOnlyActorErrorPage: (data) {
      final args = data.getArgs<TestReadOnlyActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestReadOnlyActorErrorPage(
          errorCode: args.errorCode,
          errorMessage: args.errorMessage,
          errorDescription: args.errorDescription,
          stackTrace: args.stackTrace,
          icon: args.icon,
          title: args.title,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestReadOnlyActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestReadOnlyActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorColoursViewPage arguments holder class
class ActorColoursViewPageArguments {
  final Key key;
  ActorColoursViewPageArguments({this.key});
}

/// ActorDoorsViewPage arguments holder class
class ActorDoorsViewPageArguments {
  final Key key;
  ActorDoorsViewPageArguments({this.key});
}

/// ActorRoomsViewPage arguments holder class
class ActorRoomsViewPageArguments {
  final Key key;
  ActorRoomsViewPageArguments({this.key});
}

/// ActorColoursUpdatePage arguments holder class
class ActorColoursUpdatePageArguments {
  final Key key;
  final ColourInfoStore targetStore;
  ActorColoursUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorDoorsUpdatePage arguments holder class
class ActorDoorsUpdatePageArguments {
  final Key key;
  final DoorInfoStore targetStore;
  ActorDoorsUpdatePageArguments({this.key, @required this.targetStore});
}

/// ActorRoomsUpdatePage arguments holder class
class ActorRoomsUpdatePageArguments {
  final Key key;
  final RoomInfoStore targetStore;
  ActorRoomsUpdatePageArguments({this.key, @required this.targetStore});
}

/// ColourInfoDoorInfoViewPage arguments holder class
class ColourInfoDoorInfoViewPageArguments {
  final Key key;
  final DoorInfoStore targetStore;
  final ColourInfoStore ownerStore;
  ColourInfoDoorInfoViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// RoomInfoBackDoorCreatePage arguments holder class
class RoomInfoBackDoorCreatePageArguments {
  final Key key;
  final RoomInfoStore ownerStore;
  RoomInfoBackDoorCreatePageArguments({this.key, @required this.ownerStore});
}

/// RoomInfoBackDoorUpdatePage arguments holder class
class RoomInfoBackDoorUpdatePageArguments {
  final Key key;
  final DoorInfoStore targetStore;
  RoomInfoBackDoorUpdatePageArguments({this.key, @required this.targetStore});
}

/// RoomInfoBackDoorViewPage arguments holder class
class RoomInfoBackDoorViewPageArguments {
  final Key key;
  final DoorInfoStore targetStore;
  final RoomInfoStore ownerStore;
  RoomInfoBackDoorViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// RoomInfoColoursCreatePage arguments holder class
class RoomInfoColoursCreatePageArguments {
  final Key key;
  final RoomInfoStore ownerStore;
  RoomInfoColoursCreatePageArguments({this.key, @required this.ownerStore});
}

/// RoomInfoColoursUpdatePage arguments holder class
class RoomInfoColoursUpdatePageArguments {
  final Key key;
  final ColourInfoStore targetStore;
  RoomInfoColoursUpdatePageArguments({this.key, @required this.targetStore});
}

/// RoomInfoColoursViewPage arguments holder class
class RoomInfoColoursViewPageArguments {
  final Key key;
  final ColourInfoStore targetStore;
  final RoomInfoStore ownerStore;
  RoomInfoColoursViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// RoomInfoFrontDoorUpdatePage arguments holder class
class RoomInfoFrontDoorUpdatePageArguments {
  final Key key;
  final DoorInfoStore targetStore;
  RoomInfoFrontDoorUpdatePageArguments({this.key, @required this.targetStore});
}

/// RoomInfoFrontDoorViewPage arguments holder class
class RoomInfoFrontDoorViewPageArguments {
  final Key key;
  final DoorInfoStore targetStore;
  final RoomInfoStore ownerStore;
  RoomInfoFrontDoorViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// RoomInfoFurnituresCreatePage arguments holder class
class RoomInfoFurnituresCreatePageArguments {
  final Key key;
  final RoomInfoStore ownerStore;
  RoomInfoFurnituresCreatePageArguments({this.key, @required this.ownerStore});
}

/// RoomInfoFurnituresUpdatePage arguments holder class
class RoomInfoFurnituresUpdatePageArguments {
  final Key key;
  final FurnitureInfoStore targetStore;
  RoomInfoFurnituresUpdatePageArguments({this.key, @required this.targetStore});
}

/// RoomInfoFurnituresViewPage arguments holder class
class RoomInfoFurnituresViewPageArguments {
  final Key key;
  final FurnitureInfoStore targetStore;
  final RoomInfoStore ownerStore;
  RoomInfoFurnituresViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestReadOnlyActorErrorPage arguments holder class
class TestReadOnlyActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  TestReadOnlyActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
