//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'package.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/package.dart.hbs
// Application: ParameterizedQueryTest::Actor

library actor.repository;

// no extra packages provided

import 'dart:async';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:mime_type/mime_type.dart';
import 'package:universal_html/html.dart';
import 'package:injectable/injectable.dart';
import 'package:http/http.dart' as http;

import 'package:parameterized_query_test/actor/injector/injector.dart';
import 'package:parameterized_query_test/actor/rest/package.dart';
import 'package:parameterized_query_test/actor/store/package.dart';
import 'package:parameterized_query_test/actor/ui/utilities/package.dart';
import 'package:parameterized_query_test/actor/utilities/package.dart';

part 'mapper.dart';
part 'repository_filters.dart';
part 'actor/repository.dart';
part 'actor/testers__repository.dart';
part 'query_result/mapped_query_containers__repository.dart';
part 'query_result/query_containers__repository.dart';
part 'query_result/static_query_containers__repository.dart';
part 'mapped_query_container/repository.dart';
part 'query_container/repository.dart';
part 'query_result/repository.dart';
part 'tester/repository.dart';
