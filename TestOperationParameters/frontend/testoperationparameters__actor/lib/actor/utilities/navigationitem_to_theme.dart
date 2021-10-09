import 'package:flutter/material.dart';
import 'package:judo_flutter_components/judo_flutter_components.dart';

import 'package:test_operation_parameters/actor/auth/auth.dart';
import 'package:test_operation_parameters/actor/error/error_handler.dart';
import 'package:test_operation_parameters/actor/l10n/app_localizations.dart';
import 'package:test_operation_parameters/actor/ui/navigation/navigation_state.dart';
import 'package:test_operation_parameters/actor/utilities/package.dart';

Theme navigationItemToTheme(
  NavigationItem navigationItem,
  BuildContext context,
  Auth auth,
  NavigationState navigationState,
  String selected,
  Function setState,
) {
  if (navigationItem.isGroup == true) {
    return _navigationGroupToTheme(navigationItem, context, auth, navigationState, selected, setState);
  }
  return _navigationItemToTheme(navigationItem, context, auth, navigationState, selected, setState);
}

Theme _navigationGroupToTheme(
        NavigationItem navigationItem, BuildContext context, Auth auth, NavigationState navigationState, String selected, Function setState) =>
    Theme(
      data: JudoComponentCustomizer.get().getMenuTheme(Theme.of(context)),
      child: Column(
        children: [
          ListTile(
            title: Text(
              AppLocalizations.of(context).lookUpValue(context, navigationItem.title),
              style: TextStyle(color: Theme.of(context).disabledColor),
            ),
            selected: false,
          ),
          Column(
            children: (navigationItem.items != null && navigationItem.items.length > 0)
                ? navigationItem.items.map((e) => _navigationItemToTheme(e, context, auth, navigationState, selected, setState)).toList()
                : [],
          ),
        ],
      ),
    );

Theme _navigationItemToTheme(
        NavigationItem navigationItem, BuildContext context, Auth auth, NavigationState navigationState, String selected, Function setState) =>
    Theme(
      data: JudoComponentCustomizer.get().getMenuTheme(Theme.of(context)),
      child: ListTile(
        leading: navigationItem.leading,
        title: Text(AppLocalizations.of(context).lookUpValue(context, navigationItem.title)),
        onTap: () {
          if (Info.serverDown) {
            ErrorHandler.navigateToBuiltInPage();
          } else {
            if (auth.isAuthenticationRequired() && !auth.isLoggedIn()) {
              auth.login();
            } else {
              navigationState.navigateTo(navigationItem.route);
              setState(() => {});
            }
          }
        },
        selected: navigationItem.route == selected,
      ),
    );
