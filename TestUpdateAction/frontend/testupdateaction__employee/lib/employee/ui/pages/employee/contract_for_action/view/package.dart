
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pages
// Path expression: #pageStorePackagePath(#self)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/package.dart.hbs
// Application: TestUpdateAction::Employee

library employee.ui.pages.employee.contract_for_action.view;

// no extra packages provided

import 'package:test_update_action/employee/rest/package.dart';
import 'package:test_update_action/employee/config/table_config.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import 'package:auto_route/auto_route_annotations.dart';

import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:judo_icon_helper/icons_helper.dart';

import 'package:test_update_action/employee/injector/injector.dart';
import 'package:test_update_action/employee/store/package.dart';
import 'package:test_update_action/employee/repository/package.dart';
import 'package:test_update_action/employee/ui/navigation/navigation_state.dart';
import 'package:test_update_action/employee/ui/navigation/navigation_registry.dart';
import 'package:test_update_action/employee/ui/navigation/navigation_store.dart';
import 'package:test_update_action/employee/ui/navigation/navigation_service.dart';
import 'package:test_update_action/employee/ui/navigation/page_navigation.dart';
import 'package:test_update_action/employee/ui/routes/router.gr.dart';
import 'package:test_update_action/employee/utilities/package.dart';
import 'package:test_update_action/employee/ui/utilities/package.dart';
import 'package:test_update_action/employee/error/error_handler.dart';
import 'package:test_update_action/employee/l10n/app_localizations.dart';
import 'package:test_update_action/employee/error/error_message.dart';

import 'package:test_update_action/employee/ui/pages/package.dart';

part 'package.g.dart';
part 'page.dart';
part 'page__config.dart';
part 'page__config__typedefs.dart';
part 'page_actions.dart';
part 'sort_comparator.dart';

part 'mobile/body.dart';
part 'mobile/partners__table.dart';
part 'tablet/body.dart';
part 'tablet/partners__table.dart';
part 'desktop/body.dart';
part 'desktop/partners__table.dart';
