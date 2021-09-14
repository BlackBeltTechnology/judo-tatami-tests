//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application
// Path expression: #pagesFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/ui/pages/package.dart.hbs
// Application: FormsTest::test::TestActor

library testActor.ui.pages;

// no extra packages provided

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:auto_route/auto_route_annotations.dart';
import 'package:forms_test/test_actor/rest/package.dart';
import 'package:forms_test/test_actor/injector/injector.dart';
import 'package:forms_test/test_actor/ui/navigation/navigation_state.dart';
import 'package:forms_test/test_actor/l10n/app_localizations.dart';

export 'test/test_actor/dashboard/package.dart';
export 'test/test_actor/tests/create/package.dart';
export 'test/test_actor/tests/update/package.dart';
export 'test/test_actor/tests/table/package.dart';
export 'test/test_actor/tests/view/package.dart';

export 'settings.dart';

part 'blank_page.dart';
part 'error_page.dart';
