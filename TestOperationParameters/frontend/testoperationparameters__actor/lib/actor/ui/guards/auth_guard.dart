//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/guards/auth_guard.dart'
// Overwrite: true
// Template name: flutter/lib/ui/guards/auth_guard.dart.hbs
// Application: TestOperationParameters::Actor

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:test_operation_parameters/actor/injector/injector.dart';
import 'package:test_operation_parameters/actor/auth/auth.dart';
import 'package:test_operation_parameters/actor/ui/routes/router.gr.dart' as router;

class AuthGuard extends RouteGuard {
  @override
  Future<bool> canNavigate(ExtendedNavigatorState navigator, String routeName, Object arguments) async {
    var auth = locator<Auth>();
    if (auth.getAuthInfo().isPrincipalAllowed) {
      return true;
    }

    _navigateToErrorPage(navigator, routeName);
    return false;
  }

  void _navigateToErrorPage(ExtendedNavigatorState navigation, String routeName) {
    navigation.push(router.Routes.testOperationParametersActorErrorPage,
        arguments: router.TestOperationParametersActorErrorPageArguments(
          icon: Icon(Icons.error_outline),
          title: 'Unauthorized',
          errorMessage: 'You don\'t have permission to access Page: $routeName!',
        ));
  }
}
