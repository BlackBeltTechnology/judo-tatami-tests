
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/navigation/navigation_registry.dart'
// Overwrite: true
// Template name: flutter/lib/ui/navigation/navigation_registry.dart.hbs
// Application: TestUpdateAction::Employee

import 'package:injectable/injectable.dart';
import 'page_navigation.dart';
import '../pages/package.dart';
import 'navigation_store.dart';
import '../routes/router.gr.dart';

@lazySingleton
class NavigationRegistry {

  NavigationRegistry() {
    init();
  }

  void init() {
  }

  PageNavigation getPageNavigationByRoute (String route) {
    switch(route) {
        default:
            return null;
    }
  }

  static Object pageNavigationArgumentObject({PageNavigation pageNavigation, Object target, Object owner}) {
    switch(pageNavigation.route) {
        default:
            return null;
    }

  }

}