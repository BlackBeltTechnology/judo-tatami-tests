import 'dart:ui';
import 'package:test_template_refactor/actor/app__config__typedefs.dart';

class AppConfig extends AppConfigType {
  Locale localeResolutionCallback(Locale locale, Iterable<Locale> supportedLocales) {
    return locale;
  }
}
