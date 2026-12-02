import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/presentation/cubit/home_cubit.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';

class HomeNewsletterWidget extends StatefulWidget {
  const HomeNewsletterWidget({super.key});

  @override
  State<HomeNewsletterWidget> createState() => _HomeNewsletterWidgetState();
}

class _HomeNewsletterWidgetState extends State<HomeNewsletterWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.6),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.mail_outline_rounded,
            size: 32.sp,
            color: AppColors.berryColor,
          ),
          10.szH,
          Text(
            LocaleKeys.homeSubscribeNewsletter,
            textAlign: TextAlign.center,
            style: getTextStyle().s15.w700.textPrimaryColor,
          ),
          6.szH,
          Text(
            LocaleKeys.homeNewsletterSubtitle,
            textAlign: TextAlign.center,
            style: getTextStyle().s11.w400.textSecondaryColor,
          ),
          14.szH,
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 44.h,
                  decoration: BoxDecoration(
                    color: AppColors.canvasColor.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 1.w,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Center(
                    child: TextField(
                      controller: _controller,
                      style: getTextStyle().s12.textPrimaryColor,
                      decoration: InputDecoration(
                        hintText: LocaleKeys.homeEmailPlaceholder,
                        hintStyle: getTextStyle().s11.w400.textSecondaryColor,
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ),
              8.szW,
              SizedBox(
                height: 44.h,
                child: ElevatedButton(
                  onPressed: () async {
                    final email = _controller.text.trim();
                    if (email.isEmpty) return;
                    final success = await context
                        .read<HomeCubit>()
                        .subscribeNewsletter(email);
                    if (success) {
                      _controller.clear();
                      MessageUtils.showSnackBar(
                        LocaleKeys.sendSuccess,
                        backgroundColor: AppColors.berryColor,
                      );
                    } else {
                      MessageUtils.showSnackBar(
                        LocaleKeys.serverError,
                        backgroundColor: AppColors.errorTextColor,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                  ),
                  child: Text(
                    LocaleKeys.homeSubscribe,
                    style: getTextStyle().whiteColor.s12.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}
