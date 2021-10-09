
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/navigation/navigation_store.dart'
// Overwrite: true
// Template name: flutter/lib/ui/navigation/navigation_store.dart.hbs
// Application: TestUpdateAction::Employee

import 'package:test_update_action/employee/rest/package.dart';
import 'package:test_update_action/employee/injector/injector.dart';
import 'package:test_update_action/employee/repository/package.dart';
import 'package:test_update_action/employee/store/package.dart';
import '../routes/router.gr.dart';
import 'package:mobx/mobx.dart';

part 'navigation_store.g.dart';

class NavigationStore extends _NavigationStore with _$NavigationStore {}

abstract class _NavigationStore with Store {
    EmployeeRepository _actorRepository = locator<EmployeeRepository>();

    @observable
    String errorMessage;

}
