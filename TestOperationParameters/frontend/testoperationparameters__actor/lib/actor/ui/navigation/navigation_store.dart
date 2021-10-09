//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.layoutTypes.?[original]
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/navigation/navigation_store.dart'
// Overwrite: true
// Template name: flutter/lib/ui/navigation/navigation_store.dart.hbs
// Application: TestOperationParameters::Actor

import 'package:test_operation_parameters/actor/rest/package.dart';
import 'package:test_operation_parameters/actor/injector/injector.dart';
import 'package:test_operation_parameters/actor/repository/package.dart';
import 'package:test_operation_parameters/actor/store/package.dart';
import '../routes/router.gr.dart';
import 'package:mobx/mobx.dart';

part 'navigation_store.g.dart';

class NavigationStore extends _NavigationStore with _$NavigationStore {}

abstract class _NavigationStore with Store {
  ActorRepository _actorRepository = locator<ActorRepository>();

  @observable
  String errorMessage;
}
