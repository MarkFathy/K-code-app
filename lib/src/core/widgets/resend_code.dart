import 'dart:async';
import 'dart:math';
import 'package:animated_visibility/animated_visibility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/date_time_extension.dart';
import 'package:k_code/src/core/extensions/images_extension.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

import '../../config/res/assets.gen.dart';

class ResendCode extends StatefulWidget {
  const ResendCode({
    super.key,
    required this.isOtpValid,
    required this.errorMsg,
    required this.onResendCode,
  });

  final bool isOtpValid;
  final String? errorMsg;
  final VoidCallback onResendCode;

  @override
  State<ResendCode> createState() => _ResendCodeState();
}

class _ResendCodeState extends State<ResendCode> {
  ValueNotifier<Duration> durationNotifier = ValueNotifier(
    const Duration(seconds: 60),
  );
  late Timer timer;

  @override
  void initState() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (durationNotifier.value != Duration.zero) {
        durationNotifier.value = Duration(
          seconds: durationNotifier.value.inSeconds - 1,
        );
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: durationNotifier,
      builder: (context, duration, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.isOtpValid) ...[
              Row(
                children: [
                  Text(
                    LocaleKeys.didnotGetCode,
                    style: getTextStyle().s12.w400.textSecondaryColor,
                  ),
                  2.szW,
                  if (duration == Duration.zero)
                    Text(
                      LocaleKeys.resendNewCode,
                      style: getTextStyle().s12.w400.textSecondaryColor,
                    ),
                  if (duration != Duration.zero) ...[
                    Text(
                      LocaleKeys.pleaseWait,
                      style: getTextStyle().s12.w400.textSecondaryColor,
                    ),
                    4.szW,
                    Text(
                      '${duration.formatSecondsOnly} ${LocaleKeys.second}',
                      style: getTextStyle().s12.w600.textPrimaryColor,
                      textAlign: TextAlign.start,
                    ),
                  ],
                ],
              ),
            ],
            16.szH,
            AnimatedVisibility(
              visible: duration == Duration.zero || !widget.isOtpValid,
              child: InkWell(
                onTap: duration == Duration.zero  || !widget.isOtpValid
                     ?() {
                        durationNotifier.value = const Duration(
                          seconds: 60,
                          // seconds: kDebugMode ? 5 : 60,
                        );
                        widget.onResendCode();
                      } : null,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: AppPadding.pH8,
                    horizontal: AppPadding.pW16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(.2),
                    borderRadius: BorderRadius.circular(32.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.rotate(
                        angle: Localizations.localeOf(context).languageCode == 'en' ? pi : 0,
                        child: AppAssets.svg.resendCodeIcon.toSVG(),
                      ),
                      6.szW,
                      Text(
                        LocaleKeys.resendCode,
                        style: getTextStyle().s12.w600.primaryColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
