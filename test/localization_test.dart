import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:k_code/l10n/app_localizations.dart';
import 'package:k_code/src/config/language/languages.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/core/extensions/date_time_extension.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Languages and LocaleKeys resolve via intl AppLocalizations', () async {
    SharedPreferences.setMockInitialValues({});

    await Languages.setLocale(Languages.english);
    expect(Languages.currentLanguage, Languages.english);
    expect(Languages.currentLocale, const Locale('en'));
    expect(LocaleKeys.noDataFound, 'No data found');
    expect(LocaleKeys.tryAgain, 'Try again');

    await Languages.setLocale(Languages.arabic);
    expect(Languages.currentLanguage, Languages.arabic);
    expect(Languages.currentLocale, const Locale('ar'));
    expect(LocaleKeys.noDataFound, isNotEmpty);

    final l10nEn = lookupAppLocalizations(const Locale('en'));
    expect(l10nEn.badRequest, 'Bad request');

    final date = DateTime(2026, 11, 11, 14, 30);
    expect(date.toFormatDate, isNotEmpty);
    expect(date.toFormatDateWithDay, isNotEmpty);

    await Languages.setLocale(Languages.english);
    expect(date.toFormatDate, '2026-11-11');
    expect(date.toFormatDateWithDay, '11 November, 2026');
  });
}
