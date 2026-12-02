import 'dart:io';
import 'package:dio/dio.dart';
import 'package:k_code/src/config/language/languages.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/core/helpers/cache_service.dart';

class ConfigurationInterceptor extends QueuedInterceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final langCode = Languages.currentLocale.languageCode;
    options.headers.addAll({
      'Accept': 'application/json',
      'lang': langCode,
      HttpHeaders.acceptLanguageHeader: langCode,
    });

    if (!options.headers.containsKey('Authorization') ||
        options.headers['Authorization'] == null ||
        (options.headers['Authorization'] as String).isEmpty) {
      try {
        final token = await SecureStorage.read(ConstantManager.token);
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      } catch (_) {}
    }

    handler.next(options);
  }
}
