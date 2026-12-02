import 'package:flutter/cupertino.dart';
import 'package:k_code/src/core/navigation/constants/imports_constants.dart';
import 'package:k_code/src/core/navigation/helper/Interfaces/helper_imports.dart';
import 'package:k_code/src/core/navigation/transition/implementation/fade/Option/fade_animation_option.dart';
import 'page_router/imports_page_router_builder.dart';

class Go {
  //<editor-fold desc="default">
  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  static GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;
  static final PageRouterBuilder _pageRouter = PageRouterBuilder();

  PageRouterBuilder get pageRouter => _pageRouter;

  //</editor-fold>

  //<editor-fold desc="TO">
  static Future<T?> to<T extends Object?>(
    Widget page, {
    TransitionType? transition,
    AnimationOption? options,
  }) {
    return _navigatorKey.currentState!.push<T>(
      _pageRouter.build(page, transition: transition, options: options),
    );
  }

  //</editor-fold>

  //<editor-fold desc="OFF">
  // push named with transition
  static Future<T?> off<T extends Object?, TO extends Object?>(
    Widget page, {
    TransitionType? transition,
    AnimationOption? options,
  }) {
    return _navigatorKey.currentState!.pushReplacement<T, TO>(
      _pageRouter.build(page, transition: transition, options: options),
    );
  }

  //</editor-fold>

  //<editor-fold desc="OFF ALL">
  // pushNamedAndRemoveUntil named with transition
  static Future<T?> offAll<T extends Object?, TO extends Object?>(
    Widget page, {
    TransitionType? transition = TransitionType.fade,
    AnimationOption? options = const FadeAnimationOptions(),
  }) {
    return _navigatorKey.currentState!.pushAndRemoveUntil<T>(
      _pageRouter.build(page, transition: transition, options: options),
      (route) => false,
    );
  }

  //</editor-fold>

  //<editor-fold desc="back">

  // back
  static void back<T extends Object?>([T? result]) {
    if (canPop) {
      _navigatorKey.currentState!.pop(result);
    } else {
      _navigatorKey.currentState!.pop(result);
    }
  }

  //</editor-fold>

  //<editor-fold desc="pop">
  // can pop
  static bool get canPop => _navigatorKey.currentState!.canPop();
  // may pop
  static Future<bool> get mayPop => _navigatorKey.currentState!.maybePop();
  //</editor-fold>
}
