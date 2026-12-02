import 'package:k_code/src/config/res/constants_manager.dart';

class ApiEndpoints {
  static const String baseUrl = ConstantManager.baseUrl;

  /// Auth
  static const String register = '${baseUrl}register';
  static const String verifyOtp = '${baseUrl}verify-otp';
  static const String resendOtp = '${baseUrl}resend-otp';
  static const String sendActivationOtp = '${baseUrl}send-activation-otp';
  static const String login = '${baseUrl}login';
  static const String refreshToken = '${baseUrl}refresh-token';
  static const String profile = '${baseUrl}profile';
  static const String updateProfile = '${baseUrl}update-profile';
  static const String userQuote = '${baseUrl}profile/quote';
  static const String logout = '${baseUrl}logout';
  static const String logoutAllDevices = '${baseUrl}logout-all-devices';
  static String socialRedirect(String provider) => '${baseUrl}redirect/$provider';
  static String socialCallback(String provider) => '${baseUrl}callback/$provider';

  /// Forget Password
  static const String forgetPassword = '${baseUrl}forget-password';
  static const String forgetPasswordVerifyOtp = '${baseUrl}forget-password/verify-otp';
  static const String forgetPasswordResendOtp = '${baseUrl}forget-password/resend-otp';
  static const String forgetPasswordReset = '${baseUrl}forget-password/reset';

  /// Catalog & Attributes
  static const String brands = '${baseUrl}brands';
  static const String categories = '${baseUrl}categories';
  static const String subCategories = '${baseUrl}sub-categories';
  static const String skinTypes = '${baseUrl}skin-types';
  static const String goals = '${baseUrl}goals';
  static const String concerns = '${baseUrl}concerns';
  static const String offers = '${baseUrl}offers';

  /// Products
  static const String products = '${baseUrl}products';
  static const String filterProducts = '${baseUrl}products/filter';
  static const String bestSellers = '${baseUrl}products/best-sellers';
  static const String searchProducts = '${baseUrl}products/search';

  /// Quiz & Routines
  static const String quizQuestions = '${baseUrl}quiz/questions';
  static const String submitQuizAnswers = '${baseUrl}quiz/submit-answers';
  static const String presetRoutines = '${baseUrl}preset-routines';
  static const String menPresetRoutines = '${baseUrl}men-preset-routines';
  static const String routine = '${baseUrl}routine';
  static const String suggestedRoutine = '${baseUrl}routine/suggested';
  static const String confirmRoutine = '${baseUrl}routine/confirm';

  /// Cart & Checkout
  static const String cart = '${baseUrl}cart';
  static const String cartAdd = '${baseUrl}cart/add';
  static const String cartAddBulk = '${baseUrl}cart/add-bulk';
  static const String cartUpdateQuantity = '${baseUrl}cart/update-quantity';
  static const String cartRemoveItem = '${baseUrl}cart/remove-item';
  static const String cartClear = '${baseUrl}cart/clear';
  static const String checkout = '${baseUrl}checkout';

  /// Coupons & Banner
  static const String applyCoupon = '${baseUrl}coupons/apply';
  static const String announcementBanner = '${baseUrl}banner/announcement';

  /// Orders & Addresses & Favorites
  static const String orders = '${baseUrl}orders';
  static const String addresses = '${baseUrl}addresses';
  static const String favorites = '${baseUrl}favorites';
  static String favoriteItem(int productId) => '${favorites}/$productId';

  /// Loyalty
  static const String loyaltyProfile = '${baseUrl}loyalty/profile';
  static const String loyaltyLevels = '${baseUrl}loyalty/levels';

  /// Settings & Faqs & Newsletter
  static const String settings = '${baseUrl}settings';
  static const String faqs = '${baseUrl}faqs';
  static const String contact = '${baseUrl}contact';
  static const String newsletterSubscribe = '${baseUrl}newsletter/subscribe';
}
