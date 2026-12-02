import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:k_code/src/core/helpers/cache_service.dart';
import 'package:k_code/src/core/navigation/navigator.dart';

enum Languages {
  english(Locale('en'), 'English', "en"),
  arabic(Locale('ar'), 'Arabic', "ar");

  final String title;
  final Locale locale;
  final String languageCode;

  const Languages(this.locale, this.title, this.languageCode);

  static const String _localeCacheKey = 'app_locale';
  static bool _dateFormattingInitialized = false;

  static final ValueNotifier<Locale> localeNotifier = ValueNotifier<Locale>(
    const Locale('ar'),
  );

  static List<Locale> get supportedLocales =>
      Languages.values.map((e) => e.locale).toList();

  static List<Locale> get suppoerLocales => supportedLocales;

  static List<String> get titles =>
      Languages.values.map((e) => e.title).toList();

  static Future<void> _ensureDateFormatting() async {
    if (!_dateFormattingInitialized) {
      await initializeDateFormatting();
      _dateFormattingInitialized = true;
    }
  }

  static Future<void> init() async {
    await _ensureDateFormatting();
    String? cachedCode;
    try {
      cachedCode = CacheStorage.read(_localeCacheKey) as String?;
    } catch (_) {
      cachedCode = null;
    }

    final matched = Languages.values.where(
      (element) => element.languageCode == cachedCode,
    );
    final initialLocale = matched.isNotEmpty
        ? matched.first.locale
        : Languages.arabic.locale;
    localeNotifier.value = initialLocale;
    Intl.defaultLocale = initialLocale.languageCode;
  }

  static bool get isArabic => localeNotifier.value.languageCode == 'ar';

  static Future<void> toggleLanguage() async {
    if (isArabic) {
      await setLocale(Languages.english);
    } else {
      await setLocale(Languages.arabic);
    }
  }

  static Future<void> setLocale(Languages lang) async {
    await _ensureDateFormatting();
    localeNotifier.value = lang.locale;
    Intl.defaultLocale = lang.languageCode;
    try {
      await CacheStorage.write(_localeCacheKey, lang.languageCode);
    } catch (_) {
      // CacheStorage may not be initialized in tests.
    }
  }

  static Future<void> setLocaleWithContext(
    BuildContext context,
    Languages lang,
  ) async {
    await setLocale(lang);
  }

  static String getLanguageCode(Languages language) {
    return language.locale.languageCode;
  }

  static Locale get deviceLang {
    return WidgetsBinding.instance.platformDispatcher.locale;
  }

  static Locale get currentLocale {
    final context = Go.navigatorKey.currentContext;
    if (context != null) {
      final contextLocale = Localizations.maybeLocaleOf(context);
      if (contextLocale != null) {
        return contextLocale;
      }
    }
    return localeNotifier.value;
  }

  static Languages get currentLanguage {
    final locale = currentLocale;
    return Languages.values.firstWhere(
      (element) => element.languageCode == locale.languageCode,
      orElse: () => Languages.english,
    );
  }
}
