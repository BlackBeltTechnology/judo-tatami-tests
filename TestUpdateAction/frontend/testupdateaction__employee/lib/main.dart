
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/main.dart'
// Overwrite: true
// Template name: flutter/main.dart.hbs
// Application: TestUpdateAction::Employee

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:test_update_action/employee/rest/package.dart';
import 'package:judo_flutter_components/judo_flutter_components.dart';
import 'package:test_update_action/employee/auth/auth.dart';

import 'employee/app_theme.dart';
import 'employee/injector/injector.dart';
import 'employee/app.dart';
import 'employee/utilities/package.dart';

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

    runApp(TestUpdateActionEmployeeApplication());
}
