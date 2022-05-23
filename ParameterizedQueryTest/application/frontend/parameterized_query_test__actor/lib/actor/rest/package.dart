//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/rest/package.dart'
// Overwrite: true
// Template name: flutter/lib/rest/package.dart.hbs
// Application: ParameterizedQueryTest::Actor

library actor.rest;

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:collection/collection.dart';
import 'package:file_picker/file_picker.dart';
import 'package:mime_type/mime_type.dart';
import 'package:http_parser/http_parser.dart';
import 'package:universal_html/html.dart';
import 'package:http/http.dart' as http;

import 'package:parameterized_query_test/actor/utilities/package.dart';

part 'api_models.dart';
part 'api_models/rest_serializable.dart';
part 'api_models/rest_classes.dart';
part 'judo_api_client.dart';
