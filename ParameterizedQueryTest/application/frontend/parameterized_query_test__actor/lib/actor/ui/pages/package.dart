//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application
// Path expression: #pagesFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/ui/pages/package.dart.hbs
// Application: ParameterizedQueryTest::Actor

library actor.ui.pages;

// no extra packages provided

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:auto_route/auto_route_annotations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:parameterized_query_test/actor/rest/package.dart';
import 'package:parameterized_query_test/actor/injector/injector.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_state.dart';
import 'package:parameterized_query_test/actor/l10n/app_localizations.dart';

export 'actor/dashboard/package.dart';
export 'actor/testers/create/package.dart';
export 'actor/testers/update/package.dart';
export 'actor/testers/table/package.dart';
export 'actor/testers/view/package.dart';
export 'query_result/mapped_query_containers/view/package.dart';
export 'query_result/query_containers/view/package.dart';
export 'query_result/static_query_containers/view/package.dart';
export 'tester/test_op/operation_output/package.dart';

export 'settings.dart';

part 'blank_page.dart';
part 'error_page.dart';
