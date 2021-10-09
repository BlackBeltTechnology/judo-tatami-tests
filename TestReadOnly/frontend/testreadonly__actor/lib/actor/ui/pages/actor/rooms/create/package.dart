//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pages
// Path expression: #pageStorePackagePath(#self)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/package.dart.hbs
// Application: TestReadOnly::Actor

library actor.ui.pages.actor.rooms.create;

// no extra packages provided

import 'package:test_read_only/actor/rest/package.dart';
import 'package:test_read_only/actor/config/table_config.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import 'package:auto_route/auto_route_annotations.dart';

import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:judo_icon_helper/icons_helper.dart';

import 'package:test_read_only/actor/injector/injector.dart';
import 'package:test_read_only/actor/store/package.dart';
import 'package:test_read_only/actor/repository/package.dart';
import 'package:test_read_only/actor/ui/navigation/navigation_state.dart';
import 'package:test_read_only/actor/ui/navigation/navigation_registry.dart';
import 'package:test_read_only/actor/ui/navigation/navigation_store.dart';
import 'package:test_read_only/actor/ui/navigation/navigation_service.dart';
import 'package:test_read_only/actor/ui/navigation/page_navigation.dart';
import 'package:test_read_only/actor/ui/routes/router.gr.dart';
import 'package:test_read_only/actor/utilities/package.dart';
import 'package:test_read_only/actor/ui/utilities/package.dart';
import 'package:test_read_only/actor/error/error_handler.dart';
import 'package:test_read_only/actor/l10n/app_localizations.dart';
import 'package:test_read_only/actor/error/error_message.dart';

part 'package.g.dart';
part 'page.dart';
part 'page__config.dart';
part 'page__config__typedefs.dart';
part 'page_actions.dart';
part 'sort_comparator.dart';
part 'dialogs/colours.dart';
part 'dialogs/colours__table.dart';
part 'dialogs/furnitures.dart';
part 'dialogs/furnitures__table.dart';
part 'dialogs/back_door.dart';
part 'dialogs/back_door__table.dart';
part 'dialogs/front_door.dart';
part 'dialogs/front_door__table.dart';

part 'mobile/body.dart';
part 'mobile/colours__table.dart';
part 'mobile/furnitures__table.dart';
part 'tablet/body.dart';
part 'tablet/colours__table.dart';
part 'tablet/furnitures__table.dart';
part 'desktop/body.dart';
part 'desktop/colours__table.dart';
part 'desktop/furnitures__table.dart';
