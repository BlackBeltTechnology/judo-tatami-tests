//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/package.dart.hbs
// Application: TestTransientRange::Actor

library actor.repository;

// no extra packages provided

import 'dart:async';
import 'package:injectable/injectable.dart';

import 'package:test_transient_range/actor/injector/injector.dart';
import 'package:test_transient_range/actor/rest/package.dart';
import 'package:test_transient_range/actor/store/package.dart';
import 'package:test_transient_range/actor/ui/utilities/package.dart';
import 'package:test_transient_range/actor/utilities/package.dart';

part 'mapper.dart';
part 'repository_filters.dart';
part 'actor/repository.dart';
part 'actor/windows__repository.dart';
part 'wall_shelf/fruits__repository.dart';
part 'fruit_info/repository.dart';
part 'wall_shelf/repository.dart';
part 'window/repository.dart';

