//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: FormsTest::test::TestActor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:forms_test/test_actor/ui/routes/router.gr.dart';
import 'package:forms_test/test_actor/utilities/package.dart';
import 'package:forms_test/test_actor/l10n/app_localizations.dart';

class FormsTestTestTestActorNavigationItems {
  static List<NavigationItem> navigationItems = [
    NavigationItem(
      route: Routes.testTestActorTestsTablePage,
      title: 'Menu',
      items: [],
    ),
    NavigationItem(
      route: Routes.testTestActorOtherTOsTablePage,
      title: 'Menu 2',
      items: [],
    ),
    NavigationItem(
      route: Routes.testTestActorOtherAssocTOsTablePage,
      title: 'Menu 3',
      items: [],
    ),
  ];
}
