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
  static const String testTestActorOtherAssocTOsTablePage = '/formstest-test-testactor-otherassoctos-table';
  static const String _testTestActorOtherAssocTOsViewPage = '/formstest-test-testactor-otherassoctos-view/:id';
  static String testTestActorOtherAssocTOsViewPage({@required dynamic id}) => '/formstest-test-testactor-otherassoctos-view/$id';
  static const String testTestActorOtherTOsTablePage = '/formstest-test-testactor-othertos-table';
  static const String _testTestActorOtherTOsViewPage = '/formstest-test-testactor-othertos-view/:id';
  static String testTestActorOtherTOsViewPage({@required dynamic id}) => '/formstest-test-testactor-othertos-view/$id';
  static const String testTestActorTestsTablePage = '/formstest-test-testactor-tests-table';
  static const String _testTestActorTestsViewPage = '/formstest-test-testactor-tests-view/:id';
  static String testTestActorTestsViewPage({@required dynamic id}) => '/formstest-test-testactor-tests-view/$id';
  static const String testTestActorDashboardPage = '/';
  static const String testTestActorOtherAssocTOsCreatePage = '/formstest-test-testactor-otherassoctos-create';
  static const String testTestActorOtherAssocTOsUpdatePage = '/formstest-test-testactor-otherassoctos-edit';
  static const String testTestActorOtherTOsCreatePage = '/formstest-test-testactor-othertos-create';
  static const String testTestActorOtherTOsUpdatePage = '/formstest-test-testactor-othertos-edit';
  static const String testTestActorTestsCreatePage = '/formstest-test-testactor-tests-create';
  static const String testTestActorTestsUpdatePage = '/formstest-test-testactor-tests-edit';
  static const String testTestFormTOActionOperationInputPage = '/formstest-test-testformto-action-input';
  static const String testTestFormTOMultipleOtherAssocTOCreatePage = '/formstest-test-testformto-multipleotherassocto-create';
  static const String testTestFormTOMultipleOtherAssocTOUpdatePage = '/formstest-test-testformto-multipleotherassocto-edit';
  static const String testTestFormTOMultipleOtherAssocTOTablePage = '/formstest-test-testformto-multipleotherassocto-table';
  static const String testTestFormTOMultipleOtherAssocTOViewPage = '/formstest-test-testformto-multipleotherassocto-view';
  static const String testTestFormTOMultipleOthersCreatePage = '/formstest-test-testformto-multipleothers-create';
  static const String testTestFormTOMultipleOthersUpdatePage = '/formstest-test-testformto-multipleothers-edit';
  static const String testTestFormTOMultipleOthersViewPage = '/formstest-test-testformto-multipleothers-view';
  static const String testTestFormTOOneOtherCreatePage = '/formstest-test-testformto-oneother-create';
  static const String testTestFormTOOneOtherUpdatePage = '/formstest-test-testformto-oneother-edit';
  static const String testTestFormTOOneOtherViewPage = '/formstest-test-testformto-oneother-view';
  static const String testTestFormTOOneOtherAssocTOCreatePage = '/formstest-test-testformto-oneotherassocto-create';
  static const String testTestFormTOOneOtherAssocTOUpdatePage = '/formstest-test-testformto-oneotherassocto-edit';
  static const String testTestFormTOOneOtherAssocTOTablePage = '/formstest-test-testformto-oneotherassocto-table';
  static const String testTestFormTOOneOtherAssocTOViewPage = '/formstest-test-testformto-oneotherassocto-view';
  static const String formsTestTestTestActorSettingsPage = '/forms-test-test-test-actor-settings-page';
  static const String formsTestTestTestActorErrorPage = '/forms-test-test-test-actor-error-page';
  static const String formsTestTestTestActorBlankPage = '/forms-test-test-test-actor-blank-page';
  static const all = <String>{
    testTestActorOtherAssocTOsTablePage,
    _testTestActorOtherAssocTOsViewPage,
    testTestActorOtherTOsTablePage,
    _testTestActorOtherTOsViewPage,
    testTestActorTestsTablePage,
    _testTestActorTestsViewPage,
    testTestActorDashboardPage,
    testTestActorOtherAssocTOsCreatePage,
    testTestActorOtherAssocTOsUpdatePage,
    testTestActorOtherTOsCreatePage,
    testTestActorOtherTOsUpdatePage,
    testTestActorTestsCreatePage,
    testTestActorTestsUpdatePage,
    testTestFormTOActionOperationInputPage,
    testTestFormTOMultipleOtherAssocTOCreatePage,
    testTestFormTOMultipleOtherAssocTOUpdatePage,
    testTestFormTOMultipleOtherAssocTOTablePage,
    testTestFormTOMultipleOtherAssocTOViewPage,
    testTestFormTOMultipleOthersCreatePage,
    testTestFormTOMultipleOthersUpdatePage,
    testTestFormTOMultipleOthersViewPage,
    testTestFormTOOneOtherCreatePage,
    testTestFormTOOneOtherUpdatePage,
    testTestFormTOOneOtherViewPage,
    testTestFormTOOneOtherAssocTOCreatePage,
    testTestFormTOOneOtherAssocTOUpdatePage,
    testTestFormTOOneOtherAssocTOTablePage,
    testTestFormTOOneOtherAssocTOViewPage,
    formsTestTestTestActorSettingsPage,
    formsTestTestTestActorErrorPage,
    formsTestTestTestActorBlankPage,
  };
}

