import 'package:flutter/material.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/assets.gen.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

import '../extensions/images_extension.dart';
import '../extensions/sized_box_helper.dart';
import 'buttons/loading_button.dart';
import 'custom_bottom_sheet.dart';

Future<void> showNoInternetSheet(
  BuildContext context, {
  required Future<void> Function() onTryAgain,
}) {
  return customBottomSheet(
    context,
    isDismissible: false,
    enableDrag: false,
    child: _NoInternetSheet(onTryAgain: onTryAgain),
  );
}

class _NoInternetSheet extends StatelessWidget {
  final Future<void> Function() onTryAgain;

  const _NoInternetSheet({required this.onTryAgain});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppAssets.svg.noInternetIcon.toSVG(width: AppSize.sW40, height: AppSize.sW40),
        8.szH,
        Text(
          LocaleKeys.noInternetTitle,
          style: getTextStyle().textPrimaryColor.s16.w600,
        ),
        24.szH,
        LoadingButton(
          title: LocaleKeys.tryAgain,
          onTap: onTryAgain,
        ),
      ],
    );
  }
}
