//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/'+'app.dart'
// Overwrite: true
// Template name: flutter/lib/app.dart.hbs
// Application: ParameterizedQueryTest::Actor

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

import 'package:parameterized_query_test/actor/app_theme.dart';
import 'package:parameterized_query_test/actor/error/package.dart';
import 'package:parameterized_query_test/actor/ui/routes/router.gr.dart' as router;
import 'package:parameterized_query_test/actor/ui/drawer_items.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_state.dart';
import 'package:parameterized_query_test/actor/ui/guards/auth_guard.dart';
import 'package:parameterized_query_test/actor/utilities/package.dart';
import 'package:parameterized_query_test/actor/utilities/navigationitem_to_theme.dart';
import 'package:parameterized_query_test/actor/injector/injector.dart';
import 'package:parameterized_query_test/actor/l10n/app_localizations.dart';
import 'package:parameterized_query_test/actor/ui/scaffold.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_service.dart';
import 'package:parameterized_query_test/actor/ui/widgets/user.dart';
import 'package:parameterized_query_test/actor/ui/widgets/app_name_and_slogan.dart';
import 'package:parameterized_query_test/actor/ui/drawer_items__config.dart';

Future<bool> hasActorMenuAccess() async {
  // Anonymous access allowed
  return true;
}

class ParameterizedQueryTestActorApplication extends StatelessWidget {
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
        title: 'ParameterizedQueryTest',
        theme: AppTheme.of(context),
        home: ParameterizedQueryTestActorApplicationPage());
  }
}

class ParameterizedQueryTestActorApplicationPage extends StatefulWidget {
  final String title;

  ParameterizedQueryTestActorApplicationPage({Key key, this.title}) : super(key: key);

  @override
  ParameterizedQueryTestActorApplicationPageState createState() => ParameterizedQueryTestActorApplicationPageState();
}

class ParameterizedQueryTestActorApplicationPageState extends State<ParameterizedQueryTestActorApplicationPage> {
  @override
  Widget build(BuildContext context) {
    final navigation = locator<NavigationState>();

    final menu = Container(
      child: SafeArea(
        child: ParameterizedQueryTestActorDrawer(),
        right: false,
      ),
    );

    final screen = Row(
      children: <Widget>[
        if (!navigation.isMenuCollapsed(context)) menu,
        Expanded(
          child: ParameterizedQueryTestActorScaffold(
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

class ParameterizedQueryTestActorDrawer extends StatefulWidget {
  @override
  _ParameterizedQueryTestActorDrawerState createState() => new _ParameterizedQueryTestActorDrawerState();
}

class _ParameterizedQueryTestActorDrawerState extends State<ParameterizedQueryTestActorDrawer> {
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
                                    navigationState.open(router.Routes.parameterizedQueryTestActorSettingsPage);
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
                                            _auth.manualLogin();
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
            children: DrawerItemsConfig.getFilteredNavigationItems(ParameterizedQueryTestActorNavigationItems.navigationItems, _auth)
                .map((e) => navigationItemToTheme(e, context, _auth, navigationState, _selected, setState))
                .toList(),
          )
        : Container();
  }
}
