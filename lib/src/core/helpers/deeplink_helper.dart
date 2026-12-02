import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';

class DeeplinkHelper {
  static final AppLinks _appLinks = AppLinks();
  static StreamSubscription<Uri>? _sub;

  static String? referralCode;
  static String? _lastHandled;

  static Future<void> init() async {
    _sub?.cancel();

    _sub = _appLinks.uriLinkStream.listen((Uri uri) {
      final full = uri.toString();

      debugPrint('DEEPLINK full: $full');
      debugPrint('DEEPLINK host: ${uri.host}');
      debugPrint('DEEPLINK path: ${uri.path}');
      debugPrint('DEEPLINK pathSegments: ${uri.pathSegments}');
      debugPrint('DEEPLINK query: ${uri.queryParameters}');

      if (_lastHandled == full) {
        debugPrint('DEEPLINK skipped duplicate');
        return;
      }
      _lastHandled = full;

      String? code;
      if (uri.pathSegments.isNotEmpty) {
        code = uri.pathSegments.first.trim();
      } else {
        final ref = uri.queryParameters['ref']?.trim();
        if (ref != null && ref.isNotEmpty) {
          code = ref;
        }
      }

      if (code == null || code.isEmpty) {
        debugPrint('DEEPLINK missing code');
        return;
      }

      referralCode = code;
      debugPrint('DEEPLINK referralCode: $referralCode');

      // مهم جدًا:
      // هنا فقط خزّن الكود أو اعمل navigation داخلي.
      // لا تفتح Safari
      // لا تفتح App Store
      // لا تستخدم url_launcher هنا
    });
  }

  static Future<void> dispose() async {
    await _sub?.cancel();
    _sub = null;
  }
}
