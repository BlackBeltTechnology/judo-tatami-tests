
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/error/'+'error_handler.dart'
// Overwrite: true
// Template name: flutter/lib/error/error_handler.dart.hbs
// Application: TestUpdateAction::Employee

import 'package:test_update_action/employee/rest/package.dart';
import 'package:test_update_action/employee/auth/auth.dart';
import 'package:test_update_action/employee/error/error_message.dart';
import 'package:test_update_action/employee/injector/injector.dart';
import 'package:test_update_action/employee/ui/navigation/navigation_state.dart';
import 'package:test_update_action/employee/utilities/package.dart';
import 'package:test_update_action/employee/ui/routes/router.gr.dart' as router;
import 'package:test_update_action/employee/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'dart:convert';
import 'package:judo_flutter_components/judo_flutter_components.dart';

enum ErrorLevel {error, warning, info, complete}

class ErrorHandler {

    String message;
    ErrorLevel level;
    String location;
    Map<String, dynamic> _details;
    Map<String, String> get getDetails => _details.map((key, value) {
      return MapEntry(key, value as String);
    });


    List<String> get getErrorParameters {
      var copyList = List.of(getDetails.values);
      copyList.removeLast();
      return copyList;
    }

    static ErrorHandler fromJson(Map<String, dynamic> json) {
      if (json == null) return null;
      try{
        var errorHandler = ErrorHandler();
        errorHandler.message = (json[r'code'] == null) ? null : json[r'code'];
        String level = (json[r'level'] == null) ? null : json[r'level'];
        errorHandler.level = level.toEnum(ErrorLevel.values);
        errorHandler.location = (json[r'location'] == null) ? null : json[r'location'];
        errorHandler._details = (json[r'details'] == null) ? null : json[r'details'];
        return errorHandler;
      } on Error {
        throw FormatException();
      } on Exception {
        throw FormatException();
      }
    }

    static void showCompleteSnack(BuildContext context, String message) {
      if (context == null || message == null) return;
      _showJudoSnack(context, message, ErrorLevel.complete);
    }

    static void showErrorSnack(BuildContext context, String jsonMessage, { ObservableMap<String, ErrorMessage> validationAttributeErrorMessageMap }) {
      if (context == null || jsonMessage == null) return;

      try {
        var decodedErrorJson = json.decode(jsonMessage);
        if (decodedErrorJson is List) {
          List errorList = (decodedErrorJson).map<ErrorHandler>((e) {
            return fromJson(e);
          }).toList();

          bool fieldErrorsExist = false;

          validationAttributeErrorMessageMap?.forEach((attribute, errorMessage) {
            ErrorHandler selectedError = errorList.firstWhere((error) => error.location == attribute, orElse: () => null);
            if (selectedError != null) {
              errorList.removeWhere((error) => error.location == selectedError.location);
              errorMessage.setMessage(AppLocalizations.of(context).lookUpValue(context, selectedError.message));
              fieldErrorsExist = true;
            } else {
              errorMessage.clearMessage();
            }
          });

          if (fieldErrorsExist) {
            _showJudoSnack(context, AppLocalizations.of(context).lookUpValue(context, 'Please make sure all fields are filled in correctly.'), ErrorLevel.error, customSnackDuration: Duration(seconds: 2));
          }
          
          errorList.forEach((element) => _showJudoSnack(context, AppLocalizations.of(context).lookUpValue(context, element.message), element.level));
        } else {
          ErrorHandler errorHandler = fromJson(decodedErrorJson);
          _showJudoSnack(context, AppLocalizations.of(context).lookUpValue(context, errorHandler.message), errorHandler.level);
        }
      } catch(error) {
        print(error);
        _showJudoSnack(context, AppLocalizations.of(context).lookUpValue(context, 'Something went wrong. Please contact with the system admins.'), ErrorLevel.error);
      }
    }

