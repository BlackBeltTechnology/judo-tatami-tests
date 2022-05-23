//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: ParameterizedQueryTest::Actor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:parameterized_query_test/actor/ui/routes/router.gr.dart';
import 'package:parameterized_query_test/actor/utilities/package.dart';
import 'package:parameterized_query_test/actor/l10n/app_localizations.dart';

class ParameterizedQueryTestActorNavigationItems {
  static List<NavigationItem> navigationItems = [
    NavigationItem(
      route: Routes.actorTestersTablePage,
      title: 'Tester',
      items: [],
    ),
  ];
}
