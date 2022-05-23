//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/error/package.dart'
// Overwrite: true
// Template name: flutter/lib/error/package.dart.hbs
// Application: ParameterizedQueryTest::Actor

library actor.error;

import 'package:parameterized_query_test/actor/injector/injector.dart';
import 'package:parameterized_query_test/actor/l10n/app_localizations.dart';
import 'package:parameterized_query_test/actor/rest/package.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_state.dart';
import 'package:parameterized_query_test/actor/ui/routes/router.gr.dart' as router;
import 'package:parameterized_query_test/actor/utilities/package.dart';
import 'package:parameterized_query_test/actor/auth/auth.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'dart:convert';

part 'package.g.dart';
part 'error_handler.dart';
part 'message_handler.dart';
part 'judo_message.dart';
part 'validation_error.dart';
