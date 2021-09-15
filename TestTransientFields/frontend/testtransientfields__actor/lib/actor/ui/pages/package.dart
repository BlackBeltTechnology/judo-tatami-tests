//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application
// Path expression: #pagesFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/ui/pages/package.dart.hbs
// Application: TestTransientFields::Actor

library actor.ui.pages;

// no extra packages provided

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:auto_route/auto_route_annotations.dart';
import 'package:test_transient_fields/actor/rest/package.dart';
import 'package:test_transient_fields/actor/injector/injector.dart';
import 'package:test_transient_fields/actor/ui/navigation/navigation_state.dart';
import 'package:test_transient_fields/actor/l10n/app_localizations.dart';

export 'actor/dashboard/package.dart';
export 'actor/campaigns/create/package.dart';
export 'actor/campaigns/update/package.dart';
export 'actor/campaigns/table/package.dart';
export 'actor/campaigns/view/package.dart';
export 'actor/managers/table/package.dart';
export 'actor/managers/view/package.dart';
export 'campaign/calculate_message/operation_input/package.dart';
export 'campaign/calculate_message/operation_output/package.dart';
export 'campaign/confirmation_requests/view/package.dart';
export 'campaign/future_requests/update/package.dart';
export 'campaign/future_requests/view/package.dart';
export 'campaign/message/view/package.dart';
export 'campaign/messages/view/package.dart';
export 'campaign/submit_request/operation_input/package.dart';
export 'campaign/submit_request/operation_output/package.dart';
export 'confirmation_request/funding/view/package.dart';
export 'confirmation_request/manager/create/package.dart';
export 'confirmation_request/manager/update/package.dart';
export 'confirmation_request/manager/view/package.dart';
export 'message/all_managers/update/package.dart';
export 'message/all_managers/view/package.dart';
export 'message/assistants/view/package.dart';
export 'message/manager/view/package.dart';

export 'settings.dart';

part 'blank_page.dart';
part 'error_page.dart';
