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
  static const String actorWindowsTablePage = '/testtransientrange-actor-windows-table';
  static const String _actorWindowsViewPage = '/testtransientrange-actor-windows-view/:id';
  static String actorWindowsViewPage({@required dynamic id}) => '/testtransientrange-actor-windows-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorWindowsCreatePage = '/testtransientrange-actor-windows-create';
  static const String actorWindowsUpdatePage = '/testtransientrange-actor-windows-edit';
  static const String wallShelfFruitsViewPage = '/testtransientrange-wallshelf-fruits-view';
  static const String windowDecorateOperationInputPage = '/testtransientrange-window-decorate-input';
  static const String testTransientRangeActorSettingsPage = '/test-transient-range-actor-settings-page';
  static const String testTransientRangeActorErrorPage = '/test-transient-range-actor-error-page';
  static const String testTransientRangeActorBlankPage = '/test-transient-range-actor-blank-page';
  static const all = <String>{
    actorWindowsTablePage,
    _actorWindowsViewPage,
    actorDashboardPage,
    actorWindowsCreatePage,
    actorWindowsUpdatePage,
    wallShelfFruitsViewPage,
    windowDecorateOperationInputPage,
    testTransientRangeActorSettingsPage,
    testTransientRangeActorErrorPage,
    testTransientRangeActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorWindowsTablePage, page: ActorWindowsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorWindowsViewPage, page: ActorWindowsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorWindowsCreatePage, page: ActorWindowsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorWindowsUpdatePage, page: ActorWindowsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.wallShelfFruitsViewPage, page: WallShelfFruitsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.windowDecorateOperationInputPage, page: WindowDecorateOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.testTransientRangeActorSettingsPage, page: TestTransientRangeActorSettingsPage),
    RouteDef(Routes.testTransientRangeActorErrorPage, page: TestTransientRangeActorErrorPage),
    RouteDef(Routes.testTransientRangeActorBlankPage, page: TestTransientRangeActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorWindowsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorWindowsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorWindowsViewPage: (data) {
      final args = data.getArgs<ActorWindowsViewPageArguments>(
        orElse: () => ActorWindowsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorWindowsViewPage(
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
    ActorWindowsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorWindowsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorWindowsUpdatePage: (data) {
      final args = data.getArgs<ActorWindowsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorWindowsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    WallShelfFruitsViewPage: (data) {
      final args = data.getArgs<WallShelfFruitsViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => WallShelfFruitsViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    WindowDecorateOperationInputPage: (data) {
      final args = data.getArgs<WindowDecorateOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => WindowDecorateOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTransientRangeActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTransientRangeActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTransientRangeActorErrorPage: (data) {
      final args = data.getArgs<TestTransientRangeActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTransientRangeActorErrorPage(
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
    TestTransientRangeActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTransientRangeActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorWindowsViewPage arguments holder class
class ActorWindowsViewPageArguments {
  final Key key;
  ActorWindowsViewPageArguments({this.key});
}

/// ActorWindowsUpdatePage arguments holder class
class ActorWindowsUpdatePageArguments {
  final Key key;
  final WindowStore targetStore;
  ActorWindowsUpdatePageArguments({this.key, @required this.targetStore});
}

/// WallShelfFruitsViewPage arguments holder class
class WallShelfFruitsViewPageArguments {
  final Key key;
  final FruitInfoStore targetStore;
  final WallShelfStore ownerStore;
  WallShelfFruitsViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// WindowDecorateOperationInputPage arguments holder class
class WindowDecorateOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  WindowDecorateOperationInputPageArguments({this.key, @required this.operationCall});
}

/// TestTransientRangeActorErrorPage arguments holder class
class TestTransientRangeActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  TestTransientRangeActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
