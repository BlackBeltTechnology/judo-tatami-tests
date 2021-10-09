//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: TestReadOnly::Actor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:test_read_only/actor/ui/routes/router.gr.dart';
import 'package:test_read_only/actor/utilities/package.dart';
import 'package:test_read_only/actor/l10n/app_localizations.dart';

class TestReadOnlyActorNavigationItems {
  static List<NavigationItem> navigationItems = [
    NavigationItem(
      route: Routes.actorRoomsTablePage,
      title: 'Rooms',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorColoursTablePage,
      title: 'Colours',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorDoorsTablePage,
      title: 'Doors',
      items: [],
    ),
  ];
}
