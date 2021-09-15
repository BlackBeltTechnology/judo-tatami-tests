//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/package.dart.hbs
// Application: TestTransientFields::Actor

library actor.repository;

// no extra packages provided

import 'dart:async';
import 'package:injectable/injectable.dart';

import 'package:test_transient_fields/actor/injector/injector.dart';
import 'package:test_transient_fields/actor/rest/package.dart';
import 'package:test_transient_fields/actor/store/package.dart';
import 'package:test_transient_fields/actor/ui/utilities/package.dart';
import 'package:test_transient_fields/actor/utilities/package.dart';

part 'mapper.dart';
part 'repository_filters.dart';
part 'actor/repository.dart';
part 'actor/campaigns__repository.dart';
part 'actor/managers__repository.dart';
part 'campaign/confirmation_requests__repository.dart';
part 'campaign/future_requests__repository.dart';
part 'campaign/message__repository.dart';
part 'campaign/messages__repository.dart';
part 'confirmation_request/funding__repository.dart';
part 'confirmation_request/manager__repository.dart';
part 'message/all_managers__repository.dart';
part 'message/assistants__repository.dart';
part 'message/manager__repository.dart';
part 'campaign/repository.dart';
part 'confirmation_request/repository.dart';
part 'funding/repository.dart';
part 'manager/repository.dart';
part 'message/repository.dart';
