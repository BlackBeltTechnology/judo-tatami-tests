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
  static const String actorTestersTablePage = '/parameterizedquerytest-actor-testers-table';
  static const String _actorTestersViewPage = '/parameterizedquerytest-actor-testers-view/:id';
  static String actorTestersViewPage({@required dynamic id}) => '/parameterizedquerytest-actor-testers-view/$id';
  static const String actorDashboardPage = '/';
  static const String actorTestersCreatePage = '/parameterizedquerytest-actor-testers-create';
  static const String actorTestersUpdatePage = '/parameterizedquerytest-actor-testers-edit';
  static const String queryResultMappedQueryContainersViewPage = '/parameterizedquerytest-queryresult-mappedquerycontainers-view';
  static const String queryResultQueryContainersViewPage = '/parameterizedquerytest-queryresult-querycontainers-view';
  static const String queryResultStaticQueryContainersViewPage = '/parameterizedquerytest-queryresult-staticquerycontainers-view';
  static const String testerTestOpOperationOutputPage = '/parameterizedquerytest-tester-testop-output';
  static const String parameterizedQueryTestActorSettingsPage = '/parameterized-query-test-actor-settings-page';
  static const String parameterizedQueryTestActorErrorPage = '/parameterized-query-test-actor-error-page';
  static const String parameterizedQueryTestActorBlankPage = '/parameterized-query-test-actor-blank-page';
  static const all = <String>{
    actorTestersTablePage,
    _actorTestersViewPage,
    actorDashboardPage,
    actorTestersCreatePage,
    actorTestersUpdatePage,
    queryResultMappedQueryContainersViewPage,
    queryResultQueryContainersViewPage,
    queryResultStaticQueryContainersViewPage,
    testerTestOpOperationOutputPage,
    parameterizedQueryTestActorSettingsPage,
    parameterizedQueryTestActorErrorPage,
    parameterizedQueryTestActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.actorTestersTablePage, page: ActorTestersTablePage, guards: [AuthGuard]),
    RouteDef(Routes._actorTestersViewPage, page: ActorTestersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.actorDashboardPage, page: ActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.actorTestersCreatePage, page: ActorTestersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.actorTestersUpdatePage, page: ActorTestersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.queryResultMappedQueryContainersViewPage, page: QueryResultMappedQueryContainersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.queryResultQueryContainersViewPage, page: QueryResultQueryContainersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.queryResultStaticQueryContainersViewPage, page: QueryResultStaticQueryContainersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testerTestOpOperationOutputPage, page: TesterTestOpOperationOutputPage, guards: [AuthGuard]),
    RouteDef(Routes.parameterizedQueryTestActorSettingsPage, page: ParameterizedQueryTestActorSettingsPage),
    RouteDef(Routes.parameterizedQueryTestActorErrorPage, page: ParameterizedQueryTestActorErrorPage),
    RouteDef(Routes.parameterizedQueryTestActorBlankPage, page: ParameterizedQueryTestActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    ActorTestersTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorTestersTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorTestersViewPage: (data) {
      final args = data.getArgs<ActorTestersViewPageArguments>(
        orElse: () => ActorTestersViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorTestersViewPage(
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
    ActorTestersCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const ActorTestersCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ActorTestersUpdatePage: (data) {
      final args = data.getArgs<ActorTestersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ActorTestersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    QueryResultMappedQueryContainersViewPage: (data) {
      final args = data.getArgs<QueryResultMappedQueryContainersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => QueryResultMappedQueryContainersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    QueryResultQueryContainersViewPage: (data) {
      final args = data.getArgs<QueryResultQueryContainersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => QueryResultQueryContainersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    QueryResultStaticQueryContainersViewPage: (data) {
      final args = data.getArgs<QueryResultStaticQueryContainersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => QueryResultStaticQueryContainersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TesterTestOpOperationOutputPage: (data) {
      final args = data.getArgs<TesterTestOpOperationOutputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TesterTestOpOperationOutputPage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ParameterizedQueryTestActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ParameterizedQueryTestActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    ParameterizedQueryTestActorErrorPage: (data) {
      final args = data.getArgs<ParameterizedQueryTestActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ParameterizedQueryTestActorErrorPage(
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
    ParameterizedQueryTestActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => ParameterizedQueryTestActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// ActorTestersViewPage arguments holder class
class ActorTestersViewPageArguments {
  final Key key;
  ActorTestersViewPageArguments({this.key});
}

/// ActorTestersUpdatePage arguments holder class
class ActorTestersUpdatePageArguments {
  final Key key;
  final TesterStore targetStore;
  ActorTestersUpdatePageArguments({this.key, @required this.targetStore});
}

/// QueryResultMappedQueryContainersViewPage arguments holder class
class QueryResultMappedQueryContainersViewPageArguments {
  final Key key;
  final MappedQueryContainerStore targetStore;
  final QueryResultStore ownerStore;
  QueryResultMappedQueryContainersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// QueryResultQueryContainersViewPage arguments holder class
class QueryResultQueryContainersViewPageArguments {
  final Key key;
  final QueryContainerStore targetStore;
  final QueryResultStore ownerStore;
  QueryResultQueryContainersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// QueryResultStaticQueryContainersViewPage arguments holder class
class QueryResultStaticQueryContainersViewPageArguments {
  final Key key;
  final QueryContainerStore targetStore;
  final QueryResultStore ownerStore;
  QueryResultStaticQueryContainersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TesterTestOpOperationOutputPage arguments holder class
class TesterTestOpOperationOutputPageArguments {
  final Key key;
  final QueryResultStore targetStore;
  TesterTestOpOperationOutputPageArguments({this.key, @required this.targetStore});
}

/// ParameterizedQueryTestActorErrorPage arguments holder class
class ParameterizedQueryTestActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  ParameterizedQueryTestActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
