import 'package:flutter/material.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class AuthHelpFooterWidget extends StatelessWidget {
  const AuthHelpFooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          LocaleKeys.authNeedHelp,
          style: getTextStyle().s12.w400.textSecondaryColor,
        ),
        4.szW,
        GestureDetector(
          onTap: () {},
          child: Text(
            LocaleKeys.authContactUs,
            style: getTextStyle().s12.w600.berryColor,
          ),
        ),
      ],
    );
  }
}