    static void _showJudoSnack(BuildContext context, String message, ErrorLevel errorLevel, {Duration customSnackDuration}) {
      if (context == null || message == null) return;
      final navigation = locator<NavigationState>();

      ScaffoldMessenger.of(navigation.scaffoldKey.currentContext).showSnackBar(SnackBar(
        content: Row(
          children: [
            Padding(
              padding: JudoComponentCustomizer.get().getDefaultPadding(),
              child: _getIconByErrorLevel(errorLevel),
            ),
            Text(
              message,
            ),
          ],
        ),
        duration: customSnackDuration ?? _getDurationByErrorLevel(errorLevel),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        backgroundColor: _getBackgroundColorByErrorLevel(errorLevel),
        padding: JudoComponentCustomizer.get().getDefaultPadding(),
        action: SnackBarAction(
          textColor: Colors.white,
          label: "Ok",
          onPressed: () {
            ScaffoldMessenger.of(navigation.scaffoldKey.currentContext).hideCurrentSnackBar();
          },
        ),
      ));
    }

    static Duration _getDurationByErrorLevel(ErrorLevel errorLevel) {
      if (errorLevel == null) return null;
      switch(errorLevel){
        case ErrorLevel.error:
          return Duration(days: 365);
        case ErrorLevel.info:
          return Duration(microseconds: 1500);
        case ErrorLevel.warning:
          return Duration(microseconds: 3000);
        case ErrorLevel.complete:
          return Duration(microseconds: 5000);
        default:
          return null;
      }
    }

    static Color _getBackgroundColorByErrorLevel(ErrorLevel errorLevel) {
      if (errorLevel == null) return null;
      switch(errorLevel){
        case ErrorLevel.error:
          return Colors.red.shade900;
        case ErrorLevel.info:
          return Colors.black45;
        case ErrorLevel.warning:
          return Colors.amber.shade900;
        case ErrorLevel.complete:
          return Colors.green;
        default:
          return null;
      }
    }

    static Icon _getIconByErrorLevel(ErrorLevel errorLevel) {
      if (errorLevel == null) return null;
      switch(errorLevel){
        case ErrorLevel.error:
          return Icon(Icons.error_outline, color: Colors.white,);
        case ErrorLevel.info:
          return Icon(Icons.info_outline, color: Colors.white,);
        case ErrorLevel.warning:
          return Icon(Icons.warning_amber_outlined, color: Colors.white,);
        case ErrorLevel.complete:
          return Icon(Icons.check_circle_outlined, color: Colors.white,);
        default:
          return null;
      }
    }

    static void navigateToErrorPage(dynamic error) {
        if (error is ApiException) {
            NavigationState navigation = locator<NavigationState>();
            navigation.open(router.Routes.testUpdateActionEmployeeErrorPage,
                arguments: router.TestUpdateActionEmployeeErrorPageArguments(
                    icon: Icon(Icons.error_outline),
                    title: 'Error',
                    errorCode: error.code,
                    errorMessage: error.message,
                    stackTrace: error.stackTrace.toString(),
                )
            );
        } else {
            NavigationState navigation = locator<NavigationState>();
            navigation.open(router.Routes.testUpdateActionEmployeeErrorPage,
            arguments: router.TestUpdateActionEmployeeErrorPageArguments(
                    icon: Icon(Icons.error_outline),
                    title: 'Error',
                    errorMessage: error.toString(),
                )
            );
        }
    }

    static void navigateToBuiltInPage() {
        var auth = locator<Auth>();
        NavigationState navigation = locator<NavigationState>();
        if (isNavigateToSettingsPage) {
            navigation.open(router.Routes.testUpdateActionEmployeeSettingsPage);
        } else {
            if(Info.serverDown) {
                navigation.open(router.Routes.testUpdateActionEmployeeErrorPage,
                    arguments: router.TestUpdateActionEmployeeErrorPageArguments(
                        icon: Icon(Icons.error_outline),
                        title: 'Server offline',
                        errorMessage: 'Server is unavailable.',
                    )
                );
            } else {
                if(auth.isAuthenticationRequired()) {
                    if (!auth.isAccessTokenSet()) {
                        navigation.open(router.Routes.testUpdateActionEmployeeErrorPage,
                            arguments: router.TestUpdateActionEmployeeErrorPageArguments(
                                icon: Icon(Icons.login),
                                title: 'Login required',
                                errorMessage: 'Please login to continue.',
                            )
                        );
                    }
                }
            }
        }
    }
}
