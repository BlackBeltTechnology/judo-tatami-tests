//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/main.dart'
// Overwrite: true
// Template name: flutter/main.dart.hbs
// Application: FormsTest::test::TestActor

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:forms_test/test_actor/rest/package.dart';
import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:forms_test/test_actor/auth/auth.dart';

import 'test_actor/app_theme.dart';
import 'test_actor/injector/injector.dart';
import 'test_actor/app.dart';
import 'test_actor/utilities/package.dart';

void main() async {
  JudoComponentCustomizer.set(new AppDesignCustomizer());

  configureDependencies();

  var apiUrl = await UrlUtil.getApiUrl();

  // Call the meta data with no token refresh interceptor
  JudoApiClient _apiClient = JudoApiClient(baseOptions: BaseOptions(baseUrl: apiUrl));
  Auth _auth = Auth();
  locator.registerSingleton<JudoApiClient>(_apiClient);
  locator.registerSingleton<Auth>(_auth);

  await _auth.init(apiUrl);

  runApp(FormsTestTestTestActorApplication());
}
