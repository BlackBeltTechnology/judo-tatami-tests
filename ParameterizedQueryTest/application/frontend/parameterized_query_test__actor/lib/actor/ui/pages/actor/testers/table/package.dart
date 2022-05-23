//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #getPagesForRouting(#application)
// Path expression: #pageStorePackagePath(#self)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/package.dart.hbs
// Application: ParameterizedQueryTest::Actor

library actor.ui.pages.actor.testers.table;

// no extra packages provided

import 'package:parameterized_query_test/actor/rest/package.dart';
import 'package:parameterized_query_test/actor/config/table_config.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import 'package:auto_route/auto_route_annotations.dart';
import 'package:file_picker/file_picker.dart';

import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:judo_icon_helper/icons_helper.dart';

import 'package:parameterized_query_test/actor/injector/injector.dart';
import 'package:parameterized_query_test/actor/store/package.dart';
import 'package:parameterized_query_test/actor/repository/package.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_state.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_registry.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_store.dart';
import 'package:parameterized_query_test/actor/ui/navigation/navigation_service.dart';
import 'package:parameterized_query_test/actor/ui/navigation/page_navigation.dart';
import 'package:parameterized_query_test/actor/ui/routes/router.gr.dart';
import 'package:parameterized_query_test/actor/utilities/package.dart';
import 'package:parameterized_query_test/actor/ui/utilities/package.dart';
import 'package:parameterized_query_test/actor/error/package.dart';
import 'package:parameterized_query_test/actor/l10n/app_localizations.dart';
import 'package:parameterized_query_test/actor/error/package.dart';

import 'package:parameterized_query_test/actor/ui/pages/package.dart';

import 'package:parameterized_query_test/actor/rest/downloader/downloader.dart';

part 'package.g.dart';
part 'page.dart';
part 'page__config.dart';
part 'page__config__typedefs.dart';
part 'table__config.dart';
part 'page_actions.dart';

part 'mobile/body.dart';
part 'mobile/testers__table.dart';
part 'tablet/body.dart';
part 'tablet/testers__table.dart';
part 'desktop/body.dart';
part 'desktop/testers__table.dart';
