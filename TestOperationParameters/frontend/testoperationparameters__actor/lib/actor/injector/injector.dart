//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/injector/injector.dart'
// Overwrite: true
// Template name: flutter/lib/injector/injector.dart.hbs
// Application: TestOperationParameters::Actor

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:test_operation_parameters/actor/injector/injector.config.dart';

final locator = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt', // default
  preferRelativeImports: true, // default
  asExtension: false, // default
)
void configureDependencies() => $initGetIt(locator);
