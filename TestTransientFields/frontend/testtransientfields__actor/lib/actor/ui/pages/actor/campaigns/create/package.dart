//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pages
// Path expression: #pageStorePackagePath(#self)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/package.dart.hbs
// Application: TestTransientFields::Actor

library actor.ui.pages.actor.campaigns.create;

// no extra packages provided

import 'package:test_transient_fields/actor/rest/package.dart';
import 'package:test_transient_fields/actor/config/table_config.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import 'package:auto_route/auto_route_annotations.dart';

import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:judo_icon_helper/icons_helper.dart';

import 'package:test_transient_fields/actor/injector/injector.dart';
import 'package:test_transient_fields/actor/store/package.dart';
import 'package:test_transient_fields/actor/repository/package.dart';
import 'package:test_transient_fields/actor/ui/navigation/navigation_state.dart';
import 'package:test_transient_fields/actor/ui/navigation/navigation_registry.dart';
import 'package:test_transient_fields/actor/ui/navigation/navigation_store.dart';
import 'package:test_transient_fields/actor/ui/navigation/navigation_service.dart';
import 'package:test_transient_fields/actor/ui/navigation/page_navigation.dart';
import 'package:test_transient_fields/actor/ui/routes/router.gr.dart';
import 'package:test_transient_fields/actor/utilities/package.dart';
import 'package:test_transient_fields/actor/ui/utilities/package.dart';
import 'package:test_transient_fields/actor/error/error_handler.dart';
import 'package:test_transient_fields/actor/l10n/app_localizations.dart';
import 'package:test_transient_fields/actor/error/error_message.dart';

part 'package.g.dart';
part 'page.dart';
part 'page__config.dart';
part 'page__config__typedefs.dart';
part 'page_actions.dart';
part 'sort_comparator.dart';
part 'dialogs/confirmation_requests.dart';
part 'dialogs/confirmation_requests__table.dart';

part 'mobile/body.dart';
part 'mobile/confirmation_requests__table.dart';
part 'mobile/messages__table.dart';
part 'mobile/future_requests__table.dart';
part 'tablet/body.dart';
part 'tablet/confirmation_requests__table.dart';
part 'tablet/messages__table.dart';
part 'tablet/future_requests__table.dart';
part 'desktop/body.dart';
part 'desktop/confirmation_requests__table.dart';
part 'desktop/future_requests__table.dart';
part 'desktop/messages__table.dart';
