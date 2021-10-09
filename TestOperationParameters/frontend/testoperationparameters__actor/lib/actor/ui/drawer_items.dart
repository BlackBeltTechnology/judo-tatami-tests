//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: TestOperationParameters::Actor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:test_operation_parameters/actor/ui/routes/router.gr.dart';
import 'package:test_operation_parameters/actor/utilities/package.dart';
import 'package:test_operation_parameters/actor/l10n/app_localizations.dart';

class TestOperationParametersActorNavigationItems {
  static List<NavigationItem> navigationItems = [
    NavigationItem(
      route: Routes.actorGardenersTablePage,
      title: 'Menu',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorFloristsTablePage,
      title: 'Menu 2',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorGardensTablePage,
      title: 'Menu 3',
      items: [],
    ),
  ];
}
