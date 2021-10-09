//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/package.dart.hbs
// Application: TestReadOnly::Actor

library actor.repository;

// no extra packages provided

import 'dart:async';
import 'package:injectable/injectable.dart';

import 'package:test_read_only/actor/injector/injector.dart';
import 'package:test_read_only/actor/rest/package.dart';
import 'package:test_read_only/actor/store/package.dart';
import 'package:test_read_only/actor/ui/utilities/package.dart';
import 'package:test_read_only/actor/utilities/package.dart';

part 'mapper.dart';
part 'repository_filters.dart';
part 'actor/repository.dart';
part 'actor/colours__repository.dart';
part 'actor/doors__repository.dart';
part 'actor/rooms__repository.dart';
part 'colour_info/door_info__repository.dart';
part 'room_info/back_door__repository.dart';
part 'room_info/colours__repository.dart';
part 'room_info/front_door__repository.dart';
part 'room_info/furnitures__repository.dart';
part 'colour_info/repository.dart';
part 'door_info/repository.dart';
part 'furniture_info/repository.dart';
part 'room_info/repository.dart';
