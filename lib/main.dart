import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:k_code/app.dart';
import 'package:k_code/src/config/language/languages.dart';
import 'package:k_code/src/core/helpers/cache_service.dart';
import 'package:k_code/src/core/shared/shared/Functions/setup_service_locators.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheStorage.init();
  await Languages.init();
  setUpServiceLocator();

SystemChrome.setSystemUIOverlayStyle(
  const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark, 
    statusBarBrightness: Brightness.light,   
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  ),
);

  runApp(const App());
}
