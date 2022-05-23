//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/error/'+'error_handler.dart'
// Overwrite: true
// Template name: flutter/lib/error/error_handler.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.error;

class ErrorHandler {
  static void navigateToErrorPage(dynamic error) {
    if (error is ApiException) {
      NavigationState navigation = locator<NavigationState>();
      navigation.open(router.Routes.parameterizedQueryTestActorErrorPage,
          arguments: router.ParameterizedQueryTestActorErrorPageArguments(
            icon: Icon(Icons.error_outline),
            title: 'Error',
            errorCode: error.code,
            errorMessage: error.message,
            stackTrace: error.stackTrace.toString(),
          ));
    } else {
      NavigationState navigation = locator<NavigationState>();
      navigation.open(router.Routes.parameterizedQueryTestActorErrorPage,
          arguments: router.ParameterizedQueryTestActorErrorPageArguments(
            icon: Icon(Icons.error_outline),
            title: 'Error',
            errorMessage: error.toString(),
          ));
    }
  }

  static void navigateToBuiltInPage() {
    var auth = locator<Auth>();
    NavigationState navigation = locator<NavigationState>();
    if (isNavigateToSettingsPage) {
      navigation.open(router.Routes.parameterizedQueryTestActorSettingsPage);
    } else {
      if (Info.serverDown) {
        navigation.open(router.Routes.parameterizedQueryTestActorErrorPage,
            arguments: router.ParameterizedQueryTestActorErrorPageArguments(
              icon: Icon(Icons.error_outline),
              title: 'Server offline',
              errorMessage: 'Server is unavailable.',
            ));
      } else {
        if (auth.isAuthenticationRequired()) {
          if (!auth.isAccessTokenSet()) {
            navigation.open(router.Routes.parameterizedQueryTestActorErrorPage,
                arguments: router.ParameterizedQueryTestActorErrorPageArguments(
                  icon: Icon(Icons.login),
                  title: 'Login required',
                  errorMessage: 'Please login to continue.',
                ));
          }
        }
      }
    }
  }
}
