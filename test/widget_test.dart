import 'dart:ui';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:k_code/app.dart';
import 'package:k_code/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:k_code/src/config/language/languages.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/core/helpers/cache_service.dart';
import 'package:k_code/src/core/shared/shared/Functions/setup_service_locators.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() {
    FlutterSecureStorage.setMockInitialValues({});
    setUpServiceLocator();
  });

  testWidgets('App launches Onboarding first, and skip navigates to AuthView',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init();
    await Languages.setLocale(Languages.arabic);

    await tester.pumpWidget(const App());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    // Verify Onboarding elements appear
    expect(find.text(LocaleKeys.onboardingSkip), findsOneWidget);
    expect(find.text(LocaleKeys.onboardingTitle1), findsOneWidget);

    // Tap Skip to navigate to AuthView
    await tester.tap(find.text(LocaleKeys.onboardingSkip));
    await tester.pumpAndSettle();

    // Verify AuthView is displayed and bottom nav bar is NOT present
    expect(find.text(LocaleKeys.authWelcomeTitle), findsOneWidget);
    expect(find.text(LocaleKeys.authSignIn), findsWidgets);
    expect(find.text(LocaleKeys.navHome), findsNothing);
  });

  testWidgets(
      'AuthView allows Continue as Guest to enter MainNavView and switch tabs',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    await CacheStorage.init();
    await CacheStorage.write(OnboardingCubit.onboardingSeenKey, true);
    await Languages.setLocale(Languages.arabic);

    await tester.pumpWidget(const App());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    // Onboarding was seen, so AuthView opens without bottom nav bar
    expect(find.text(LocaleKeys.authWelcomeTitle), findsOneWidget);
    expect(find.text(LocaleKeys.navHome), findsNothing);

    // Tap Continue as Guest to enter MainNavView
    await tester.tap(find.text(LocaleKeys.authContinueAsGuest));
    await tester.pumpAndSettle();

    // Verify Home & Nav bar elements appear
    expect(find.text(LocaleKeys.navHome), findsOneWidget);
    expect(find.text(LocaleKeys.navCategories), findsOneWidget);
    expect(find.text(LocaleKeys.navCart), findsOneWidget);
    expect(find.text(LocaleKeys.homeHeroTitle), findsOneWidget);

    // Switch to profile tab
    await tester.tap(find.text(LocaleKeys.navProfile));
    await tester.pumpAndSettle();

    // Verify guest card in profile tab
    expect(find.text(LocaleKeys.authWelcomeTitle), findsOneWidget);
  });
}
