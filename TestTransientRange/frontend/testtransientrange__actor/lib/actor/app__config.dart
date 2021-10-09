import 'dart:ui';
import 'package:test_transient_range/actor/app__config__typedefs.dart';

class AppConfig extends AppConfigType {
  Locale localeResolutionCallback(Locale locale, Iterable<Locale> supportedLocales) {
    return locale;
  }
}
