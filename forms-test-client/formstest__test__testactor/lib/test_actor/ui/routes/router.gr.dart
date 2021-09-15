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
  static const String testTestActorTestsTablePage = '/formstest-test-testactor-tests-table';
  static const String _testTestActorTestsViewPage = '/formstest-test-testactor-tests-view/:id';
  static String testTestActorTestsViewPage({@required dynamic id}) => '/formstest-test-testactor-tests-view/$id';
  static const String testTestActorDashboardPage = '/';
  static const String testTestActorTestsCreatePage = '/formstest-test-testactor-tests-create';
  static const String testTestActorTestsUpdatePage = '/formstest-test-testactor-tests-edit';
  static const String formsTestTestTestActorSettingsPage = '/forms-test-test-test-actor-settings-page';
  static const String formsTestTestTestActorErrorPage = '/forms-test-test-test-actor-error-page';
  static const String formsTestTestTestActorBlankPage = '/forms-test-test-test-actor-blank-page';
  static const all = <String>{
    testTestActorTestsTablePage,
    _testTestActorTestsViewPage,
    testTestActorDashboardPage,
    testTestActorTestsCreatePage,
    testTestActorTestsUpdatePage,
    formsTestTestTestActorSettingsPage,
    formsTestTestTestActorErrorPage,
    formsTestTestTestActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.testTestActorTestsTablePage, page: TestTestActorTestsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._testTestActorTestsViewPage, page: TestTestActorTestsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorDashboardPage, page: TestTestActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorTestsCreatePage, page: TestTestActorTestsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorTestsUpdatePage, page: TestTestActorTestsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.formsTestTestTestActorSettingsPage, page: FormsTestTestTestActorSettingsPage),
    RouteDef(Routes.formsTestTestTestActorErrorPage, page: FormsTestTestTestActorErrorPage),
    RouteDef(Routes.formsTestTestTestActorBlankPage, page: FormsTestTestTestActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    TestTestActorTestsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorTestsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorTestsViewPage: (data) {
      final args = data.getArgs<TestTestActorTestsViewPageArguments>(
        orElse: () => TestTestActorTestsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorTestsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorDashboardPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorDashboardPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorTestsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const TestTestActorTestsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorTestsUpdatePage: (data) {
      final args = data.getArgs<TestTestActorTestsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorTestsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FormsTestTestTestActorSettingsPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FormsTestTestTestActorSettingsPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    FormsTestTestTestActorErrorPage: (data) {
      final args = data.getArgs<FormsTestTestTestActorErrorPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FormsTestTestTestActorErrorPage(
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
    FormsTestTestTestActorBlankPage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => FormsTestTestTestActorBlankPage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
  };
}

/// ************************************************************************
/// Arguments holder classes
/// *************************************************************************

/// TestTestActorTestsViewPage arguments holder class
class TestTestActorTestsViewPageArguments {
  final Key key;
  TestTestActorTestsViewPageArguments({this.key});
}

/// TestTestActorTestsUpdatePage arguments holder class
class TestTestActorTestsUpdatePageArguments {
  final Key key;
  final TestTestFormTOStore targetStore;
  TestTestActorTestsUpdatePageArguments({this.key, @required this.targetStore});
}

/// FormsTestTestTestActorErrorPage arguments holder class
class FormsTestTestTestActorErrorPageArguments {
  final int errorCode;
  final String errorMessage;
  final String errorDescription;
  final String stackTrace;
  final Icon icon;
  final String title;
  FormsTestTestTestActorErrorPageArguments({this.errorCode, @required this.errorMessage, this.errorDescription, this.stackTrace, this.icon, this.title});
}
