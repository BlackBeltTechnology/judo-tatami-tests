import 'dart:ui';
import 'package:test_operation_parameters/actor/app__config__typedefs.dart';

class AppConfig extends AppConfigType {
  Locale localeResolutionCallback(Locale locale, Iterable<Locale> supportedLocales) {
    return locale;
  }
}
