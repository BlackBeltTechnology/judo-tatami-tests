//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/package.dart.hbs
// Application: TestUpdateAction::Employee

library employee.repository;

// no extra packages provided

import 'dart:async';
import 'package:injectable/injectable.dart';

import 'package:test_update_action/employee/injector/injector.dart';
import 'package:test_update_action/employee/rest/package.dart';
import 'package:test_update_action/employee/store/package.dart';
import 'package:test_update_action/employee/ui/utilities/package.dart';
import 'package:test_update_action/employee/utilities/package.dart';

part 'mapper.dart';
part 'repository_filters.dart';
part 'employee/repository.dart';
part 'contract_for_action/contract_aggregation__repository.dart';
part 'contract_for_action/contract_reference__repository.dart';
part 'contract_for_action/contracts2__repository.dart';
part 'contract_for_action/partners__repository.dart';
part 'employee/contract_for_action__repository.dart';
part 'contract_for_action/repository.dart';
part 'contract_info/repository.dart';
part 'partner_info/repository.dart';

