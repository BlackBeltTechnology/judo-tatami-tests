//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/'+'app.dart'
// Overwrite: true
// Template name: flutter/lib/app.dart.hbs
// Application: TestOperationParameters::Actor

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'app__config.dart';
import 'app__config__typedefs.dart';
import 'auth/auth.dart';
import 'dart:async';
import 'package:flutter/scheduler.dart';
import 'repository/package.dart';

import 'package:test_operation_parameters/actor/app_theme.dart';
import 'package:test_operation_parameters/actor/error/error_handler.dart';
import 'package:test_operation_parameters/actor/ui/routes/router.gr.dart' as router;
import 'package:test_operation_parameters/actor/ui/drawer_items.dart';
import 'package:test_operation_parameters/actor/ui/navigation/navigation_state.dart';
import 'package:test_operation_parameters/actor/ui/guards/auth_guard.dart';
import 'package:test_operation_parameters/actor/utilities/package.dart';
import 'package:test_operation_parameters/actor/utilities/navigationitem_to_theme.dart';
import 'package:test_operation_parameters/actor/injector/injector.dart';
import 'package:test_operation_parameters/actor/l10n/app_localizations.dart';
import 'package:test_operation_parameters/actor/ui/scaffold.dart';
import 'package:test_operation_parameters/actor/ui/navigation/navigation_service.dart';
import 'package:test_operation_parameters/actor/ui/widgets/user.dart';
import 'package:test_operation_parameters/actor/ui/widgets/app_name_and_slogan.dart';
import 'package:test_operation_parameters/actor/ui/drawer_items__config.dart';

Future<bool> hasActorMenuAccess() async {
  // Anonymous access allowed
  return true;
}

class TestOperationParametersActorApplication extends StatelessWidget {
  AppConfigType appConfig = AppConfig();

  @override
  Widget build(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      ErrorHandler.navigateToBuiltInPage();
    });
    return MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeResolutionCallback: (Locale locale, Iterable<Locale> supportedLocales) {
          return appConfig.localeResolutionCallback(locale, supportedLocales);
        },
        title: 'TestOperationParameters',
        theme: AppTheme.of(context),
        home: TestOperationParametersActorApplicationPage());
  }
}

class TestOperationParametersActorApplicationPage extends StatefulWidget {
  final String title;

  TestOperationParametersActorApplicationPage({Key key, this.title}) : super(key: key);

  @override
  TestOperationParametersActorApplicationPageState createState() => TestOperationParametersActorApplicationPageState();
}

class TestOperationParametersActorApplicationPageState extends State<TestOperationParametersActorApplicationPage> {
  @override
  Widget build(BuildContext context) {
    final navigation = locator<NavigationState>();

    final menu = Container(
      child: SafeArea(
        child: TestOperationParametersActorDrawer(),
        right: false,
      ),
    );

    final screen = Row(
      children: <Widget>[
        if (!navigation.isMenuCollapsed(context)) menu,
        Expanded(
          child: TestOperationParametersActorScaffold(
            key: navigation.scaffoldKey,
            body: ExtendedNavigator(
              initialRoute: NavigationService.getInitialRoute(),
              key: navigation.navigatorKey,
              router: router.Router(),
              guards: [AuthGuard()],
            ),
          ),
        ),
      ],
    );

    return Container(
      color: AppTheme.of(context).primaryColor,
      child: screen,
    );
  }
}

class TestOperationParametersActorDrawer extends StatefulWidget {
  @override
  _TestOperationParametersActorDrawerState createState() => new _TestOperationParametersActorDrawerState();
}

class _TestOperationParametersActorDrawerState extends State<TestOperationParametersActorDrawer> {
  Future<bool> _hasActorMenuAccess;
  Auth _auth;

  @override
  void initState() {
    super.initState();
    _hasActorMenuAccess = hasActorMenuAccess();
    _auth = locator<Auth>();
  }

  @override
  Widget build(BuildContext context) {
    NavigationState navigationState = locator<NavigationState>();
    ThemeData theme = Theme.of(context);

    String _selected = navigationState.currentRoute; //widget.navigationState.currentRoute;
    return Container(
        width: JudoComponentCustomizer.get().getMenuWidth(),
        child: Drawer(
            child: Container(
          color: theme.cardColor,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(children: [
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    Column(children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                          child: Column(
                            children: [
                              AppNameAndSlogan(),
                              Container(
                                height: 13.3 * 3,
                              ),
                              User(auth: _auth),
                              Container(
                                height: 13.3 * 2,
                              ),
                              const Divider(),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [],
                      )
                    ]),
                    Theme(
                        child: actorMenuEntries(context, navigationState, _selected),
                        data: Theme.of(context).copyWith(primaryColor: theme.colorScheme.secondary)),
                    const Divider(),
                    Theme(
                        child: Column(children: [
                          isReleaseModeDebug
                              ? ListTile(
                                  leading: Icon(Icons.settings),
                                  title: Text(AppLocalizations.of(context).lookUpValue(context, 'Settings')),
                                  onTap: () {
                                    navigationState.open(router.Routes.testOperationParametersActorSettingsPage);
                                  },
                                )
                              : Container(),
                          _auth.isAuthenticationRequired()
                              ? Observer(
                                  builder: (_) => _auth.isLoggedIn()
                                      ? ListTile(
                                          leading: Icon(Icons.logout),
                                          title: Text(AppLocalizations.of(context).lookUpValue(context, 'Logout')),
                                          onTap: () {
                                            _auth.logout();
                                          },
                                        )
                                      : ListTile(
                                          leading: Icon(Icons.login),
                                          title: Text(AppLocalizations.of(context).lookUpValue(context, 'Login')),
                                          onTap: () {
                                            _auth.login();
                                          },
                                        ))
                              : Container(),
                        ]),
                        data: Theme.of(context).copyWith(primaryColor: theme.colorScheme.secondary))
                  ],
                ),
              ),
            ]),
          ),
        )));
  }

  Widget actorMenuEntries(BuildContext context, NavigationState navigationState, String _selected) {
    return !_auth.isAuthenticationRequired() || (_auth.isLoggedIn() && _auth.getAuthInfo().isPrincipalAllowed)
        ? Column(
            children: DrawerItemsConfig.getFilteredNavigationItems(TestOperationParametersActorNavigationItems.navigationItems, _auth)
                .map((e) => navigationItemToTheme(e, context, _auth, navigationState, _selected, setState))
                .toList(),
          )
        : Container();
  }
}
