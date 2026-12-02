import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/views/auth_view.dart';
import 'package:k_code/features/onboarding/domain/entities/onboarding_item_entity.dart';
import 'package:k_code/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:k_code/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:k_code/features/onboarding/presentation/widgets/onboarding_indicators_widget.dart';
import 'package:k_code/features/onboarding/presentation/widgets/onboarding_slide_widget.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/assets.gen.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/images_extension.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<OnboardingItemEntity> _getItems() {
    return [
      OnboardingItemEntity(
        title: LocaleKeys.onboardingTitle1,
        description: LocaleKeys.onboardingDesc1,
        icon: Icons.spa_rounded,
      ),
      OnboardingItemEntity(
        title: LocaleKeys.onboardingTitle2,
        description: LocaleKeys.onboardingDesc2,
        icon: Icons.biotech_rounded,
      ),
      OnboardingItemEntity(
        title: LocaleKeys.onboardingTitle3,
        description: LocaleKeys.onboardingDesc3,
        icon: Icons.card_giftcard_rounded,
      ),
    ];
  }

  void _onFinish(BuildContext context) {
    context.read<OnboardingCubit>().completeOnboarding();
    Go.offAll(const AuthView());
  }

  @override
  Widget build(BuildContext context) {
    final items = _getItems();

    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final isLastPage = state.currentPage == items.length - 1;

          return AppScaffold(
            backgroundColor: AppColors.canvasColor,
            safeTop: true,
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppAssets.svg.logo.toSVG(height: 18.h),
                      TextButton(
                        onPressed: () => _onFinish(context),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.textSecondaryColor,
                        ),
                        child: Text(
                          LocaleKeys.onboardingSkip,
                          style: getTextStyle().s13.w500.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: items.length,
                    onPageChanged: (page) =>
                        context.read<OnboardingCubit>().setPage(page),
                    itemBuilder: (context, index) {
                      return OnboardingSlideWidget(item: items[index]);
                    },
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                  child: Column(
                    children: [
                      OnboardingIndicatorsWidget(
                        count: items.length,
                        currentIndex: state.currentPage,
                      ),
                      28.szH,
                      SizedBox(
                        width: double.infinity,
                        height: 52.h,
                        child: ElevatedButton(
                          onPressed: () {
                            if (isLastPage) {
                              _onFinish(context);
                            } else {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 320),
                                curve: Curves.easeOutCubic,
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.berryColor,
                            foregroundColor: AppColors.whiteColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                isLastPage
                                    ? LocaleKeys.onboardingStart
                                    : LocaleKeys.onboardingNext,
                                style: getTextStyle().s15.w600.whiteColor,
                              ),
                              8.szW,
                              Icon(
                                Directionality.of(context) == TextDirection.rtl
                                    ? Icons.arrow_back_rounded
                                    : Icons.arrow_forward_rounded,
                                size: 18.sp,
                                color: AppColors.whiteColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
