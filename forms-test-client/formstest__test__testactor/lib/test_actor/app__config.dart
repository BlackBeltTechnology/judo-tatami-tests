import 'dart:ui';
import 'package:forms_test/test_actor/app__config__typedefs.dart';

class AppConfig extends AppConfigType {
  Locale localeResolutionCallback(Locale locale, Iterable<Locale> supportedLocales) {
    return locale;
  }
}
