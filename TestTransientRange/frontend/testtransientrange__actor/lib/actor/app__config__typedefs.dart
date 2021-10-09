import 'dart:ui';

class AppConfigType {
  Locale localeResolutionCallback(Locale locale, Iterable<Locale> supportedLocales) {
    return locale;
  }
}
