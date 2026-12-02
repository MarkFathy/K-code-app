import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class FirebaseCrashlyticsHelper {
  static void init() {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  static Future<void> setCrashlyticsUser({
    required int userId,
    required String phoneNumber,
  }) async {
    await FirebaseCrashlytics.instance.setUserIdentifier(userId.toString());
    await FirebaseCrashlytics.instance.setCustomKey("phone", phoneNumber);
  }

  static Future<void> clearCrashlyticsUser() async {
    await FirebaseCrashlytics.instance.setUserIdentifier("");
    await FirebaseCrashlytics.instance.setCustomKey("phone", "");
  }
}
