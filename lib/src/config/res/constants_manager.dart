import 'package:get_it/get_it.dart';

final sl = ConstantManager.serviceLocator;

class ConstantManager {
  static final serviceLocator = GetIt.instance;
  static const String bundleId = "";
  static const String appName = "KCODE";
  static const String fontFamily = "29LTZaridSansAL";
  static const String token = "token";
  static const String refreshToken = "refresh_token";
  static const String userData = "user_data";
  static const String projectName = "KCODE";
  static const String imageTest =
      'https://www.freepik.com/premium-vector/home-office-concept-man-working-from-home-student-freelancer-freelance-studying-concept_11496012.htm#fromView=keyword&page=1&position=11&uuid=c55b2db7-9bdf-4b3d-988d-03bbed8534c4&query=Free+svg';
  static const int splashTimer = 4;
  static const String baseUrl = "https://kcodeskin.com/api/";
  static const String emptyText = "";
  static const int zero = 0;
  static const double zeroAsDouble = 0.0;
  static const int pinCodeFieldsCount = 4;
  static const int maxLines = 4;
  static const double snackbarElevation = 4;
  static const int snackbarDuration = 4;
  static const int connectTimeoutDuration = 30;
  static const int recieveTimeoutDuration = 60;
  static const double customImageSliderAsepctRatio = 3;
  static const String countryCodeNumber = '+971';
  static const String whatsappNumber = '971563888032';
}
