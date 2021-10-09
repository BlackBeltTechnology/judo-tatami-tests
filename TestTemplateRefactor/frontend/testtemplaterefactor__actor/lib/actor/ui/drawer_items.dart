//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: TestTemplateRefactor::Actor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:test_template_refactor/actor/ui/routes/router.gr.dart';
import 'package:test_template_refactor/actor/utilities/package.dart';
import 'package:test_template_refactor/actor/l10n/app_localizations.dart';

class TestTemplateRefactorActorNavigationItems {
  static List<NavigationItem> navigationItems = [
    NavigationItem(
      route: Routes.actorFarmersTablePage,
      title: 'Menu',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorDentistsTablePage,
      title: 'Menu 2',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorHairDressersTablePage,
      title: 'Menu 3',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorOwnersTablePage,
      title: 'Menu 4',
      items: [],
    ),
  ];
}
