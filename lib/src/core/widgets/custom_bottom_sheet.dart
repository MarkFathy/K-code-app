import 'package:flutter/material.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/color_manager.dart';

Future<void> customBottomSheet(
  BuildContext context, {
  required Widget child,
  bool? isScrollControlled,
  bool? useSafeArea,
  bool? enableDrag,
  bool? isDismissible,
  EdgeInsets? padding,
}) async {
  await showModalBottomSheet(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(AppCircular.r32),
        topLeft: Radius.circular(AppCircular.r32),
      ),
    ),
    clipBehavior: Clip.antiAliasWithSaveLayer,
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: isScrollControlled ?? false,
    useSafeArea: useSafeArea ?? false,
    enableDrag: enableDrag ?? true,
    isDismissible: isDismissible ?? true,
    builder: (BuildContext _) {
      return Container(
        width: double.infinity,
        color: AppColors.surfaceField,
        padding:
            padding ??
            EdgeInsetsGeometry.only(
              top: AppPadding.pH16,
              left: AppPadding.pW24,
              right: AppPadding.pW24,
              bottom: AppPadding.pW8,
            ),
        child: SafeArea(top: false, child: child),
      );
    },
  );
}
