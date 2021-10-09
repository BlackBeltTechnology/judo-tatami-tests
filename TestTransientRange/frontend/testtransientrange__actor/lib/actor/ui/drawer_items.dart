
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/drawer_items.dart'
// Overwrite: true
// Template name: flutter/lib/ui/drawer_items.dart.hbs
// Application: TestTransientRange::Actor

import 'package:flutter/material.dart';
import 'package:judo_icon_helper/icons_helper.dart';
import 'package:test_transient_range/actor/ui/routes/router.gr.dart';
import 'package:test_transient_range/actor/utilities/package.dart';
import 'package:test_transient_range/actor/l10n/app_localizations.dart';


class TestTransientRangeActorNavigationItems {
    static List<NavigationItem> navigationItems = [
            NavigationItem(
                    route: Routes.actorWindowsTablePage,
                    title: 'Menu',
                items: [
                ],
            ),
    ];
}
