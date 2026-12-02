import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/features/auth/presentation/views/auth_view.dart';
import 'package:k_code/features/main_nav/presentation/views/main_nav_view.dart';
import 'package:k_code/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:k_code/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:k_code/l10n/app_localizations.dart';
import 'package:k_code/src/config/language/languages.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/themes/app_theme.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(ScreenSizes.width, ScreenSizes.height),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return ValueListenableBuilder<Locale>(
          valueListenable: Languages.localeNotifier,
          builder: (context, locale, _) {
            return MaterialApp(
              title: 'KCODE',
              debugShowCheckedModeBanner: false,
              navigatorKey: Go.navigatorKey,
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              theme: AppTheme.light,
              builder: EasyLoading.init(),
              home: child,
            );
          },
        );
      },
      child: const AppRootView(),
    );
  }
}

class AppRootView extends StatefulWidget {
  const AppRootView({super.key});

  @override
  State<AppRootView> createState() => _AppRootViewState();
}

class _AppRootViewState extends State<AppRootView> {
  Widget? _home;

  @override
  void initState() {
    super.initState();
    _determineInitialRoute();
  }

  Future<void> _determineInitialRoute() async {
    try {
      final hasSeenOnboarding = OnboardingCubit.hasSeenOnboarding();
      if (!hasSeenOnboarding) {
        if (mounted) setState(() => _home = const OnboardingView());
        return;
      }

      if (ConstantManager.serviceLocator.isRegistered<AuthRepository>()) {
        final isAuth = await ConstantManager.serviceLocator
            .get<AuthRepository>()
            .isAuthenticated();
        if (isAuth) {
          if (mounted) setState(() => _home = const MainNavView());
          return;
        }
      }

      if (mounted) setState(() => _home = const AuthView());
    } catch (_) {
      if (mounted) setState(() => _home = const AuthView());
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_home == null) {
      return const AppScaffold(
        backgroundColor: AppColors.canvasColor,
        body: SizedBox.shrink(),
      );
    }
    return _home!;
  }
}

typedef MyApp = App;
