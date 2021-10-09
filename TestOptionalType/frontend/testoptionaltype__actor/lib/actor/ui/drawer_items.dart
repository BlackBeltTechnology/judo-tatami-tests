//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: TestOptionalType::Actor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:test_optional_type/actor/ui/routes/router.gr.dart';
import 'package:test_optional_type/actor/utilities/package.dart';
import 'package:test_optional_type/actor/l10n/app_localizations.dart';

class TestOptionalTypeActorNavigationItems {
  static List<NavigationItem> navigationItems = [
    NavigationItem(
      route: Routes.actorCompaniesTablePage,
      title: 'Companies',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorBankAccountsTablePage,
      title: 'Bank Accounts',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorBanksTablePage,
      title: 'Banks',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorECompaniesTablePage,
      title: 'Company Entities',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorEAccountsTablePage,
      title: 'Account Entities',
      items: [],
    ),
    NavigationItem(
      route: Routes.actorEBanksTablePage,
      title: 'Bank Entities',
      items: [],
    ),
  ];
}