class Router extends RouterBase {
  @override
  List<RouteDef> get routes => _routes;
  final _routes = <RouteDef>[
    RouteDef(Routes.testTestActorOtherAssocTOsTablePage, page: TestTestActorOtherAssocTOsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._testTestActorOtherAssocTOsViewPage, page: TestTestActorOtherAssocTOsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorOtherTOsTablePage, page: TestTestActorOtherTOsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._testTestActorOtherTOsViewPage, page: TestTestActorOtherTOsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorTestsTablePage, page: TestTestActorTestsTablePage, guards: [AuthGuard]),
    RouteDef(Routes._testTestActorTestsViewPage, page: TestTestActorTestsViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorDashboardPage, page: TestTestActorDashboardPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorOtherAssocTOsCreatePage, page: TestTestActorOtherAssocTOsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorOtherAssocTOsUpdatePage, page: TestTestActorOtherAssocTOsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorOtherTOsCreatePage, page: TestTestActorOtherTOsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorOtherTOsUpdatePage, page: TestTestActorOtherTOsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorTestsCreatePage, page: TestTestActorTestsCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestActorTestsUpdatePage, page: TestTestActorTestsUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOActionOperationInputPage, page: TestTestFormTOActionOperationInputPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOtherAssocTOCreatePage, page: TestTestFormTOMultipleOtherAssocTOCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOtherAssocTOUpdatePage, page: TestTestFormTOMultipleOtherAssocTOUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOtherAssocTOTablePage, page: TestTestFormTOMultipleOtherAssocTOTablePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOtherAssocTOViewPage, page: TestTestFormTOMultipleOtherAssocTOViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOthersCreatePage, page: TestTestFormTOMultipleOthersCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOthersUpdatePage, page: TestTestFormTOMultipleOthersUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOMultipleOthersViewPage, page: TestTestFormTOMultipleOthersViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherCreatePage, page: TestTestFormTOOneOtherCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherUpdatePage, page: TestTestFormTOOneOtherUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherViewPage, page: TestTestFormTOOneOtherViewPage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherAssocTOCreatePage, page: TestTestFormTOOneOtherAssocTOCreatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherAssocTOUpdatePage, page: TestTestFormTOOneOtherAssocTOUpdatePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherAssocTOTablePage, page: TestTestFormTOOneOtherAssocTOTablePage, guards: [AuthGuard]),
    RouteDef(Routes.testTestFormTOOneOtherAssocTOViewPage, page: TestTestFormTOOneOtherAssocTOViewPage, guards: [AuthGuard]),
    RouteDef(Routes.formsTestTestTestActorSettingsPage, page: FormsTestTestTestActorSettingsPage),
    RouteDef(Routes.formsTestTestTestActorErrorPage, page: FormsTestTestTestActorErrorPage),
    RouteDef(Routes.formsTestTestTestActorBlankPage, page: FormsTestTestTestActorBlankPage),
  ];
  @override
  Map<Type, AutoRouteFactory> get pagesMap => _pagesMap;
  final _pagesMap = <Type, AutoRouteFactory>{
    TestTestActorOtherAssocTOsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorOtherAssocTOsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorOtherAssocTOsViewPage: (data) {
      final args = data.getArgs<TestTestActorOtherAssocTOsViewPageArguments>(
        orElse: () => TestTestActorOtherAssocTOsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorOtherAssocTOsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorOtherTOsTablePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorOtherTOsTablePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorOtherTOsViewPage: (data) {
      final args = data.getArgs<TestTestActorOtherTOsViewPageArguments>(
        orElse: () => TestTestActorOtherTOsViewPageArguments(),
      );
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorOtherTOsViewPage(
          key: args.key,
          idParam: data.pathParams['id'].stringValue,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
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
    TestTestActorOtherAssocTOsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const TestTestActorOtherAssocTOsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorOtherAssocTOsUpdatePage: (data) {
      final args = data.getArgs<TestTestActorOtherAssocTOsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorOtherAssocTOsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorOtherTOsCreatePage: (data) {
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => const TestTestActorOtherTOsCreatePage(),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestActorOtherTOsUpdatePage: (data) {
      final args = data.getArgs<TestTestActorOtherTOsUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestActorOtherTOsUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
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
    TestTestFormTOActionOperationInputPage: (data) {
      final args = data.getArgs<TestTestFormTOActionOperationInputPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOActionOperationInputPage(
          key: args.key,
          operationCall: args.operationCall,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOtherAssocTOCreatePage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOtherAssocTOCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOtherAssocTOCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOtherAssocTOUpdatePage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOtherAssocTOUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOtherAssocTOUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOtherAssocTOTablePage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOtherAssocTOTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOtherAssocTOTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOtherAssocTOViewPage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOtherAssocTOViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOtherAssocTOViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOthersCreatePage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOthersCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOthersCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOthersUpdatePage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOthersUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOthersUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOMultipleOthersViewPage: (data) {
      final args = data.getArgs<TestTestFormTOMultipleOthersViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOMultipleOthersViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherCreatePage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherUpdatePage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherViewPage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherAssocTOCreatePage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherAssocTOCreatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherAssocTOCreatePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherAssocTOUpdatePage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherAssocTOUpdatePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherAssocTOUpdatePage(
          key: args.key,
          targetStore: args.targetStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherAssocTOTablePage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherAssocTOTablePageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherAssocTOTablePage(
          key: args.key,
          ownerStore: args.ownerStore,
        ),
        settings: data,
        transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      );
    },
    TestTestFormTOOneOtherAssocTOViewPage: (data) {
      final args = data.getArgs<TestTestFormTOOneOtherAssocTOViewPageArguments>(nullOk: false);
      return PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => TestTestFormTOOneOtherAssocTOViewPage(
          key: args.key,
          targetStore: args.targetStore,
          ownerStore: args.ownerStore,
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

/// TestTestActorOtherAssocTOsViewPage arguments holder class
class TestTestActorOtherAssocTOsViewPageArguments {
  final Key key;
  TestTestActorOtherAssocTOsViewPageArguments({this.key});
}

/// TestTestActorOtherTOsViewPage arguments holder class
class TestTestActorOtherTOsViewPageArguments {
  final Key key;
  TestTestActorOtherTOsViewPageArguments({this.key});
}

/// TestTestActorTestsViewPage arguments holder class
class TestTestActorTestsViewPageArguments {
  final Key key;
  TestTestActorTestsViewPageArguments({this.key});
}

/// TestTestActorOtherAssocTOsUpdatePage arguments holder class
class TestTestActorOtherAssocTOsUpdatePageArguments {
  final Key key;
  final TestOtherAssocTOStore targetStore;
  TestTestActorOtherAssocTOsUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestActorOtherTOsUpdatePage arguments holder class
class TestTestActorOtherTOsUpdatePageArguments {
  final Key key;
  final TestOtherTOStore targetStore;
  TestTestActorOtherTOsUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestActorTestsUpdatePage arguments holder class
class TestTestActorTestsUpdatePageArguments {
  final Key key;
  final TestTestFormTOStore targetStore;
  TestTestActorTestsUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestFormTOActionOperationInputPage arguments holder class
class TestTestFormTOActionOperationInputPageArguments {
  final Key key;
  final Function operationCall;
  TestTestFormTOActionOperationInputPageArguments({this.key, @required this.operationCall});
}

/// TestTestFormTOMultipleOtherAssocTOCreatePage arguments holder class
class TestTestFormTOMultipleOtherAssocTOCreatePageArguments {
  final Key key;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOMultipleOtherAssocTOCreatePageArguments({this.key, @required this.ownerStore});
}

/// TestTestFormTOMultipleOtherAssocTOUpdatePage arguments holder class
class TestTestFormTOMultipleOtherAssocTOUpdatePageArguments {
  final Key key;
  final TestOtherAssocTOStore targetStore;
  TestTestFormTOMultipleOtherAssocTOUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestFormTOMultipleOtherAssocTOTablePage arguments holder class
class TestTestFormTOMultipleOtherAssocTOTablePageArguments {
  final Key key;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOMultipleOtherAssocTOTablePageArguments({this.key, @required this.ownerStore});
}

/// TestTestFormTOMultipleOtherAssocTOViewPage arguments holder class
class TestTestFormTOMultipleOtherAssocTOViewPageArguments {
  final Key key;
  final TestOtherAssocTOStore targetStore;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOMultipleOtherAssocTOViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestTestFormTOMultipleOthersCreatePage arguments holder class
class TestTestFormTOMultipleOthersCreatePageArguments {
  final Key key;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOMultipleOthersCreatePageArguments({this.key, @required this.ownerStore});
}

/// TestTestFormTOMultipleOthersUpdatePage arguments holder class
class TestTestFormTOMultipleOthersUpdatePageArguments {
  final Key key;
  final TestOtherTOStore targetStore;
  TestTestFormTOMultipleOthersUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestFormTOMultipleOthersViewPage arguments holder class
class TestTestFormTOMultipleOthersViewPageArguments {
  final Key key;
  final TestOtherTOStore targetStore;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOMultipleOthersViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestTestFormTOOneOtherCreatePage arguments holder class
class TestTestFormTOOneOtherCreatePageArguments {
  final Key key;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOOneOtherCreatePageArguments({this.key, @required this.ownerStore});
}

/// TestTestFormTOOneOtherUpdatePage arguments holder class
class TestTestFormTOOneOtherUpdatePageArguments {
  final Key key;
  final TestOtherTOStore targetStore;
  TestTestFormTOOneOtherUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestFormTOOneOtherViewPage arguments holder class
class TestTestFormTOOneOtherViewPageArguments {
  final Key key;
  final TestOtherTOStore targetStore;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOOneOtherViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
}

/// TestTestFormTOOneOtherAssocTOCreatePage arguments holder class
class TestTestFormTOOneOtherAssocTOCreatePageArguments {
  final Key key;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOOneOtherAssocTOCreatePageArguments({this.key, @required this.ownerStore});
}

/// TestTestFormTOOneOtherAssocTOUpdatePage arguments holder class
class TestTestFormTOOneOtherAssocTOUpdatePageArguments {
  final Key key;
  final TestOtherAssocTOStore targetStore;
  TestTestFormTOOneOtherAssocTOUpdatePageArguments({this.key, @required this.targetStore});
}

/// TestTestFormTOOneOtherAssocTOTablePage arguments holder class
class TestTestFormTOOneOtherAssocTOTablePageArguments {
  final Key key;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOOneOtherAssocTOTablePageArguments({this.key, @required this.ownerStore});
}

/// TestTestFormTOOneOtherAssocTOViewPage arguments holder class
class TestTestFormTOOneOtherAssocTOViewPageArguments {
  final Key key;
  final TestOtherAssocTOStore targetStore;
  final TestTestFormTOStore ownerStore;
  TestTestFormTOOneOtherAssocTOViewPageArguments({this.key, @required this.targetStore, @required this.ownerStore});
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
